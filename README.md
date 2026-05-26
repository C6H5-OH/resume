# OpenResume - 中文简历模板

A Chinese resume/CV template based on XeLaTeX, with support for photos, institution/company logos, certificates, and awards. Fully compatible with [Overleaf](https://www.overleaf.com/).

基于 XeLaTeX 的中文简历模板，支持照片、校徽/公司 logo、技能证书、获奖经历等模块。兼容 Overleaf 在线编译。

---

## Features

- Chinese typesetting with three font options (Fandol for Overleaf, Adobe fonts for local use)
- ID photo support (top-right corner)
- Institution/company logo inline with text
- Built-in modules: certificates, awards, job intent, etc.
- Well-commented source code for easy customization
- Overleaf-ready with auto XeLaTeX configuration via `latexmkrc`

## 特性

- 支持中文排版，提供三种字体方案
- 支持右上角添加证件照
- 支持学校/公司 logo 与文字同行显示
- 内置技能证书、获奖经历等常用模块
- 详细注释，方便阅读修改
- 兼容 Overleaf 在线编译，开箱即用

---

## Quick Start

### Overleaf (Recommended)

1. On Overleaf, click **New Project → Upload Project** and upload the zip of this repository
2. The compiler is auto-configured via `latexmkrc` — no manual setup needed
3. Edit `resume.tex` and start writing your resume

### Local Build

```bash
xelatex resume.tex
```

**XeLaTeX is required.** pdfLaTeX is not supported due to font and Chinese typesetting requirements.

## 使用方法

### Overleaf 在线使用（推荐）

1. 在 Overleaf 中点击 **New Project → Upload Project**，上传本项目的 zip 压缩包
2. 编译器已通过 `latexmkrc` 自动配置为 XeLaTeX，无需手动设置

### 本地编译

```bash
xelatex resume.tex
```

必须使用 **XeLaTeX** 编译，不支持 pdfLaTeX。

---

## Font Configuration

Three options are available — uncomment the one you need in `resume.tex`:

```latex
% Option 1: Overleaf (default, uses Fandol open-source fonts)
\usepackage[UTF8, fontset=fandol]{ctex}

% Option 2: Local build with bundled Adobe fonts (better rendering)
% \usepackage{zh_CN-Adobefonts_external}

% Option 3: System-installed Adobe fonts
% \usepackage{zh_CN-Adobefonts_internal}
```

## 字体配置（三选一）

在 `resume.tex` 开头切换：

```latex
% 方案一：Overleaf 在线编译（默认，使用 Fandol 开源字体）
\usepackage[UTF8, fontset=fandol]{ctex}

% 方案二：本地编译（使用项目内 Adobe 字体文件，效果更佳）
% \usepackage{zh_CN-Adobefonts_external}

% 方案三：系统已安装 Adobe 字体时
% \usepackage{zh_CN-Adobefonts_internal}
```

---

## Adding a Photo

1. Place your photo in the `images/` directory as `you.jpg`
2. Uncomment `\yourphoto{0.15}` in `resume.tex`
3. The parameter `0.15` means 15% of page width — adjust as needed

## 添加照片

1. 将照片放入 `images/` 目录，命名为 `you.jpg`
2. 在 `resume.tex` 中取消注释 `\yourphoto{0.15}`
3. 参数 `0.15` 表示照片宽度为页面宽度的 15%，可调整

---

## Adding a Logo

Replace the plain `\subsection` with the `\includegraphics` version:

```latex
% Without logo:
\subsection{\textbf{University}, Major, \textit{Degree} \hfill 2020.09 - 2024.06}

% With logo:
\subsection{\includegraphics[height=1.2em, valign=c]{images/logo.png}\hspace{0.5em}\textbf{University}, Major, \textit{Degree} \hfill 2020.09 - 2024.06}
```

Parameters:
- `images/logo.png` → logo image path (place in `images/` folder)
- `height=1.2em` → logo height, aligned with text (adjustable, e.g. `1em`, `1.5em`)
- `\hspace{0.5em}` → spacing between logo and text (adjustable)

## 添加学校/公司 logo

将 `\subsection` 中的普通标题替换为带 `\includegraphics` 的版本：

```latex
% 不加 logo：
\subsection{\textbf{学校名}，专业，\textit{学位} \hfill 2020.09 - 2024.06}

% 加 logo（将上面一行替换为下面这行）：
\subsection{\includegraphics[height=1.2em, valign=c]{images/logo.png}\hspace{0.5em}\textbf{学校名}，专业，\textit{学位} \hfill 2020.09 - 2024.06}
```

参数说明：
- `images/logo.png` → logo 图片路径，放在 `images/` 文件夹下
- `height=1.2em` → logo 高度，与文字对齐，可调整（如 `1em`、`1.5em`）
- `\hspace{0.5em}` → logo 与文字之间的间距，可调整

---

## Custom Commands

| Command | Description |
|---|---|
| `\name{姓名}` | Centered name display |
| `\contactInfo{手机}{邮箱}` | Contact info (phone + email) |
| `\otherInfo{1}{2}{3}{4}` | Additional info, up to 4 items, empty slots use `{}` |
| `\yourphoto{0.15}` | Top-right photo, parameter is width ratio |
| `\datedline{左}{右}` | Left-right aligned single line |
| `\role{角色}{描述}` | Italic role + plain description |
| `\certificate{证书名}{备注}{日期}` | Certificate entry, three-column aligned |
| `\award{奖项}{颁发机构}{日期}` | Award entry, three-column aligned |

## 自定义命令

| 命令 | 用途 |
|---|---|
| `\name{姓名}` | 居中显示姓名 |
| `\contactInfo{手机}{邮箱}` | 联系方式（手机 + 邮箱） |
| `\otherInfo{1}{2}{3}{4}` | 附加信息，最多4项，空位用 `{}` 占位 |
| `\yourphoto{0.15}` | 右上角照片，参数为宽度占比 |
| `\datedline{左}{右}` | 单行左右对齐布局 |
| `\role{角色}{描述}` | 斜体角色 + 普通描述 |
| `\certificate{证书名}{备注}{日期}` | 技能证书条目，三栏对齐 |
| `\award{奖项}{颁发机构}{日期}` | 获奖经历条目，三栏对齐 |

---

## File Structure

```
openresume/
├── resume.tex                    # Main document (edit this file)
├── resume.cls                    # Document class definition
├── latexmkrc                     # Overleaf compiler config (auto XeLaTeX)
├── fontawesome.sty               # Font Awesome icon support
├── linespacing_fix.sty           # Line spacing fix
├── zh_CN-Adobefonts_external.sty # Chinese font config (local font files)
├── zh_CN-Adobefonts_internal.sty # Chinese font config (system fonts)
├── fonts/                        # Font files
│   ├── fontawesome-webfont.ttf
│   ├── Main/                     # English fonts
│   └── zh_CN-Adobe/              # Chinese fonts
└── images/                       # Images (photos, logos, etc.)
```

## 目录结构

```
openresume/
├── resume.tex                    # 主文档（编辑此文件）
├── resume.cls                    # 文档类定义
├── latexmkrc                     # Overleaf 编译器配置（自动使用 XeLaTeX）
├── fontawesome.sty               # Font Awesome 图标支持
├── linespacing_fix.sty           # 行距修复
├── zh_CN-Adobefonts_external.sty # 中文字体配置（本地字体文件）
├── zh_CN-Adobefonts_internal.sty # 中文字体配置（系统字体）
├── fonts/                        # 字体文件
│   ├── fontawesome-webfont.ttf
│   ├── Main/                     # 英文字体
│   └── zh_CN-Adobe/              # 中文字体
└── images/                       # 图片（照片、logo等）
```

---

## Acknowledgements

This template is based on [billryan/resume](https://github.com/billryan/resume).

## 致谢

模板基于 [billryan/resume](https://github.com/billryan/resume) 修改。

---

## License

[Apache License 2.0](LICENSE)
