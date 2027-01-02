# Section 8.2  危险的 sUID

# 只有可以执行的二进制程序才能设立 SUID 权限
# 非可执行文件设立 SUID 权限没有任何意义
# 执行者要有执行权限 权限位必须显示x， 比如passwd 命令，普通用户在其他人的权限位下必须有x 权限。

# SetGID 权限只有在执行过程中有效， 获得该程序文件属主的身份
# 一旦程序执行完毕，执行者的身份就恢复为原来的身份

# SetGID 最常见的就是passwd 命令

# 1.1 先查看在哪里
whereis passwd
# passwd: /usr/bin/passwd /etc/passwd /usr/share/man/man5/passwd.5.gz /usr/share/man/man1/passwd.1ssl.gz /usr/share/man/man1/passwd.1.gz
# 1.2 再查可执行程序passwd 的权限
ll /usr/bin/passwd

-rwsr-xr-x 1 root root 32648 Jan  9  2022 /usr/bin/passwd
#这里的 user x位置改成 's' ，就是sUID ======== <<<<<<<<<<<<<<<<<<<<<
#如果在group x位置改成 's'  就是sGID ======== <<<<<<<<<<<<<<<<<<<<<
#如果在others x位置改成 's'  就是sbit ======== <<<<<<<<<<<<<<<<<<<<<

-rwSr--r-- 1 root root 32648 Jan  9  2022 /usr/bin/passwd
# 如果是Upper Case S，表示错误，因为普通用户没有执行权限x，sUID 没有意义


# 1.3 passwd 命令的作用就是修改密码，修改密码的结果必须写入 /etc/shadow 文件
# 普通用户修改自己密码也必须把结果写入shadow

ll /etc/shadow
---------- 1 root root 10890 Nov 24 00:54 /etc/shadow

# 这个文件的权限是000，普通用户别说写，能看都不能看。
# 最终普通用户能修改直接的密码，一定是写入了这个文件
# 000 的限制对超级用户没有限制，超级用户可以随便写入这个文件

# cat 命令没有 sUID 权限，普通用户不能读写 /etc/shadow 文件
# 但是 passwd 命令有 sUID 权限，普通用户可以通过 passwd 

# 1.4 通过 passwd 命令修改密码的过程
# 普通用户通过sUID权限，获得了 passwd 命令属主的身份 root
# passwd 命令执行完毕，普通用户的身份恢复为原来的身份

passwd 用户自己
# u: sUID   
# g: sGID  
# o: sBIT  

# 1.4 设定SetUID 权限的方式
# 添加 
# 4 代表sUID  
# 2 代表sGID  
# 1 代表sitck BIT  
# 7 代表 all   
chmod  4755 cmd # 这个最前面的4就是sUID
chmod  2755 cmd
chmod  1755 cmd
chmod  7755 cmd

chmod  u+s cmd
chmod  g+s cmd
chmod  o+s cmd
chmod  a+s cmd

# 1.5 取消 sUID
# 1.5.1 直接写3位数权限，则直接即可删除sUID 权限
chmod  755 cmd # 
chmod  u-s cmd # user 去除sUID 权限
chmod  g-s cmd # group 去除sGID 权限
chmod  o-s cmd # others 去除sBIT 权限
chmod  a-s cmd # all 去除 UID gid sBIT 权限

# 1.6 危险的 sUID 权限
chmod 4755 /usr/bin/vim #!!! extremely dangerous
# 此例的权限串中 s 表示 setuid；文件属主是 root，执行时进程可能获得 root 的有效 UID
# Vim 这类可读写文件若以 root 身份运行会带来提权风险；不要随意设置 setuid root

# 前一个文件中也说明了，acl 权限如果给工具类 例如 vim 也非常危险

-rwsr-xr-x 1 root root 32648 Jan  9  2022 /usr/bin/vim
# 红底通常是配色规则设置的警示效果；
# 具体类别由 ls 的 LS_COLORS/dircolors 配置决定

# 1. 错误文件，例如配色规则标红的悬空符号链接
# 2. 带特殊权限位，权限过宽等严重权限问题的文件
# 3. 其他高风险文件


chmod: changing permissions of '/usr/bin/vim': Operation not permitted


chmod u+s myfile.txt
-rwSrwxr--+ 1 gao gao    0 Nov 24 21:21 myfile.txt
# Upcase S, it's ERROR 
# user don't have x, such S means error

# 一般情况下，sUID应该严格控制

# 1.7 有sUID的cmd 应该定期扫描，防止病毒和入侵和错误

# ======================================
# sGID也比较危险
# 可以执行的二进制程序和目录可设立 SGID 权限
# 执行者要有执行权限
# SetGID 权限只有在执行过程中有效，获得文件属组的身份
# SetGID

# cmd 主要就是一个
locate

sudo ls -l /usr/bin/locate
-rwx--s--x 1 root slocate 41032 Jan  9  2022 /usr/bin/locate
# s in group

sudo ls -l /var/lib/mlocate/mlocate.db
-rw-r----- 1 root slocate 685291 Nov 17 16:04 /var/lib/mlocate/mlocate.db
# 普通用户理论上无权限，但升级为slocate组

# sGID 对目录不危险
# 对目录， 普通用户必须有r x 才能进入和查看 cd and ls
mkdir test
chmod 2755 test 
chmod g+s test 

ld test
gao@ DESKTOP-C8OKE65  01:18 $ ld test
drwxr-xr-x+ 2 gao gao 4096 Nov 25 21:17 project/
drwxr-sr-x  2 gao gao 4096 Nov 26 01:18 test
drwxr-sr-x  2 gao gao 4096 Nov 26 01:18 test/

# note the s

#  作用于目录意义不打
#　普通用户在此目录中新建的文件的有效组变为此目录的属主
-rw--rw-r--. 1 sc root  test/

# ======================================
# 前面两个sUID sGID 是扩权，粘着位是限权

# Sticky BIT 对目录
# sBIT 对目录， 
# 一般情况下普通用户必须有w x 才能创建删除和查看 cd and ls
# 如果没有黏着位，一个用户可能删除其他用户在这个目录的文件
# 设置了黏着位之后，只能删除自己的文件

ll -d /tmp
gao@ DESKTOP-C8OKE65  01:19 $ ll -d /tmp
drwxrwxrwt 8 root root 4096 Nov 25 22:18 /tmp

# note the t

# add sBIT
chmod 1755 dir 
chmod o+t dir 

# remove sBIT
chmod 0755 dir 
chmod o-t dir 

# 几乎不可能 7755， 理论上可以设立，但一定有某些功能没效果

