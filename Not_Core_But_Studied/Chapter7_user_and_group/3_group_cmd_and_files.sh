# 添加组
groupadd new_group

# 修改组名
groupmod  -n new_group lamp

# del a group
groupdel  lamp

# 只能删除附加组，初始组不能删除，除非删除初始用户
# cannot remove the primary group of user "lamp"


useradd -G  group_name user # 添加新用户时候，把该用户加入某附加组

gpasswd  [-a gao] group_name
# -a user_name 把现有用户加入附加组
# -d user_name 把用户从该组删除

sudo gpasswd -a user group_name   # 注意和useradd -G 的 用户和组的顺序正好相反
sudo gpasswd -a zhen root

# 直接修改gpassword 文件, 在某组中加用户
head /etc/group 
# root:x:0:gao    # 也就是gao 是 root 组的附加用户，其实这种方法更简单, 也更推荐