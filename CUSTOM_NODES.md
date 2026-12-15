# Custom Nodes Reference

38 custom nodes, every one pinned to a commit in [`custom_nodes.txt`](custom_nodes.txt).
Trimmed from 98 on 2026-12-11 (gen-studio `docs/comfyui-update-options.md`, option 2): kept are the packs a
live gen-studio workflow uses, the packs the saved pod workflows still need (retired LTX / WAN ones excluded),
and ComfyUI-Manager.

To update one: change its commit in `custom_nodes.txt` and rebuild. To see what has updates upstream, run
gen-studio's `docs/comfyui-trim/scripts/pack_upstream.sh`.

| Node | Commit | Used by |
|---|---|---|
| [ComfyI2I](https://github.com/ManglerFTW/ComfyI2I) | `2bd011b` | pod: PotatCats-inpaint-V2.15-maskopacity |
| [ComfyLiterals](https://github.com/M1kep/ComfyLiterals) | `bdddb08` | pod: qwenedit2511_character_replacement |
| [ComfyUI-AdvancedLivePortrait](https://github.com/PowerHouseMan/ComfyUI-AdvancedLivePortrait) | `3bba732` | pod: 260106_MICKMUMPITZ_CCC_3-8_ADV |
| [ComfyUI-Crystools](https://github.com/crystian/ComfyUI-Crystools) | `2f18256` | pod: qwenedit2511_character_replacement |
| [ComfyUI-Custom-Scripts](https://github.com/pythongosssss/ComfyUI-Custom-Scripts) | `609f3af` | pod: 260106_MICKMUMPITZ_CCC_3-8_ADV; pod: Advanced_V33; pod: BasicT2I_V27 (+12 more) |
| [ComfyUI-Easy-Use](https://github.com/yolain/ComfyUI-Easy-Use) | `f141539` | gen-studio: character_workflow; gen-studio: removebg_detailed_workflow; gen-studio: removebg_simple; pod: 260106_MICKMUMPITZ_CCC_3-8_ADV; pod: Advanced_V33; pod: BasicT2I_V27 (+15 more) |
| [ComfyUI-FBCNN](https://github.com/Miosp/ComfyUI-FBCNN) | `c737c93` | gen-studio: removebg_detailed_workflow; pod: Advanced_V33; pod: Detailer_V27; pod: T2I_V27 (+9 more) |
| [ComfyUI-Florence2](https://github.com/kijai/ComfyUI-Florence2) | `9ece3de` | pod: 260106_MICKMUMPITZ_CCC_3-8_ADV |
| [ComfyUI-HakuImg](https://github.com/licyk/ComfyUI-HakuImg) | `4f319e6` | pod: sprites_ccc_mirrored |
| [ComfyUI-Image-Saver](https://github.com/alexopus/ComfyUI-Image-Saver) | `8d54809` | gen-studio: character_workflow; gen-studio: removebg_detailed_workflow; pod: Advanced_V33; pod: BasicT2I_V27; pod: Detailer_V27 (+10 more) |
| [ComfyUI-Impact-Pack](https://github.com/ltdrdata/ComfyUI-Impact-Pack) | `246e151` | gen-studio: character_workflow; gen-studio: image_edit_workflow; gen-studio: removebg_detailed_workflow; pod: 260106_MICKMUMPITZ_CCC_3-8_ADV; pod: Advanced_V33; pod: BasicT2I_V27 (+15 more) |
| [ComfyUI-Impact-Subpack](https://github.com/ltdrdata/ComfyUI-Impact-Subpack) | `b4bf952` | gen-studio: character_workflow; gen-studio: image_edit_workflow; gen-studio: removebg_detailed_workflow; pod: 260106_MICKMUMPITZ_CCC_3-8_ADV; pod: Advanced_V33; pod: BasicT2I_V27 (+12 more) |
| [ComfyUI-KJNodes](https://github.com/kijai/ComfyUI-KJNodes) | `2a64f59` | gen-studio: sprites_ccc; gen-studio: sprites_ccc_qwen; gen-studio: sprites_ccc_qwen_quality; gen-studio: sprites_ccc_wardrobe_ootd; pod: 260106_MICKMUMPITZ_CCC_3-8_ADV; pod: Advanced_V33; pod: PotatCats-inpaint-V2.15-maskopacity (+11 more) |
| [ComfyUI-LoadImageWithFilename](https://github.com/thalismind/ComfyUI-LoadImageWithFilename) | `f632187` | pod: Qwen_SwapAnything_Native_Sam31 |
| [ComfyUI-Lora-Manager](https://github.com/willmiao/ComfyUI-Lora-Manager) | `b96f131` | gen-studio: character_workflow; pod: Advanced_V33; pod: BasicT2I_V27; pod: T2I_V27 (+9 more) |
| [ComfyUI-Manager](https://github.com/Comfy-Org/ComfyUI-Manager) | `aa591a3` |  (+1 more) |
| [ComfyUI-mxToolkit](https://github.com/Smirnov75/ComfyUI-mxToolkit) | `7f7a0e5` | pod: qwen_clothing_transfer |
| [ComfyUI-ppm](https://github.com/pamparamm/ComfyUI-ppm) | `b273ad4` | pod: Advanced_V33; pod: T2I_V27; pod: armin (+8 more) |
| [Comfyui-QwenEditUtils](https://github.com/lrzjason/Comfyui-QwenEditUtils) | `cdd4d02` | pod: qwenedit2511_character_replacement |
| [ComfyUI-RvTools_v2](https://github.com/r-vage/ComfyUI-RvTools_v2) | `d3f7e8b` | pod: Qwen_SwapAnything_Native_Sam31 |
| [ComfyUI-See-through](https://github.com/jtydhr88/ComfyUI-See-through) | `98d754b` | gen-studio: seetrough; pod: seetrough |
| [ComfyUI-utils-nodes](https://github.com/zhangp365/ComfyUI-utils-nodes) | `c81ccb9` | pod: qwenedit2511_character_replacement |
| [comfyui-various](https://github.com/jamesWalker55/comfyui-various) | `ddf36c6` | pod: qwenedit2511_character_replacement |
| [ComfyUI-VideoHelperSuite](https://github.com/Kosinkadink/ComfyUI-VideoHelperSuite) | `775ae69` | pod: 260106_MICKMUMPITZ_CCC_3-8_ADV |
| [ComfyUI_Comfyroll_CustomNodes](https://github.com/Suzie1/ComfyUI_Comfyroll_CustomNodes) | `d78b780` | pod: PotatCats-inpaint-V2.15-maskopacity; pod: qwenedit2511_character_replacement |
| [comfyui_controlnet_aux](https://github.com/Fannovel16/comfyui_controlnet_aux) | `c2655d2` | gen-studio: character_workflow; pod: 260106_MICKMUMPITZ_CCC_3-8_ADV; pod: Advanced_V33; pod: Detailer_V27 (+11 more) |
| [ComfyUI_essentials](https://github.com/cubiq/ComfyUI_essentials) | `9d9f4be` | pod: qwenedit2511_character_replacement; pod: sprites_clothing_transfer |
| [ComfyUI_IPAdapter_plus](https://github.com/cubiq/ComfyUI_IPAdapter_plus) | `a0f451a` | pod: Advanced_V33; pod: T2I_V27; pod: armin (+8 more) |
| [ComfyUI_JPS-Nodes](https://github.com/JPS-GER/ComfyUI_JPS-Nodes) | `0e2a9ac` | pod: Qwen_SwapAnything_Native_Sam31 |
| [ComfyUI_LayerStyle](https://github.com/chflame163/ComfyUI_LayerStyle) | `653b30c` | pod: Qwen_SwapAnything_Native_Sam31; pod: qwenedit2511_character_replacement |
| [ComfyUI_LayerStyle_Advance](https://github.com/chflame163/ComfyUI_LayerStyle_Advance) | `ffc35d0` | pod: qwenedit2511_character_replacement |
| [ComfyUI_Muye](https://github.com/muyexiuluo/ComfyUI-Muye-nodes) | `d1b252d` | pod: qwenedit2511_character_replacement |
| [ComfyUI_UltimateSDUpscale](https://github.com/ssitu/ComfyUI_UltimateSDUpscale) | `a5547db` | pod: Advanced_V33; pod: BasicT2I_V27; pod: Detailer_V27 (+11 more) |
| [LanPaint](https://github.com/scraed/LanPaint) | `2d7912f` | gen-studio: Wardrobe dress methods inpaint / loose (LanPaint_KSampler) |
| [masquerade-nodes-comfyui](https://github.com/BadCafeCode/masquerade-nodes-comfyui) | `432cb4d` | pod: PotatCats-inpaint-V2.15-maskopacity; pod: Qwen_SwapAnything_Native_Sam31 |
| [rgthree-comfy](https://github.com/rgthree/rgthree-comfy) | `bc48c6a` | gen-studio: character_workflow; gen-studio: qwen_image_edit_inpaint_workflow; gen-studio: qwen_image_edit_nsfw_inpaint_workflow; gen-studio: qwen_image_edit_nsfw_workflow; pod: Advanced_V33; pod: BasicT2I_V27; pod: Detailer_V27 (+21 more) |
| [was-node-suite-comfyui](https://github.com/ltdrdata/was-node-suite-comfyui) | `44de705` | pod: PotatCats-inpaint-V2.15-maskopacity |
| [z-tipo-extension](https://github.com/KohakuBlueleaf/z-tipo-extension) | `549a433` | pod: Advanced_V33; pod: T2I_V27; pod: armin (+8 more) |
