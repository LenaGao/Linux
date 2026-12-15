# 源码包 (source package) 和 rpm 包 (RPM package) 
在安装之前的区别，# 主要是概念上的区别
源码包是开源的
安装源码包需要编译 (compile) 和安装 (install)，各种安装配置更加自由，因为可以直接修改代码
安装更慢，更容易报错
运行效率更高

rpm 包是经过编译的，不能再看到源代码，报错容易解决，主要只有依赖性的区别

# 源码包 (source package) 和 rpm 包 (RPM package) 
在安装之后的区别，# 最大的一代就是安装位置 (install location)
源码包安装在人为手工指定的位置

# 真实服务器上，任意软件只可能安装rpm包或者源码包，不可能都安装

#源码包一般在
/usr/local/软件名 # ========== <<<<<<<<<<<<<<<

# 因为安装位置不同，带来服务管理 (service management) 不同
/etc/rc.d/init.d/http start
service httpd start 

# 一切可执行文件，归根到底是安照绝对路径 (absolute path) 加名称启动

# service 会去默认位置去查找，能找到就能启动

# 源码包安装的服务不能被服务管理命令管理，因为没有安装到系统默认位置，源码包安装的服务只能用绝对路径管理
# 源码包安装的包不能用 service 管理     ============== <<<<
/usr/local/apacha2/bin/apachectl start 

# 源码包只能用绝对路径管理

# 安装准备
# 安装 gcc # 已经安装

# 下载Apache源码包
# https://httpd.apache.org/docs/2.4/install.html

# Installing from source
# Download	Download the latest release from http://httpd.apache.org/download.cgi
# Extract	$ gzip -d httpd-NN.tar.gz
# $ tar xvf httpd-NN.tar
# $ cd httpd-NN
# Configure	$ ./configure --prefix=PREFIX
# Compile	$ make
# Install	$ make install
# Customize	$ vi PREFIX/conf/httpd.conf
# Test	$ PREFIX/bin/apachectl -k start

# 手动安装是的约定俗成 (convention) 的位置
# 源代码 (source code) 保存位置
/usr/local/src

# 软件安装位置
/usr/local

如何确认安装报错“
安装过程停止
并 出现error no waning 的提升，单独出现不一定是报错

# 源码包的安装过程 =====
# ZG install process 

# Step 1 下载                  <<<<<<<<<<<<<<<<<  ============
cd ~/Download
wget https://dlcdn.apache.org/httpd/httpd-2.4.65.tar.gz

# Step 2  解压                 <<<<<<<<<<<<<<<<<  ============
tar -zxvf  httpd-2.4.65.tar.gz 
du -sh httpd-2.4.65  # 看目录有多大
#49M     httpd-2.4.65

# Step 3  进入解压目录                 <<<<<<<<<<<<<<<<<  ============
cd httpd-2.4.65
# ls
# focus 2 Important files (注意看这两个文件，都是大写): 
# INSTALL 和 README, 一个是安装说明，一个是使用说明  <<<<<<<<<<<<<<<<<  ============

#  cat INSTALL 
#   APACHE INSTALLATION OVERVIEW

#   Quick Start - Unix
#   ------------------

#   For complete installation documentation, see [ht]docs/manual/install.html or
#   http://httpd.apache.org/docs/2.4/install.html

#      $ ./configure --prefix=PREFIX
#      $ make
#      $ make install
#      $ PREFIX/bin/apachectl start

# ~/Download/httpd-2.4.65 :  
# gao@ DESKTOP-C8OKE65  00:40 $ ./configure --help
# 定义和自选功能选项 (feature options)
# 检测系统环境 (system environment) 是否符合安装要求
# 把定义好的功能选项和检测系统环境的信息都写入Makefile, 用于后续的编译 (compile)

# Step 4  软件配置，检查，和安装选项                 <<<<<<<<<<<<<<<<<  ============

# 1 定义需要的功能选项和安装位置
# 2 检查系统环境是否符合安装要求
# 3 把定义好的功能选项和检测系统环境的信息都写入Makefile 文件, 用于后续的编译 (compile)
# 后续的 make 和make install 都是根据 Makefile 文件来执行的

# 不真正执行，查看一下
./configure --help      # 查看支持的编译功能和安装位置选项， 这个不是真正执行

# 真正执行
./configure --prefix=/usr/local/apache2  # 安装位置一定要指定，否则默认安装到 /usr/local 目录下，和源码包安装的其他软件混在一起，容易检查

# 这一步执行成功的话，就会生成 Makefile 文件，
# 后续的 make 和make install 都是根据 Makefile 文件来执行的

# 执行中的部分输出：
# checking host system type... x86_64-pc-linux-gnu
# checking target system type... x86_64-pc-linux-gnu
# configure: 
# configure: Configuring Apache Portable Runtime library...
# configure: 
# checking for APR... no
# configure: error: APR not found.  Please read the documentation. ============ 

# Step 5  编译                 <<<<<<<<<<<<<<<<<  ============
make 

# 如果到这一步报错，说明系统环境不符合安装要求，需要安装依赖包 (dependency packages)
# 但一直到这一步，还没有写入任何文件，make 只是编译 (compile) ，没有安装 (install)
# 只需要 make clean 就可以清除临时文件 (temporary files)，
# 重新安装 (install) 之前，先安装依赖包 (dependency packages)


# Step 6  编译安装                  <<<<<<<<<<<<<<<<<  ============ 到这一步装完了
make intall 


启动方法 and 测试 (test) 
# 启动命令在 INSTALL 文件中有说明，直接执行即可

prefix/bin/apachectl start

Here (prefix=/usr/local/apache2)

/usr/local/apache2/bin/apachectl start


如果启动失败且显示80端口被占用，那就是rpm安装的apache2占用了80端口，

# 先停止rpm安装的apache2，
serverice httpd stop # 停止rpm 安装的apache2
# 再启动源码包安装的apache2
/usr/local/apache2/bin/apachectl start # 启动源码包安装的apache2

在生产服务器上只可能安装一个，不可能安装两个 Apache
建议
如果对外提高服务，源码包安装的apache2经过编译，效率更高，建议卸载rpm安装的apache2
如果不对外提供服务，自己用，用rpm 包安装更加简单



# 卸载 ========================================
# 直接删除源码包安装的apache2目录即可，没有任何残留文件 (leftover files) ======

rm -rf /usr/local/apache2/ 



# 附录， rpm 的替代者 dnf 安装依赖包 (dependency packages)
sudo dnf install apr-devel apr-util-devel

# checking for chosen layout... Apache
# checking for working mkdir -p... yes
# checking for grep that handles long lines and -e... /usr/bin/grep
# checking for egrep... /usr/bin/grep -E
# checking build system type... x86_64-pc-linux-gnu
# checking host system type... x86_64-pc-linux-gnu
# checking target system type... x86_64-pc-linux-gnu
# configure: 
# configure: Configuring Apache Portable Runtime library...
# configure: 
# checking for APR... yes
#   setting CC to "gcc"
#   setting CPP to "gcc -E"
#   setting CFLAGS to " "
#   setting CPPFLAGS to " -DLINUX -D_REENTRANT -D_GNU_SOURCE"
#   setting LDFLAGS to " "
# configure: 
# configure: Configuring Apache Portable Runtime Utility library...
# configure: 
# checking for APR-util... yes
# checking for gcc... gcc
# checking whether the C compiler works... yes
# checking for C compiler default output file name... a.out
# checking for suffix of executables... 
# checking whether we are cross compiling... no
# checking for suffix of object files... o
# checking whether the compiler supports GNU C... yes
# checking whether gcc accepts -g... yes
# checking for gcc option to enable C11 features... none needed
# checking how to run the C preprocessor... gcc -E
# checking for -pcre2-config... no
# checking for -pcre-config... no
# checking for pcre2-config... no
# checking for pcre-config... no
# configure: error: pcre(2)-config for libpcre not found. PCRE is required and available from http://pcre.org/


sudo dnf install pcre-devel

# 建议一次性安装所有常见的编译依赖 (build dependencies)，以避免反复配置失败：
# Red Hat/CentOS/Rocky/AlmaLinux:
# code
# Bash
# sudo dnf install apr-devel apr-util-devel pcre-devel openssl-devel zlib-devel make gcc

# Debian/Ubuntu:
# code
# Bash
# sudo apt install libapr1-dev libaprutil1-dev libpcre3-dev libssl-dev zlib1g-dev build-essential

./configure --prefix=/usr/local/apache2

# config.status: creating build/pkg/pkginfo
# config.status: creating build/config_vars.sh
# config.status: creating include/ap_config_auto.h
# config.status: executing default commands
# configure: summary of build options:

#     Server Version: 2.4.65
#     Install prefix: /usr/local/apache2
#     C compiler:     gcc
#     CFLAGS:            
#     CPPFLAGS:        -DLINUX -D_REENTRANT -D_GNU_SOURCE  
#     LDFLAGS:           
#     LIBS:             
#     C preprocessor: gcc -E

make # 调用 gcc 编译 (compile)
# gcc: fatal error: cannot read spec file '/usr/lib/rpm/redhat/redhat-hardened-ld': No such file or directory
#compilation terminated.

# sudo dnf install redhat-rpm-config
# make clean  截至 make 这一步， 并无写入文件， 这一句可以彻底清除临时文件 (temporary files)
sudo make install 

sudo /usr/local/apache2/bin/apachectl start

# service httpd stop # 停止rpm 安装的apache2

ifconfig 

# find the IP address 172.21.22.209
input the IP address in any webbrowser
The figure shows "It works!" （如截屏）

# 卸载 (uninstall)
rm -rf /usr/local/apache2/ # 没有任何残留文件 (leftover files)

# 不需要卸载 (uninstall) 命令
# 对外服务的高频软件建议源码安装，其他低频使用的，包括gcc yum 即可