# 1. 用户相关的目录 (directories)

# 1.1 普通用户的家目录 home directory
/home/user_name/
# CentOS/RHEL default   permission 700 --课程环境；由 /etc/login.defs 的 UMASK 077 决定
# Ubuntu 21.04+ default permission 750（/etc/login.defs 的 HOME_MODE 0750）

ls -ld /home/lena                      # 本机 Ubuntu 24.04 实测
drwxr-x--- 41 lena lena 4096 Dec 19 21:23 /home/lena

# 1.2 超级用户的家目录
/root
# default permission 550（CentOS/RHEL：dr-xr-x---）

# Ubuntu default permission 是 700
sudo ls -ld /root                      # -d 只看 /root 本身的权限，其实不加 sudo 也能看
# drwx------ 5 root root 4096 Dec 19 00:44 /root


# 1.3 把普通用户改成超级用户
# windows 是把该用户加入管理员组
# Linux 是把该用户的UID 改成管理员的UID = 0
# 其家目录不变，权限变成root的权限

# 注： linux 就是通过提示符说明当前用户是普通用户还是超级用户：$ vs #  ===<<<<<<<<

# 1.4 mail
/var/spool/mail/user_name/

# 1.5 skel file 创建新用户的模版位置，可在此添加文件，则新用户自动copy此文件
/etc/skel


# 2. 两个添加新用户的默认设置

# 2.1 添加用户只会自动生成几个隐藏文件(以 . 开头的文件)
# 这些文件都是从 /etc/skel 复制到新用户家目录的
ls -A /etc/skel                        # -A 显示隐藏文件（不含 . 和 ..），本机 Ubuntu 24.04 实测
# .bash_logout  .bashrc  .profile

# .bash_logout    退出登录 (logout) 时执行
# .bashrc         每次打开交互式 bash 时执行：别名 (alias)、提示符等
# .profile        Ubuntu：登录 (login) 时执行，设置 PATH 等环境变量
# .bash_profile   CentOS/RHEL 课程环境用它代替 .profile，作用相同

# 2.2 useradd 命令的默认值
/etc/default/useradd
# Inactive=-1
# Expire=
# SHELL=/bin/bash
# SKEL=/etc/skel
# CREATE_MAIL_SPOOL=yes

# 2.3 用户密码等的默认值
/etc/login.defs
# PASS_MAX_DAYS=99999, 180
# PASS_WARN_AGE=7
# ENCRYPT_METHOD SHA512



# 3. 用户管理命令

# 3.1 useradd 添加用户
useradd user_name

useradd zhen
useradd 到底做了啥

CentOS（课程环境）：
1）在4个用户管理文件中添加了相应的行
2）添加了该用户的家目录 /home/zhen
3) 添加了用户邮箱 /var/spool/mail/zhen

Ubuntu（本机）：
1）在4个用户管理文件中添加了相应的行       # 与 CentOS 相同
2）不添加家目录 /home/zhen                 # 要建家目录需写 useradd -m zhen
3）不添加用户邮箱 /var/spool/mail/zhen     # Ubuntu 默认不创建

为什么不同：两个默认设置不一样
- 家目录：看 /etc/login.defs 里的 CREATE_HOME
    CentOS 有 CREATE_HOME yes          → 建家目录
    Ubuntu 没有这一行                   → 不建
- 用户邮箱：看 /etc/default/useradd 里的 CREATE_MAIL_SPOOL
    CentOS 有 CREATE_MAIL_SPOOL=yes     → 建邮箱
    Ubuntu 没有这一行                   → 不建


# 3.2 passwd 设置密码
passwd  user_name
# -S check information
# -l lock user + !! two !!
# -u unlock user + remove the two !!
# --stdin accept the string from pipe

# reference
# ~Code/Linux_and_Cluster_for_Omics/Linux_Code_LampBrother/Chapter11_shell_programming/9_for_loop/8_add_user_batch.sh

# 3.3 usermod 修改已存在用户
# change user information, such as -G, -u, -c, -L, -U
usermod
# -L add !, one !
# -U remove the "!"

# 3.4 chage 修改用户状态
chage
# -d 密码的最后一次修改时间
# -M 密码有效期

chage  -d 0 lamp
# 这个用户的修改日期归0
# 一登录就要修改密码

# 3.5 userdel 删除用户
userdel -r user_name
# -r 同时删除家目录， 一般情况下必须

# 实际上就是修改或者删除6个文件

# modify 4 files
/etc/passwd
/etc/shadow
/etc/group
/etc/gshadow

# delete 2 folder
/var/spool/mail/user_name
/home/user_name

# 3.6 id 查询uid  gid
id user_name


# 4. 切换用户身份, switch user

# 4.1 su
su user_name
su - root
# - , 更重要
# - 连带环境一起切换, 一般需要

su - root -c "useradd bao"
# -c 只执行一条命令， 类似sudo


# 4.2 sudo 切换成root暂时执行一条命令
sudo
