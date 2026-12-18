# 用户和用户组有4个用户信息文件
/etc/passwd    # 用户基本信息文件 
/etc/shadow    # 用户密码文件
/etc/group     # 组基本信息文件 
/etc/gshadow   # 组密码文件

# 直接查看文件
vim /etc/passwd
# cat /etc/passwd

# 直接查看文件，格式似乎很复杂，那么使用帮助 -- 
# (1) 命令的帮助 用数字 1
man 1 passwd   # cmd manuel  

# (2) 配置文件的帮助 用 数字5 ，
man 5 passwd     # configure file manuel，注意直接是配置文件名，No path

# 7.1 # 在debian系列 和 red hat enterprise linx （RHEL/rhel）系列不一样 
ll /etc/passwd
ll /etc/shadow
ll /etc/group
ll /etc/gshadow

# 每一行是一个用户，包含用:分割的7个字段

# 7 section
# user_name,
# x for passwd (密码标志, x不能省略，没有密码则可以本地直接登录， 不能ssh登录) , 早期密码就是在，但现在在/etc/shadow    # 用户密码文件中
# uid,  user id
# gid, 
# addtional info (not necessary), 
# home directory 
# default shell 


# 7.1 用户名
user_name

# 7.2 
x # 密码标志/标识

# 7.3
uid ==0  root #  uid 为 0 的一定是管理员， root 不一定是，

# 7.4 初始组和附加组
# A user belong to a primary group, and many addtional secondary groups if needed 
gid # groupid 

# 每一个用户都有一个初始组，必须有一个初始组，一般就是和用户名同名的组是这个用户的初始组
# 附加组，用户可以加入其他的用户组，附加组可以有多个

# 7.5
# root, 默认是root，但可以添加其他任意说明， 
# 手工添加的经常就没有说明，here就是空的  

# 7.6
# home directory  # 家目录/宿主目录
# normal use /home/user_name/
# root  /root

# 7.7
# login shell  # 登录之后的shell, shell就是linux的命令解释器 /bin/bash， 这是解释器的最主流的一种，但也有其他
# /bin/bash
# /sbin/nologin   # 不允许登录
# /sbin/halt      # 也无法登录


# 如果强制把另一个用户的uid 改成0, 则这个用户也被认为是root
实际上也是真实的常用办法，把这个用户改成管理员

uid 1- 499， (1-999) 是伪用户，系统启动和管理用的

500-65535 默认， 可以添加到 2^32个用户



Section 2  ======= Shadow
ll /etc/passwd # 权限644
ll /etc/shadow # 权限000 000 000， 和软连接 777 777 777 正好相反





# 9 section
# 1-3
# user_name, Encrypted string of password, last mofification of renewed password 
# 4-5
# the space between 2 continuous password changes,  effective time within last modification , e.g. 90
# 6-7
# notice time before expiration data , Grace Period after expiration (-1 means always effetive)
# 8-9
# 失效时间(只能用时间戳表示)， 不管有没有到期， 保留(未使用)

# Encrypted string of password  + ! or !!, stop the use from login
# Timestamp: the date start from 1970-01-01

# 时间戳换算成日期 
date -d "1970-01-01 20416 days"
date -d @1731792660 #秒

# Mon Nov 24 12:00:00 AM EST 2025 
# 日期换算成时间戳 
echo $(( $(date --date="2025/01/01" +%s ) /86400 +1 ))
# 20090

echo $(( $(date +%s) / 86400 )) # current date's time stamp 
# 20416

cat /etc/group
ll /etc/gshadow # 权限000 000 000， 和软连接 777 777 777 正好相反
sudo cat /etc/gshadow # 权限000 000 000， 和软连接 777 777 777 正好相反

# /etc/group 4 sections 
# 组名 , 组密码标志， GID ，组内附加用户
组管理员用户名?(组管理员还需要组密码进行管理)
root:x:0:
adm:x:4:gao
gao:x:1000:
sgx:x:106:
zhen:x:1001:

# /etc/gshadow 4 sections 
# 组名 , 组密码， 组管理员用户名(组管理员可通过组密码进行管理)， 组中附加用户， 
adm:::gao
tty:::
disk:::
lp:::
mem:::
kmem:::
wheel:::gao
cdrom:::gao