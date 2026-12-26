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

# sudo useradd zhen # 注意非root 用户不能直接加用户
sudo useradd -m zhen # 注意非root 用户不能直接加用户, Ubuntu 需要加 -m


# useradd 到底做了啥
# CentOS（课程环境）：
1）在4个用户管理文件中添加了相应的行
2）添加了该用户的家目录 /home/zhen
3) 添加了用户邮箱 /var/spool/mail/zhen

# Ubuntu（本机）：
1）在4个用户管理文件中添加了相应的行       # 与 CentOS 相同
2）不添加家目录 /home/zhen                 # 要建家目录需写 useradd -m zhen
3）不添加用户邮箱 /var/spool/mail/zhen     # Ubuntu 默认不创建

# 为什么不同：两个默认设置不一样
# - 家目录：看 /etc/login.defs 里的 CREATE_HOME
#     CentOS 有 CREATE_HOME yes          → 建家目录
#     Ubuntu 没有这一行                   → 不建
# - 用户邮箱：看 /etc/default/useradd 里的 CREATE_MAIL_SPOOL
#     CentOS 有 CREATE_MAIL_SPOOL=yes     → 建邮箱
#     Ubuntu 没有这一行                   → 不建

grep zhen /etc/passwd
zhen:x:1006:1006::/home/zhen:/bin/sh

sudo grep zhen /etc/shadow
zhen:!:20809:0:99999:7:::

grep zhen /etc/group
zhen:x:1006:

sudo grep zhen /etc/gshadow
zhen:!::

# sudo useradd -m zhen # 注意非root 用户不能直接加用户, Ubuntu 需要加 -m
# # 报错 useradd: user 'zhen' already exists
# # 原因：前面 sudo useradd zhen 已经建好了用户 zhen（只是没有家目录），useradd 不能重复添加同名用户，-m 也就没机会执行
# # 解决（二选一）：
# sudo userdel zhen         # 方法一：先删掉用户 zhen（它没有家目录，不用加 -r）
# sudo useradd -m zhen      #         再带 -m 重新添加，这次会建 /home/zhen
# sudo mkhomedir_helper zhen  # 方法二：保留现有用户 zhen，只给它补建家目录（从 /etc/skel 复制初始文件，属主设为 zhen）

ll -d /home/zhen          # 确认家目录已存在，属主为 zhen
drwxr-x--- 2 zhen zhen 4.0K Dec 21 23:56 /home/zhen

# # 补建用户邮箱（Ubuntu 的 useradd 默认不建，-m 也不管邮箱）
# # 邮箱就是一个以用户名命名的空文件；Ubuntu 中 /var/spool/mail 是指向 /var/mail 的链接，两个路径是同一个目录
# sudo touch /var/mail/zhen          # 建空文件 zhen，作为该用户的邮箱
# sudo chown zhen:mail /var/mail/zhen  # 属主设为 zhen，属组设为 mail（邮件程序靠 mail 组写入）
# sudo chmod 660 /var/mail/zhen      # 只有 zhen 和 mail 组可读写，其他人不能看

ll /var/spool/mail/zhen            # 确认：应显示 -rw-rw---- zhen mail，与 CentOS 上 useradd 建的一样
-rw-rw---- 1 zhen mail 0 Dec 21 23:58 /var/spool/mail/zhen




# 3.2 passwd 设置密码

# 3.2.1 超级用户修改其他人的密码
passwd  user_name
# -S check information
# -l   lock user + 本质上就是添加了2个 !!
# -u unlock user + remove the two !!
# -l -u 是小写
# --stdin accept the string from pipe ，不再需要用户手工输入，主要用于shell 编程时候批量添加用户的时候

sudo passwd -S lena  # 查看 lena 的密码状态及密码期限设置
# lena  P  2026-07-23  0  99999  7  -1

# 输出列：用户名 状态 最近改密日 最小间隔 最长有效期 到期提醒天数 过期后失效天数
# P：密码字段中有可用的密码哈希；
# CentOS 版本显示 PS，表示密码已设置
# 2026-07-23：密码最近一次修改日期，对应 /etc/shadow 第 3 字段
# 0：修改密码后至少等待 0 天才能再次修改，对应 /etc/shadow 第 4 字段
# 99999：密码最长有效期为 99999 天，对应 /etc/shadow 第 5 字段
# 7：密码到期前 7 天开始提醒，对应 /etc/shadow 第 6 字段
# -1：密码到期后不额外等待就禁用账号；对应 /etc/shadow 第 7 字段，-1 表示不设置失效期限
# /etc/shadow 每行按冒号分隔：第 2 字段存密码哈希或锁定标记，后续第 3–7 字段存上述日期和期限

# passwd -S 将这些 shadow 字段整理成可读摘要；P/PS 状态依据第 2 字段判断，不显示密码哈希


# reference
# ~Code/Linux_and_Cluster_for_Omics/Linux_Code_LampBrother/Chapter11_shell_programming/9_for_loop/8_add_user_batch.sh

# 3.2.2 普通用户修改自己的密码
passwd  # 注意不加用户名，只能改自己的密码

# 3.3 usermod 修改已存在用户
# change user information, such as -G, -u, -c, 
# -L, -U  这里是大写
usermod
# -L add !, one ! ， 一个！
# -U remove the "!"


# 3.4 chage 修改用户状态
chage
# -d 密码的最后一次修改时间
# -M 密码有效期
sudo chage lena

# Changing the aging information for lena
# Enter the new value, or press ENTER for the default
#         Minimum Password Age [0]: 
#         Maximum Password Age [99999]: 
#         Last Password Change (YYYY-MM-DD) [2026-07-23]: 
#         Password Expiration Warning [7]: 
#         Password Inactive [-1]: 
#         Account Expiration Date (YYYY-MM-DD) [-1]: 

chage  -d 0 lamp
# 这个用户的修改日期归0
# 一旦登录就要修改密码
# 这在用户管理的时候很有用，也保证了系统安全



# 3.5 userdel 删除用户
userdel -r user_name
# -r 同时删除家目录， 绝大多少情况下必须

# 实际上就是修改4个文件并删除2个文件

# modify 4 files
/etc/passwd
/etc/shadow
/etc/group
/etc/gshadow

# delete 2 folder
/var/spool/mail/user_name
/home/user_name



# 3.6 id 查询 用户的 uid 和 gid， 包括附加组 === 这是一个很好的功能
id user_name
id lena



# 4. 切换用户身份, switch user

# 4.0 
whoami # check who is the current user

# 4.1 su 
# CentOS 通常在安装时设置 root 密码，root 账号未锁定且密码可用时可执行 su - root，并输入 root 密码
# su 是否允许还受 PAM 等系统策略影响；普通用户自己的密码和 sudo 权限本身不能代替 root 密码

su user_name
su - root

# Ubuntu 默认通常锁定 root 账号，因此即使当前用户能用 sudo，也不能直接用 su 输入自己的密码切换
# su: Authentication failure

# su 要求输入 root 账号的密码；认证失败表示密码不正确，或 root 账号被锁定/未设置可用密码

# 有 sudo 权限时可用 
sudo -i     # 进入 root 登录 shell；
# 若要启用 root 密码登录，需用 sudo passwd root 设置密码
# - 连带操作环境一起切换, 一般需要, 重要

exit # 退出当前用户


su - root -c "useradd bao"
# -c 只执行一条命令， 类似sudo， 并不切换用户身份


# 4.2 sudo 切换成root暂时执行一条命令
sudo
