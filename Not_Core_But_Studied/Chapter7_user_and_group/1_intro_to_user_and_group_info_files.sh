#### 1. 四个用户/组信息文件

# /etc/passwd    用户基本信息
# /etc/shadow    用户密码（shadow，影子文件）
# /etc/group     组基本信息
# /etc/gshadow   组密码

cat /etc/passwd                # 直接查看
man 5 passwd                   # 5 = 配置文件格式的手册，参数写文件名、不带路径
man 1 passwd                   # 1 = 命令的手册（passwd 命令）

# 权限：Ubuntu 与 RHEL 7 不同
ll /etc/passwd /etc/group      # 两者都是 644，所有人可读
ll /etc/shadow /etc/gshadow    # Ubuntu：640 root:shadow（只有 shadow 组可读）；RHEL 7：000（只有 root 能绕过权限读）
# -rw-r----- 1 root shadow 925 Dec  7 21:16 /etc/shadow


#### 2. /etc/passwd：每行一个用户，7 个字段用 : 分隔

# lena:x:1002:1002:Lena GAO,,,:/home/lena:/bin/bash
# 1) 用户名
# 2) 密码标志：x = 密码在 /etc/shadow；不能删，删成空则本地可免密登录（ssh 默认仍拒绝空密码）
# 3) UID（User ID）：0 = 超级用户；1–999 = 系统用户（system user，伪用户，RHEL 6 为 1–499）；1000+ = 普通用户
# 4) GID：初始组（primary group，通常与用户名同名，只能有 1 个）；附加组（supplementary group，可多个）不在这里，在 /etc/group 第 4 字段
# 5) 说明（GECOS），可空
# 6) 家目录：普通用户 /home/user_name，root 为 /root
# 7) 登录 shell：/bin/bash；/usr/sbin/nologin、/bin/false = 禁止登录；sync 用户的 /bin/sync = 登录后只执行 sync 即退出

# 判断管理员看 UID 而不是用户名：把任意用户的 UID 改成 0，它就拥有 root 权限 ====<<<<
# UID 范围由 /etc/login.defs 的 UID_MIN / UID_MAX 决定（Ubuntu 默认 1000–60000），内核上限 2^32−1


#### 3. /etc/shadow：每行一个用户，9 个字段

# 普通用户无权读取，需提权
sudo -i                        # Ubuntu：输入自己的密码，进入 root 的 login shell
sudo su -                      # 同上
su -                           # RHEL：输入 root 的密码；Ubuntu 的 root 默认被锁（!），会失败
su                             # 不带 -：只换身份，保留当前目录和原用户的环境变量
exit                           # 退回原用户
sudo vim /etc/shadow           # 不换身份，只让这一条命令以 root 执行

# rstudio-server:!:20512::::::
# lena:$y$j9T$PK87Mv9NSVpxOP.6q9HK5.$bHcsJLRRA11he6pv/zmGIWVmlgDZyOQh0IfLd9.Xdu/:20657:0:99999:7:::
# 1) 用户名
# 2) 密码哈希（hash）：$y$ = yescrypt（Ubuntu 22.04+），$6$ = SHA-512（RHEL）；以 ! 或 !! 开头 = 锁定，不能用密码登录
# 3) 最后一次修改密码的日期（天数，从 1970-01-01 起算，见第 5 节）
# 4) minimum age（最短间隔）：改完后至少过几天才能再改；0 = 随时可改
# 5) maximum age（有效期）：上次修改后几天必须改；99999 ≈ 永不过期
# 6) warning（警告期）：到期前几天开始提醒
# 7) inactive（宽限期）：到期后还能登录（并被要求改密码）的天数，过后账号停用；空 = 不限
# 8) 账号失效日期（天数）：到这天账号停用，与密码有效期无关；空 = 永不失效
# 9) 保留

# 第 4、5 字段方向相反、不能合并：4 防止连改几次又改回旧密码，5 强制定期换密码
# 可改密码的窗口：上次修改后第 [字段4, 字段5] 天；字段 6、7 都以字段 5 的到期日为基准

sudo chage -l user_name             # 把字段 3–8 换算成日期显示
sudo chage -m 7 -M 90 user_name     # -m 设字段 4，-M 设字段 5
sudo chage -M 90 user_name          # "每 3 个月必须改密码" 设的是字段 5，不是字段 4 ====<<<<
sudo passwd -x 90 user_name         # 同上（-x = maximum）
sudo chage -W 7 -I 3 user_name      # -W 设字段 6，-I 设字段 7
sudo chage -E 2027-01-01 user_name  # -E 设字段 8（账号失效日期）
# 新建用户的默认值来自 /etc/login.defs 的 PASS_MAX_DAYS 等，修改只影响之后新建的用户


#### 4. 锁定与解锁用户：在密码哈希前加 / 去掉 !

sudo usermod -L user_name   # Lock：加 1 个 !
sudo usermod -U user_name   # Unlock：去掉 !
sudo passwd  -l user_name   # lock：RHEL 加 !!，Ubuntu 加 !
sudo passwd  -u user_name   # unlock
sudo passwd  -S user_name   # 第 2 列：L = 已锁定，P = 有可用密码，NP = 无密码
# 新建用户未设密码时字段 2 也是 !!（RHEL）或 !（Ubuntu），同样不能用密码登录


#### 5. 时间戳（timestamp）与 date 命令

# shadow 中的日期 = 从 Unix epoch（1970-01-01 00:00 UTC）起的天数，epoch 当天是 day 0
# -d STRING / --date=STRING   显示 STRING 描述的时间，而不是现在
# -u / --utc                  按 UTC（Coordinated Universal Time，协调世界时）解释输入和显示输出，不用本机时区
#                             UTC 日常可视为 GMT（Greenwich Mean Time，格林威治时间）：UTC 按原子钟、GMT 按地球自转，差 < 0.9 秒；UTC 无夏令时

# 天数 / 秒数 → 日期
date -d "1970-01-01 20416 days"     # Mon Nov 24 12:00:00 AM EST 2025
date -d @1731792660                 # @ 后为秒数 → Sat Nov 16 04:31:00 PM EST 2024

# 日期 → 天数（秒数 ÷ 86400，不加 1，因为 epoch 是 day 0）
echo $(( $(date -u -d "2025-01-01" +%s) / 86400 ))   # 20089
echo $(( $(date -u -d "2027-01-01" +%s) / 86400 ))   # 20819
echo $(( $(date    -d "2027-01-01" +%s) / 86400 ))   # 20819：不加 -u，按本机时区 EST（Eastern Standard Time，UTC−5）的 0 点计算
echo $(( $(date +%s) / 86400 ))                      # 今天的天数

# 不加 -u 在本机结果相同只是巧合：
#   EST 0 点 = 05:00 UTC，只多 5 小时，整数除法舍去后仍是 20819
#   UTC 以东的时区会少 1 天：TZ=Asia/Shanghai 时 0 点 = 前一天 16:00 UTC → 20818 ====<<<<
#   所以换算 shadow 日期要加 -u


#### 6. /etc/group 与 /etc/gshadow

cat /etc/group
sudo cat /etc/gshadow


# 组基本信息文件
# 每添加一个用户，默认就会添加一个这个同名的用户组

# /etc/group，4 个字段：组名 : 组密码标志 x : GID : 附加成员（以该组为初始组的用户不列出）
# root:x:0:
# adm:x:4:gao
# gao:x:1000:

# 而初始用户先去用户文件，找到组ID， 再到group 文件查该组ID的初始用户

#组密码文件
# /etc/gshadow，4 个字段：组名 : 组密码（! 或空 = 无密码）: 组管理员 : 附加成员
# 组密码用的并不多，也不推荐使用
# adm:::gao
# wheel:::gao
# cdrom:::gao
# 常见的是管理员把一些用户加入管理员组，协助管理员工作，
# 但并不推荐，英文必须只有管理员才能干管理员的工作

windows 把普通用户改成管理员是把该用户加入管理员组，实际上是改的组ID
linux 是把这个用户改成管理员，也就是UID=0