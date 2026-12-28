# 前面讲的特殊权限都是对文件/目录的权限

# root 把只能有超级用户执行的命令赋予普通用户执行

sudo  
# 的操作对象是系统命令 ===========<<<
# 原来只有超级用户执行的某些命令赋予普通用户执行的操作对象是系统命令 ===========<<<
# 不能把root 的密码给普通用户， 所以授予普通用户一些权限

# 前一个命令就是修改下一个文件，本质上完全相同
sudo visudo  
sudo cat /etc/sudoers

## Allows people in group wheel to run all commands
root  ALL=(ALL)       ALL
%wheel  ALL=(ALL)       ALL # wheel group
# 1st ALL (or 本机IP地址) computer belong to this organization
# 对单独一台服务器，写ALL 和本机IP 没区别
# 2nd ALL as root
# 3rd ALL cmd

% 代表某一组，而不是某个用户

# 其实root 不要赋予，这里是示例。
# 比如赋予 uid: zhen 
lena  ALL=(ALL)       ALL                   
# 第一个 ALL 是主机范围；
# 第二个(ALL) 是可选的 Runas 规范，表示可切换到任意目标用户； 可以没有
# 末尾 ALL 表示任意命令

sc  ALL=/sbin/shutdown -r now                
# 省略 (Runas) 规范时默认以 root 身份运行；
# 命令范围仅限这条 shutdown 命令
# 服务器只准重启不准关机

sudo -l

man 5 sudoers/

whereis shutdown

visudo # visudo:  just == vim /etc/sudoers: Permission denied

gao ALL=/sbin/shutdown -r now
sc  192.168.0.156=/usr/bin/vim # very Dangerour!  不要赋予这样的"工具"管理员权限 =================
# IP 被管理的IP， 本地IP， 本服务器IP


# sudo 的时候，原用户的各种配置均无法使用
Use the -E flag to preserve your user's environment variables, so sudo inherits your $HOME and loads your configs.

Example for editing a file with Vim:text

udo -E vim /path/to/file # -E
