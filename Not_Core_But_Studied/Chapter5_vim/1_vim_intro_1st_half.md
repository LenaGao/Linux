### \*\*\*\*Intruction to Vim:\*\*\*\*

Vim is a file editor \# 在终端里编辑文本文件

3 mode: \# Normal mode（命令模式）、Insert mode（插入模式）、Command-line mode（编辑模式）

vim file [直接进入命令模式]{style="color:gold"} \# 打开 file（不存在则新建），启动后处于命令模式

命令模式下 ["aio" 进入插入模式]{style="color:magenta"} , esc 退出插入模式， , :wq 保存并退出 \# 只有插入模式下按键才作为文字输入；Esc 回到命令模式

命令模式下 [":" 进入编辑模式]{style="color:cyan"} , enter run the cmd , :q 退出命令模式 \# 冒号后输入命令、回车执行；:q 退出整个 vim，有未保存的修改时拒绝退出

:n \# :8 go to nth line (8th line) — 跳到第 n 行

Cmd Mode : vim filename , :wq quit \# 打开文件即处于命令模式，:wq 保存并退出 vim

Insert Mode : a i o , Esc \# 用 a / i / o 从命令模式进入插入模式，Esc 退回

Edit Mode : start with :, then input cmd in edit mode c, q to quit \# 以 : 开头输入命令，回车执行

# ===================

Cmd Mode : vim filename , :wq quit

Insert Mode : a i o A I O , Esc \# 六个键都进入插入模式，区别只在开始输入的位置

a append the folling character \# 在光标所在字符之后开始输入

A append the folling line \# 在当前行行尾开始输入

i insert before the character \# 在光标所在字符之前开始输入

I insert before the line \# 在当前行行首（第一个非空白字符前）开始输入

o insert a new line in the next line \# 在当前行下方新开一行并开始输入

O insert a new line in the Above line \# 在当前行上方新开一行并开始输入

u \# UNdo — 撤销上一步修改，Ctrl+r 重做（redo） ============= \<\<\<\<\<\<\<\<\<\<\<\<\<\<\<

set nu \# 在当前文件中设置行号（显示行号）；命令模式下输入 :set nu

set nonu \# 在当前文件中取消行号显示；命令模式下输入 :set nonu

\$ line end \# 光标跳到行尾

0 line beging \# 光标跳到行首（第 1 列）

gg to 1st line \# 跳到文件第一行

G to the last line \# 跳到文件最后一行

:1000 \# to line 1000 — 跳到第 1000 行，即 :n 的用法

x \# del a character — 删除光标所在的一个字符

nx \# del n character — 从光标起删除 n 个字符，如 3x

dd \# del a line — 删除当前行，删掉的内容可以用 p 粘贴（剪切）

ndd \# del n line — 从当前行起删除 n 行，如 5dd

dG \# del to the end of file — 删除当前行到文件末尾的所有行

D \# del to end of line — 删除光标处到行尾的内容

:999,1006d \# del the lines in the range — 删除第 999 到 1006 行；范围用逗号分隔，原写法 :999-1006d 会被计算成 999−1006，报错 E16: Invalid range

u \# UNdo — 撤销上一步修改

yy p dd p \# paste to next line — yy 复制当前行，dd 剪切当前行，p 粘贴到当前行下方

ndd P \# P paste to the Above line — 剪切 n 行后，P 粘贴到当前行上方

r \# replace a character — 替换光标处的一个字符，替换后仍处于命令模式

R \# replace a string until Esc to end replace — 进入 Replace mode（替换模式），输入逐个覆盖原字符，Esc 结束

/string \# search — 从光标处向下查找 string

set ic \# ignore case — 查找时忽略大小写；命令模式下输入 :set ic，:set noic 恢复

n \# next string — 跳到下一个匹配，N 跳到上一个

:%s/old/new/g #global replacement — 在全部行（%）中把 old 替换为 new，g 表示替换每行内的所有匹配

:n1, n2 s/old/new/g #global replacement — 只在第 n1 到 n2 行之间替换

:n1, n2 s/old/new/c #global replacement with asking — c 表示每处替换前询问 y/n；只写 c 时每行只替换第一个匹配，全部替换并询问写 /gc

:wq \# 保存并退出

:wq! #save by force — 强制保存并退出，用于只读文件等情况

ZZ == :wq \# 命令模式下直接按 ZZ，不需要冒号

Edit Mode : start with :, then input cmd in edit mode c, q to quit
