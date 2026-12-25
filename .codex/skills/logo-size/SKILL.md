---
name: logo-size
description: 按固定尺寸、格式和目录约定交付 Logo 素材、图片变体、平台图标及生成脚本。
---

# Logo 交付约定

S = {16, 24, 32, 36, 48, 64, 72, 96, 120, 128, 144, 160, 192, 224, 240, 248, 256, 300, 320, 384, 512, 1024}
ICO = {16, 32, 64, 96, 128, 256}
ICNS = {16@1x, 16@2x, 32@1x, 32@2x, 128@1x, 128@2x, 256@1x, 256@2x, 512@1x, 512@2x}

## 文件结构

```text
.
├── Export-{W}x{H}.{png|webp|avif}
├── Logo.ai
├── Logo.svg
├── Logo/
│   └── {s}x{s}.{png|webp|avif}
├── Maskable/
│   └── {s}x{s}.{png|webp|avif}
├── Monochrome/
│   └── {s}x{s}.{png|webp|avif}
├── Icon/
│   ├── favicon.ico
│   └── Logo.icns
└── Scripts/
    └── 生成脚本
```

`s` 遍历 S，各格式全部交付，目录和文件名大小写固定。

## 素材与脚本

- 用户直接提供 Export、AI、SVG，Export 的宽高均大于 1024 像素
- 脚本以最大的 Export 为来源，生成三个变体目录的全部图片，以及包含 ICO、ICNS 所列资源的图标文件
- `Logo` 保留原始配色和透明度，`Maskable` 符合遮罩图标要求，`Monochrome` 为保留透明度的单色轮廓
