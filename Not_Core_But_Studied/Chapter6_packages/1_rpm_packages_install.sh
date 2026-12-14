https://httpd.apache.org/download.cgi#apache24

Source: httpd-2.4.65.tar.bz2 
Source: httpd-2.4.65.tar.gz 

Apache 包名 (package name) 和包全名 (full package name)
包名 httpd
包全名 httpd-2.4.63-5.el10.x86_64.rpm

安装 (install) 和升级 (upgrade) 需要包全名， 并进入正确路径 (path)， 因为未安装，不知道安装位置， 也不知道全部文件名 ，所以需要包全名加路径， 让系统去指定地址去查找 /var/lib/rpm
卸载 (uninstall) 和查询 (query) 搜索使用包名 系统去指定地址去查找 /var/lib/rpm ， 因为已安装，所以包名即可，也不需要路径

#httpd-2.4.63-5.el10.x86_64.html	Apache HTTP Server	CentOS Stream 10 AppStream for x86_64	
# https://rpmfind.net/linux/rpm2html/search.php?query=httpd&submit=Search+...
# https://pkgs.org/

# 库依赖 (library dependency)
rpm -ivh mysql-connector-odbc-8.0.37-1.fc41.i686.rpm
wget https://rpmfind.net/linux/opensuse/ports/aarch64/tumbleweed/repo/oss/aarch64/libodbc2-2.3.14-1.2.aarch64.rpm
rpm -ivh libodbc2-2.3.14-1.2.aarch64.rpm

warning: libodbc2-2.3.14-1.2.aarch64.rpm: Header V3 RSA/SHA512 Signature, key ID 29b700a4: NOKEY
error: Failed dependencies:
        ld-linux-aarch64.so.1()(64bit) is needed by libodbc2-2.3.14-1.2.aarch64
        ld-linux-aarch64.so.1(GLIBC_2.17)(64bit) is needed by libodbc2-2.3.14-1.2.aarch64

库依赖，就是文件结尾 以 so so.1 so.2 这些结尾的文件， 这些文件是动态链接库 (shared library)， 这些文件是由其他软件包提供的， 
这些.so文件是动态链接库， 没有独立的安装位置， 
这些文件是由其他软件包提供的， 这些软件包必须先安装， 才能安装当前软件包
但是这些库文件究竟在什么包里，有专门的查询网站 
https://rpmfind.net/linux/rpm2html/search.php?query=libapr-1.so.0&submit=Search+...

另外有截图1A_rpmfind.png 


# 卸载 (uninstall)；-e = erase
rpm -e httpd 

# 查询 (query)
rpm -q httpd

# 查询 (query) 本机所有已安装的包 (all installed packages)
rpm -qa
rpm -qa | grep httpd 

# 查询包的基本信息，包括住建和在本机安装的信息
rpm -i httpd
rpm -i git-core-2.47.3-1.el9_6.x86_64

# 查询尚未安装的包文件 (package file, not yet installed) 的信息
rpm -pi httpd libodbc2-2.3.14-1.2.aarch64.rpm 

# 查询 (query) 已安装包的文件列表 (list)，即每个文件的安装位置 (install location)

# 这里的「查找」不是搜索 (search/find)：

# rpm 不扫描硬盘，只从 /var/lib/rpm 数据库 (database) 读出安装时记录的文件清单

rpm -ql git   # -q = query，-l = list：列出 git 包装到系统里的全部文件路径

# 查询系统文件属于哪个包 
rpm -qf /usr/share/git-core/contrib/diff-highlight

# 查询尚未安装的包文件的依赖性 (dependency)
rpm -qRp 

############################################################
# 为了解决依赖性问题， 发明了 yum 和 dnf 工具
# rpm 包的 yum 在线管理 (online management)
ifconfig 
sudo ping www.google.com
ls /etc/yum.repos.d/   # 软件仓库 (repository) 配置文件所在目录
# oracle-linux-ol9.repo  uek-ol9.repo  virt-ol9.repo

yum list # 查询所有可用软件包
yum search httpd # 查询Apache related 软件包

sudo dnf install gcc -y  # 1min
sudo dnf -y update   # update all System # Strongly NOT recommmeded
sudo dnf -y update httpd  # 1 min 
  
yum grouplist # 查询所有可用软件组 (group)
yum groupinstall # install group




