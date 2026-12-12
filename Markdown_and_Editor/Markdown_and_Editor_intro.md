# Markdown 与编辑器简介

## 1 Markdown 是什么

Markdown 是一种纯文本标记语言：文件本身只是普通文字，用少量符号标出格式，再由渲染器（renderer）显示成带格式的页面。`.md` 文件可以用任何文本编辑器打开，也可以直接放进 git 管理。

| 写法 | 效果 |
|------|------|
| `# 标题` / `## 二级标题` | 一级、二级标题（`#` 越多级别越低，最多 6 级） |
| `**粗体**`、`*斜体*` | **粗体**、*斜体* |
| `- 项目` 或 `1. 项目` | 无序列表、有序列表 |
| `` `code` `` | 行内代码 |
| 三个反引号 ```` ``` ```` 包住多行 | 代码块（第一行后可写语言名，例如 ```` ```bash ````） |
| `[文字](网址)` | 链接 |
| `![说明](图片路径)` | 图片 |
| `> 引用` | 引用块 |
| `$x^2$`、`$$\sum x$$` | 行内公式、独立公式（需要渲染器支持 KaTeX / MathJax） |
| `---` | 分隔线 |
| `\| a \| b \|` 加 `\|---\|---\|` | 表格 |

注意：`#` 开头的一行会被当成标题渲染。笔记里像 `# ===================` 这样的分隔行，在渲染模式下会变成一个大标题；想保留原样，就把它放进代码块，或者改用 `---`。

## 2 Positron 里打开 `.md` 的几种方式

点编辑器右上角的 **Markdown Editor ⌄** 下拉菜单（或者右键文件 → **Open With…**），可以切换打开方式：

| 选项 | 来自 | 能否编辑 | 特点 |
|------|------|------|------|
| Markdown Editor - Markdown Editor Ultra | 扩展 Markdown Editor Ultra | 能，所见即所得 | 基于 Vditor，像 Typora 一样边写边渲染；有工具栏和大纲（outline） |
| Markdown Editor | 同一个扩展的另一个入口 | 能，所见即所得 | 与上一项是同一个编辑器 |
| Text Editor | Positron 自带 | 能，纯文本 | 看到的就是源码，最可靠；vim 键位、查找替换都在这里用 |
| Markdown Preview | Positron 自带 | 不能，只读 | 显示渲染结果；配合 Text Editor 分屏使用 |
| Quarto Visual Editor - Quarto | Quarto 扩展 | 能，所见即所得 | 为 `.qmd` 设计；保存时会把整篇 Markdown 改写成 Quarto 的统一格式 |

最底下的 **Set Default for '\*.md'** 用来设定以后双击 `.md` 时默认用哪一种。

## 3 推荐：用 Markdown Editor（Ultra）所见即所得编辑

### 3.1 设为默认

1. 下拉菜单 → **Set Default for '\*.md'** → 选 **Markdown Editor - Markdown Editor Ultra**。
2. 也可以在命令面板（`Ctrl+Shift+P`）运行 `Markdown Editor: Toggle Markdown Editor Default Mode`。
3. 在纯文本编辑器里按 `Ctrl+Shift+Alt+M`，可以把当前文件切换到 Markdown Editor 打开。

### 3.2 编辑器内部的三种模式

这个编辑器本身还有三种模式，在工具栏的 **编辑模式** 按钮里切换：

| 模式 | 快捷键 | 表现 | 适合 |
|------|------|------|------|
| 所见即所得（WYSIWYG） | `Ctrl+Alt+7` | 完全看不到 Markdown 符号，像 Word | 不想看符号、只写文字 |
| 即时渲染（Instant Rendering, IR） | `Ctrl+Alt+8` | 光标所在的那一段显示源码符号，其他段落显示渲染效果，与 Typora 相同 | 日常写笔记（扩展作者推荐） |
| 分屏预览（Split View, SV） | `Ctrl+Alt+9` | 左边源码、右边预览 | 检查格式细节 |

### 3.3 常用操作

| 操作 | 方法 |
|------|------|
| 加粗 / 斜体 | `Ctrl+B` / `Ctrl+I` |
| 标题 | 行首输入 `## ` 加空格，自动变成标题 |
| 插入代码块 | 输入 ```` ``` ```` 加语言名再回车 |
| 粘贴图片 | 直接 `Ctrl+V`，图片自动保存到同目录下的 `assets/` 文件夹 |
| 看大纲 | 编辑器左侧的大纲面板，点击标题跳转 |
| 回到源码 | 下拉菜单切换到 **Text Editor** |

### 3.4 相关设置

在 Settings（`Ctrl+,`）里搜索 `markdown-editor`：

| 设置项 | 默认值 | 作用 |
|------|------|------|
| `markdown-editor.isDefault` | false | 设为 true 后，所有 `.md` 都用这个编辑器打开 |
| `markdown-editor.showToolbar` | true | 是否显示工具栏 |
| `markdown-editor.imageSaveFolder` | assets | 粘贴图片的保存目录（相对于当前 `.md` 文件） |
| `markdown-editor.useVscodeThemeColor` | false | 设为 true 后背景色跟随 Positron 主题（深色主题下推荐打开） |
| `markdown-editor.showOutlineByDefault` | true | 打开文件时是否显示大纲 |

## 4 注意事项

- **所见即所得编辑器会改写源码。** 保存时它把内容重新生成为 Markdown，可能统一列表符号、给特殊字符加 `\` 转义、调整空行。像 vim 笔记里大量使用的 `# ====`、`<<<<`、多个连续空格这类自由排版的纯文本，最容易被改动。第一次用某个文件之前先 `git commit`，保存后用 `git diff` 看看改了什么。
- **大量命令、对齐排版的笔记**（例如 `Cmd Mode : vim filename`）放进代码块里最稳妥，任何编辑器都会原样保留。
- **同一个文件不要同时在两种编辑器里修改**，后保存的一方会覆盖另一方。
- **刚输入的字母自动消失**（2026-12-11 遇到：在 "Vim is a File " 后输入 `Edi`，三个字母立刻消失）。原因是自动保存（auto save）与扩展的同步机制冲突：
  1. 编辑器里的输入不是每敲一个键就写回文档，而是隔一小段时间同步一次；
  2. 设置里 `files.autoSave` 为 `afterDelay`，停顿约 1 秒就自动保存；
  3. 扩展监听文档的每次变化，保存也算一次变化。只要不是它自己写入的，300 ms 后就用文档内容整体刷新编辑器；
  4. 刚敲的字母还没同步进文档就被这次刷新覆盖了。

  解决：在 `settings.json` 里只对 Markdown 关闭停顿后的自动保存，改为切换窗口或标签时再保存：

  ```json
  "[markdown]": {
      "files.autoSave": "onFocusChange"   // Markdown 文件只在焦点离开时自动保存，避免打字中途刷新编辑器 ====<<<<
  }
  ```

  在 Text Editor 模式下没有这个问题，因为那里没有第二份需要同步的内容。
- `.qmd`（Quarto）文件用 Quarto Visual Editor；普通 `.md` 用 Markdown Editor，不建议用 Quarto Visual Editor 编辑普通 `.md`，因为它会按 Quarto 规则改写整篇文件。
