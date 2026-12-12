# Linux 文本编辑器：历史与趋势

## 1 我的使用轨迹

| 阶段 | 主力工具 | vim 的使用 |
|------|------|------|
| 早期 | vim，偶尔用 nano、Emacs | 大量使用，编辑脚本、配置文件、笔记都用它 |
| RStudio 阶段 | RStudio | 明显减少；RStudio 能直接打开和编辑各种文本文件，既方便又有语法高亮、补全 |
| 最近一年 | Positron 为主，少量 VS Code | 基本不再使用 |

问题：vim 和类似的 Linux 终端文本编辑器，是否在大幅度消退？结论见第 5 节。

## 2 编辑器家谱

| 年份 | 编辑器 | 说明 |
|------|------|------|
| 1969–1971 | ed | Unix 最早的行编辑器（line editor），一次只能看到一行，没有全屏界面 |
| 1976 | vi | Bill Joy 为 BSD 写的全屏编辑器，名字取自 visual；模式编辑（modal editing）从这里开始 |
| 1976 / 1984 | Emacs / GNU Emacs | Richard Stallman 等人开发；用 Emacs Lisp 扩展，几乎可以做成"操作系统" |
| 1989 | pico | 随邮件客户端 Pine 发布的简易编辑器 |
| 1991 | Vim | Bram Moolenaar 开发，名字意为 Vi IMproved；后来成为大多数 Linux 发行版的 vi |
| 1999 | nano | pico 的自由软件替代品，屏幕底部直接列出快捷键，新手最容易上手 |
| 2011 | RStudio | R 的 IDE（Integrated Development Environment，集成开发环境） |
| 2014 | Neovim | Vim 的分支（fork），用 Lua 配置，内置 LSP，插件生态活跃 |
| 2015 | VS Code | 微软的开源图形编辑器，靠扩展生态迅速成为最流行的编辑器 |
| 2024 | Positron | Posit（原 RStudio 公司）基于 VS Code 开源代码 Code-OSS 开发的数据科学 IDE，同时支持 R 和 Python |

两个对照：

- **编辑器之战（editor war）**：vi 与 Emacs 的争论持续了几十年。vi 派讲究按键少、启动快；Emacs 派讲究可扩展、一个程序做所有事。
- **2023 年 8 月 Bram Moolenaar 去世**，之后 Vim 由社区维护（2024 年发布 9.1，并题献给他）。新用户和新插件更多流向 Neovim。

## 3 三个经典终端编辑器对比

| 项目 | vim | nano | Emacs |
|------|------|------|------|
| 学习曲线 | 陡：先要理解模式 | 平：打开就能打字 | 陡：大量 `Ctrl` / `Alt` 组合键 |
| 预装情况 | 几乎所有 Linux 都有 vi 或 vim | Ubuntu、Debian 等多数发行版预装 | 通常需要另行安装 |
| 核心思想 | 模式编辑：普通模式下按键是命令，插入模式下才是输入 | 所见即所得的简单编辑 | 无模式，按键组合调用命令，可用 Lisp 无限扩展 |
| 退出 | `Esc` 后 `:wq` 保存退出，`:q!` 不保存退出 | `Ctrl+O` 保存，`Ctrl+X` 退出 | `Ctrl+X Ctrl+S` 保存，`Ctrl+X Ctrl+C` 退出 |
| 现在最适合 | 服务器上快速改文件；也作为键位习惯存在于各种 IDE 中 | 临时改一两行配置 | 深度用户的长期工作环境（org-mode、Magit 等） |

同类工具还有：micro（像 nano，但支持鼠标和常见快捷键 `Ctrl+S`/`Ctrl+C`）、Helix（受 vim 和 Kakoune 启发的现代模式编辑器）、Kakoune、joe、mcedit（Midnight Commander 自带）。

## 4 为什么 vim 用得越来越少

1. **IDE 的编辑功能已经足够好**：RStudio、VS Code、Positron 自带语法高亮、自动补全、多光标、全局查找替换、git 图形界面，而且鼠标操作学习成本几乎为零。
2. **远程开发不再需要在服务器上开编辑器**：VS Code 和 Positron 的 Remote-SSH 让本地图形界面直接编辑服务器上的文件；WSL 中的文件也可以直接在 Windows 下的 IDE 里打开。以前"ssh 上去只能用 vim"的场景少了很多。
3. **语言服务器协议（LSP, Language Server Protocol）把"智能"从编辑器里分离出来**：代码补全、跳转定义等由独立的语言服务器提供，任何编辑器都能接入。vim 不再是唯一的高效选择，图形编辑器同样受益。
4. **数据科学工作流以 notebook 和 Quarto 为中心**：`.ipynb`、`.qmd` 需要图表、表格的即时显示，终端编辑器天然不适合。
5. **AI 辅助编程集中在图形 IDE 里**：Copilot、Claude Code、Positron Assistant 等工具都优先集成到 VS Code 系 IDE。

参考数据（Stack Overflow 年度开发者调查，可多选，数字为约数）：2024 年 VS Code 约 74%，Vim 约 22%，Neovim 约 12%，nano 约 9%，Emacs 约 5%。Vim 的占比多年来缓慢下降，Neovim 在上升；但两者合计仍远高于 Emacs。

## 5 结论：是"退居二线"，不是消失

可以说，**作为日常主力编辑器，vim 和终端编辑器的地位已经大幅消退**，尤其是在数据科学领域：RStudio、Positron 这类 IDE 完全覆盖了编辑需求。你的轨迹（vim → RStudio → Positron）正是这个领域的典型路线。

但要说它们整体消亡，并不准确，原因有三：

1. **服务器和应急场景无可替代**：救援模式（rescue mode）、只能 ssh 的机器、Docker 容器里，往往只有 vi。系统管理命令默认也会调用它，例如 `visudo`、`crontab -e`、`git commit`、`systemctl edit`。
2. **vim 键位以插件形式活在各种 IDE 里**：VS Code 的 Vim 扩展安装量数以百万计；JetBrains（IdeaVim）、Jupyter、浏览器（Vimium）、Obsidian 都有 vim 模式。很多人不再用 vim 这个程序，却仍在用 vim 的操作方式。
3. **终端工作流正在回潮**：Neovim 生态活跃；AI 命令行代理（如 Claude Code）运行在终端里，让终端重新成为常用工作环境。

一句话：**vim 从"主力编辑器"变成了"必备的生存技能"和"一种键位标准"。**

## 6 建议保留的最小技能

不必再精通 vim，但下面这几条值得记住，以备在服务器上应急：

```bash
vim /etc/hosts          # 打开文件；默认处于普通模式（normal mode）
# i                     # 进入插入模式，开始输入
# Esc                   # 回到普通模式
# :wq                   # 保存并退出
# :q!                   # 不保存，强制退出 ====<<<<
# /关键词  然后 n       # 向下查找，n 跳到下一个匹配
# dd / u                # 删除整行 / 撤销

export EDITOR=nano      # 让 git commit、crontab -e 等命令改用 nano 打开（写进 ~/.bashrc 可长期生效）
```
