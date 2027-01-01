# Section 8.1.1 =======================================================================

# 1 What are ACLs (Access Control Lists)?

# 1.1 ACL 为文件和目录设置细粒度访问权限；
# 核心是学习Windows， 给每个文件夹和文件分配权限 ======= <<<<

# 1.2 在 Windows 中，可以针对单个用户或用户组分别授予读取、写入、修改等权限。


# 2 检查并启用文件系统的 ACL 支持
# 查看分区是不是支持acl权限 === 默认都是开启的
# 2.1 先看看有哪些分区 
df -h

df . # 该路径所属的文件系统（也就是分区）， 本命令就是家目录所在的分区
# Filesystem      1K-blocks    Used Available Use% Mounted on
# /dev/sdd       1055762868 3555600 998503796   1% /

stat .
stat -f .

# 2.2 查询文件系统的 ACL 支持选项
# dumpe2fs  -h /dev/sda1 ====================== <<<<<<<< 查询分区表的详细信息
sudo dumpe2fs  -h /dev/sdd 
# Default mount options:    user_xattr acl ===== <<<<
# user_xattr acl  支持

# 2.3 临时重新挂载并启用 ACL
# 重新挂载(remount)  根分区 (/) ， 并加入acl 权限
mount -o remount,acl /
# -o 选项，支持特殊挂载选项

# 挂载U盘，挂载光盘都是这个命令

# 2.4 配置自动挂载选项
# 系统的自动挂载配置文件
# /etc/fstab  
# 必须修改 /etc/fstab， 各项挂载及其选项才能永久生效, 
sudo vim  /etc/fstab

# 2.4.1
# 修改配置文件之后需要重启或者重新挂载
# 该文件极其重要！ 小心修改

# 2.4.2
# -a 表示按 /etc/fstab 挂载可自动挂载的条目；-o 用于传入挂载操作或挂载选项
sudo mount -a                                  # 读取 /etc/fstab 并挂载尚未挂载的条目
sudo mount -o remount /                        # 简单重新挂载根分区；此处没有额外指定 ro、noexec 等选项
sudo mount -o remount,noexec /home             # 重新挂载 /home，并启用 noexec 选项

# 修改 /etc/fstab 后先验证配置，再按文件中的配置挂载尚未挂载的文件系统
sudo findmnt --verify --verbose  # 检查 /etc/fstab 的配置
sudo mount -a                   # 读取 /etc/fstab 并挂载可自动挂载的条目
# 如果只想重新挂载根分区，使用 remount 加挂载点即可；命令本身不添加新的挂载选项
sudo mount -o remount /         # 对当前已挂载的根分区执行重新挂载

cd cd Code/Linux_and_Cluster_for_Omics/Linux_Code_LampBrother/Chapter8_special_permisson/
touch myfile.txt


# Section 8.1.2 =======================================================================

# 1. getfacl: Viewing ACLs
getfacl myfile.txt
# file: myfile.txt
# owner: alice
# group: developers
user::rw-
group::r--
other::r--


# 2. setfacl: set ACLs
# 2.1 Set a specific entry
setfacl -m g:marketing:r-x /projects/collaboration/

# 2.2 Remove a specific entry
setfacl -x u:bob /projects/collaboration/

setfacl -m u:zhen:r-x myfile.txt
#setfacl -m u:zhen:w-x myfile.txt

ll .
# -rw-r--r--  1 gao gao 1158 Nov 24 21:46 1_ACL.sh
# -rw-rwxr--+ 1 gao gao    0 Nov 24 21:21 myfile.txt

# 2.3 注意上一行的末尾 "+"     myfile.txt  + 表明除了常规权限之外，还有acl权限
getfacl  myfile.txt
# file: myfile.txt
# owner: gao
# group: gao

# user::rw-
# user:zhen:-wx
# group::r--
# mask::rwx
# other::r--

sudo groupadd group2

setfacl -m g:group2:r-x myfile.txt

ll
-rw-r--r--  1 gao gao 1534 Nov 24 21:51 1_ACL.sh
-rw-rwxr--+ 1 gao gao    0 Nov 24 21:21 myfile.txt

# sudo apt install acl
getfacl myfile.txt
# getfacl AGENTS.md

# file: myfile.txt
# owner: gao
# group: gao
user::rw-
user:zhen:-wx
group::r--
group:group2:r-x
mask::rwx 
other::r--

cd ~/Code/Linux_and_Cluster_for_Omics/Linux_Code_LampBrother/Chapter8_special_permisson
mkdir project

# 2.4 Set a user ACL entry
# -m 添加acl 权限
setfacl -m u:st:rx ./project/
# 对于 st 这个用户，赋予这个目录的读和执行(rw)的权限

# setfacl  ./project/

# file: project/
# owner: gao
# group: gao
user::rwx
group::r-x
mask::r-x
other::r-x

# 查看各文件是否存在acl 权限
gao@ DESKTOP-C8OKE65  21:18 $ ll
total 12
-rw-r--r--  1 gao gao 2709 Nov 25 22:04 1_ACL.sh
-rw-r--r--  1 gao gao  587 Nov 25 21:12 3_sudo.sh
-rw-rwxr--+ 1 gao gao    0 Nov 24 21:21 myfile.txt # ==== << 注意末尾的加号，说明除了普通权限之外，拥有了acl 权限
drwxr-xr-x+ 2 gao gao 4096 Nov 25 21:17 project    # ==== << 注意末尾的加号，说明除了普通权限之外，拥有了acl 权限
# + 存在ACL permission

# Section 8.1.3 =======================================================================

# 1 Mask 权限：限制 ACL 条目的最大有效权限
# 赋予用户的权限必须和mask 相与才是真正授予权限
# 通常mask 给予最大权限，比如上面是rwx

setfacl -m m:rx ./project 
# 后一个 m 是 mask
# 这一个mask 权限最高也不包含w，

# 故分区下授予用户w权限也无效，用户和组都无法写入
# 但所有者还是有w权限，这个mask 权限只是对非所有者的安全保护机制。而所有者不能写显然不合理

# 2 删除 ACL 权限
# 2.1 删除指定用户或组的 ACL 条目
#  -x
setfacl -x g:group2:rx ./project
setfacl -x u:gggg2/rwx ./project

# 2.2 删除文件或目录上的扩展 ACL 条目
# -b
setfacl -b file # del all permission of this file, 删除现有的给各组各用户的所有acl 权限
# 此时list -l 下显示的详细文件权限终'+'会消失

# 3 递归设置 ACL 权限
#给父目录设置ACL权限，则所有子文件和子目录自动用相同权限
# -R
setfacl -m g:group2:rwx -R ./project/
# -R must be this position， 只能在后面，这个命令是极少数选项位置必须固定的特例 === <<<
# 如果没有-R，则只对父目录有效，子目录和文件不受影响
# -R 只对已有的文件和文件夹有效， 对新产生的文件和文件夹无效 ===<<<

# 4 默认 ACL：为新建项目设置继承权限
# 所以设立默认ACL 权限，对一切新旧文件均有效
setfacl -m d:u:gggg33:rw  file

# d,  就是default , 可以于 -R 联合使用
# d 对新文件和新文件夹有效， 但对已有的文件和文件夹无效
# -R 对已有的文件和文件夹有效，但对新文件和新文件夹无效
# 联合使用 -R 和 d 就可以对所有文件和文件夹有效

# 注意 d:（default ACL）只能设置在目录上；-R 也必须设置在目录上，并会递归处理目录树中的文件和目录 

