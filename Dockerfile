# ============================================================
# ComfyUI RTX 5090 (Blackwell) — gen-studio render image
# ============================================================
# Based on somb1's tested image with CUDA 12.8, Python 3.13,
# PyTorch 2.8.0 stable, ComfyUI and Manager. We pin ComfyUI and
# every custom node, drop what gen-studio doesn't use, and add the
# SimplePod config on top.
#
# Stack: CUDA 12.8 | Python 3.13 | PyTorch 2.8.0 stable
# ============================================================

FROM sombi/comfyui:base-torch2.8.0-cu128

# ── Symlink for gen-studio compatibility ─────────────────────
# gen-studio hardcodes /app/ComfyUI in pod manager + node resolver.
RUN mkdir -p /app && ln -s /ComfyUI /app/ComfyUI

# ── Make venv python available system-wide ───────────────────
# SSH sessions don't inherit Docker ENV PATH, so symlink python/pip.
RUN ln -sf /venv/bin/python /usr/local/bin/python && \
    ln -sf /venv/bin/pip /usr/local/bin/pip

# ── Update ComfyUI to a pinned release ──────────────────────
# v0.48.0 (2026-12-09). Brings comfy-aimdo 0.6.2 (dynamic VRAM). Still runs on
# torch 2.8; the torchaudio / protobuf / transformers re-assertions below run
# after this, so its requirements.txt churn can't disturb the pinned CUDA stack.
RUN cd /ComfyUI && \
    git fetch --tags --quiet origin && \
    git checkout -f v0.48.0 && \
    pip install --no-cache-dir -r requirements.txt

# ── SageAttention (CUDA backend, ~2x faster than SDPA) ──────
# start.sh removes it again on Blackwell, where it segfaults.
RUN pip install --no-cache-dir sageattention || true

# ── Drop base-image nodes gen-studio doesn't use ─────────────
# Retired WAN / video packs, unused ones, and ComfyUI-MultiGPU (archived
# upstream, patches core sampling at import). See gen-studio
# docs/comfyui-update-options.md.
RUN cd /ComfyUI/custom_nodes && rm -rf \
        ComfyUI-Frame-Interpolation ComfyUI-GGUF ComfyUI-MultiGPU \
        ComfyUI-WanVideoWrapper ComfyUI-wanBlockswap ComfyUI_TensorRT \
        cg-use-everywhere comfy-ex-tagcomplete comfyui-prompt-reader-node \
        efficiency-nodes-comfyui

# ── Custom nodes at pinned commits ───────────────────────────
# custom_nodes.txt: "<dir> <git url> <commit>". Packs the base image already
# has are moved to the pin; the rest are cloned. The build fails if a pin
# can't be reached.
COPY custom_nodes.txt /tmp/custom_nodes.txt
WORKDIR /ComfyUI/custom_nodes
RUN grep -v '^\s*\(#\|$\)' /tmp/custom_nodes.txt | while read -r dir url sha; do \
        if [ ! -d "$dir/.git" ]; then rm -rf "$dir" && git clone --quiet "$url" "$dir" || exit 1; fi; \
        git -C "$dir" fetch --quiet origin "$sha" && \
        git -C "$dir" checkout --quiet -f "$sha" && \
        git -C "$dir" submodule update --quiet --init --recursive || { echo "FAIL: cannot pin $dir @ $sha"; exit 1; }; \
        echo "pinned $dir @ ${sha:0:7}"; \
    done

# ── Install deps for the pinned nodes ────────────────────────
# A failing requirements file doesn't stop the build (some packs pin versions
# that conflict), but every failure is printed so it shows in the build log.
RUN grep -v '^\s*\(#\|$\)' /tmp/custom_nodes.txt | while read -r dir url sha; do \
        if [ -f "$dir/requirements.txt" ]; then \
            pip install --no-cache-dir -r "$dir/requirements.txt" >/tmp/pip.log 2>&1 \
                || { echo "WARNING: requirements failed for $dir"; tail -5 /tmp/pip.log; }; \
        fi; \
    done
RUN grep -v '^\s*\(#\|$\)' /tmp/custom_nodes.txt | while read -r dir url sha; do \
        if [ -f "$dir/install.py" ]; then \
            (cd "$dir" && python install.py) || echo "WARNING: install.py failed for $dir"; \
        fi; \
    done

# ── Fix protobuf + transformers ──────────────────────────────
# protobuf needs to be >=6.31.1 for transformers/tensorflow gencode compat;
# ComfyUI needs transformers >= 4.50.3.
RUN pip install --no-cache-dir "protobuf>=6.31.1" "transformers>=4.50.3"

# ── Patch ComfyUI utils.py TypeError on FileNotFoundError ────
# e.args[0] can be an int (errno), not a string. Cast to str.
RUN sed -i 's/message = e.args\[0\]/message = str(e.args[0])/' \
    /ComfyUI/comfy/utils.py

# ── Patch LoRA-Manager: folder_paths fallback on cache miss ──
# When scanner cache is empty (fresh pod), get_lora_info_absolute()
# returns bare filename instead of absolute path → FileNotFoundError.
# This adds a folder_paths.get_full_path() fallback before returning.
COPY scripts/patch_lora_manager.py /tmp/patch_lora_manager.py
RUN python /tmp/patch_lora_manager.py && rm /tmp/patch_lora_manager.py

# ── Patch LayerStyle-Advance BiRefNet for torch-2.8 / py3.13 ─
# BiRefNet-General loads with mixed fp16/fp32 weights -> "Input type (float) and
# bias type (c10::Half)" at inference. Force model + input to fp32.
COPY scripts/patch_layerstyle_birefnet.py /tmp/patch_layerstyle_birefnet.py
RUN python /tmp/patch_layerstyle_birefnet.py && rm /tmp/patch_layerstyle_birefnet.py

# ── Fix torchaudio version to match PyTorch ────────────────
# Base image ships torchaudio 2.11 which has ABI mismatch with torch 2.8.
RUN pip install --no-cache-dir torchaudio==2.8.0+cu128 --index-url https://download.pytorch.org/whl/cu128

# ── Verify PyTorch wasn't downgraded by deps ─────────────────
RUN python -c "import torch; v=torch.version.cuda; assert v.startswith('12.8'), f'CUDA {v}, expected 12.8'"

# ── Verify every pinned node is present at its pin ──────────
RUN grep -v '^\s*\(#\|$\)' /tmp/custom_nodes.txt | while read -r dir url sha; do \
        [ "$(git -C "$dir" rev-parse HEAD)" = "$sha" ] || { echo "FAIL: $dir not at $sha"; exit 1; }; \
    done && \
    echo "Custom nodes installed: $(find /ComfyUI/custom_nodes -mindepth 1 -maxdepth 1 -type d ! -name __pycache__ | wc -l)" && \
    rm /tmp/custom_nodes.txt

# ── Model paths → persistent volume ─────────────────────────
COPY extra_model_paths.yaml /ComfyUI/extra_model_paths.yaml

# ── Supervisor (SimplePod compatibility) ──────────────────────
# Base image already has openssh-server + PermitRootLogin.
# We add supervisor to manage ComfyUI + sshd together.
RUN apt-get update && apt-get install -y --no-install-recommends supervisor && \
    rm -rf /var/lib/apt/lists/* && \
    mkdir -p /var/run/sshd /var/log
COPY scripts/supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY scripts/start.sh /start.sh
RUN chmod +x /start.sh

# ── Output + input dirs (ephemeral) ─────────────────────────
RUN mkdir -p /ComfyUI/output /ComfyUI/input

WORKDIR /ComfyUI
EXPOSE 8188 22

CMD ["/start.sh"]
