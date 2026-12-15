############################################################
# RPM 包管理 (RPM package management)
############################################################

# 下载地址
# https://httpd.apache.org/download.cgi#apache24        # Apache 官网只发布源码包 (source package)
#   Source: httpd-2.4.65.tar.bz2
#   Source: httpd-2.4.65.tar.gz
# https://rpmfind.net/linux/rpm2html/search.php?query=httpd&submit=Search+...   # 按名称搜索 RPM 包
# https://pkgs.org/                                                             # 同类网站，覆盖多个发行版
#   示例结果：httpd-2.4.63-5.el10.x86_64   Apache HTTP Server   CentOS Stream 10 AppStream for x86_64


############################################################
# 0. 包名 (package name) 与包全名 (full package name)
############################################################
# 包名     httpd
# 包全名   httpd-2.4.63-5.el10.x86_64.rpm
#          包名 - 版本 (version) - 发布号 (release).发行版 (el10) . 架构 (architecture) . rpm
#
# 用包全名：安装 (install)、升级 (upgrade)、查询尚未安装的包文件 (-p)
#   操作对象是磁盘上的 .rpm 文件，所以要写完整文件名，并在包文件所在目录 (如光盘的 Packages 目录) 执行，或写出完整路径 (path)
# 用包名：卸载 (uninstall)、查询 (query) 已安装的包
#   操作对象是已安装的软件，rpm 从 /var/lib/rpm 数据库 (database) 里按包名查找记录，在任何目录执行都可以，不需要路径


############################################################
# 1. 安装 (install) 与升级 (upgrade)：用包全名
############################################################
rpm -ivh httpd-2.4.63-5.el10.x86_64.rpm      # -i install 安装，-v verbose 显示详细信息，-h hash 显示进度条
rpm -Uvh httpd-2.4.63-5.el10.x86_64.rpm      # -U upgrade 升级；未安装时等同于安装


############################################################
# 2. 依赖性 (dependency)
############################################################
# 安装一个包前，它依赖的其他包必须已经安装，否则 rpm 只报错、不处理
rpm -ivh mysql-connector-odbc-8.0.37-1.fc41.i686.rpm                     # 第一次尝试：缺少库文件 libodbc2
wget https://rpmfind.net/linux/opensuse/ports/aarch64/tumbleweed/repo/oss/aarch64/libodbc2-2.3.14-1.2.aarch64.rpm   # 下载提供该库的包
rpm -ivh libodbc2-2.3.14-1.2.aarch64.rpm                                  # 再装这个库包，仍然报错：

# warning: libodbc2-2.3.14-1.2.aarch64.rpm: Header V3 RSA/SHA512 Signature, key ID 29b700a4: NOKEY
# error: Failed dependencies:
#         ld-linux-aarch64.so.1()(64bit) is needed by libodbc2-2.3.14-1.2.aarch64
#         ld-linux-aarch64.so.1(GLIBC_2.17)(64bit) is needed by libodbc2-2.3.14-1.2.aarch64
#
# 报错原因：下载的是 aarch64 (ARM) 架构的包，本机是 x86_64，ARM 版的系统库 ld-linux-aarch64.so.1 当然不存在
#   另外 mysql-connector-odbc 是 i686 (32 位)、fc41 (Fedora 41) 的包，也与本机不匹配
#   → 下载包时，架构 (x86_64 / aarch64 / i686) 和发行版 (el10 / fc41) 都要与本机一致
#   查看本机架构和发行版的命令见 1B_check_local_machine.sh
#
# 库依赖 (library dependency)：
#   以 .so、.so.1、.so.2 结尾的文件是动态链接库 (shared library)
#   它们不是单独安装的，而是由其他软件包附带提供；必须先装好提供它的包，才能安装当前包
#   某个库文件在哪个包里，可以到 rpmfind 按库文件名搜索：
#   https://rpmfind.net/linux/rpm2html/search.php?query=libapr-1.so.0&submit=Search+...
#   截图见 1A_rpmfind.png


############################################################
# 3. 卸载 (uninstall)：用包名
############################################################
rpm -e httpd                                 # -e erase 卸载；若有其他包依赖 httpd，会报错并拒绝卸载


############################################################
# 4. 查询 (query)：已安装的包用包名，未安装的包文件加 -p 并用包全名
############################################################
# 这里的「查询 / 查找」不是搜索 (search/find)：
#   rpm 不扫描硬盘，只从 /var/lib/rpm 数据库读出安装时记录的信息

# 4.1 查询是否安装
rpm -q httpd                                 # -q query：只显示包名和版本，未安装则提示 not installed
# httpd-2.4.63-5.el10.x86_64

rpm -qa                                      # -a all：列出本机所有已安装的包 (all installed packages)
rpm -qa | grep httpd                         # 筛选包名中含 httpd 的包
# httpd-2.4.63-5.el10.x86_64
# httpd-tools-2.4.63-5.el10.x86_64
#   注意：grep 只按包名里的文字匹配，不会列出包名里没有 httpd 的依赖包 (如 apr)

# 4.2 查询软件包详细信息 (information)
rpm -qi httpd                                # -i information：显示多行详细信息 ====<<<<
# 多行信息示例 (字段固定；带 <> 的值以本机实际输出为准)：
# Name        : httpd                                   # 包名
# Version     : 2.4.63                                  # 版本 (version)
# Release     : 5.el10                                  # 发布号 (release)
# Architecture: x86_64                                  # 架构 (architecture)
# Install Date: <安装时间>                               # 本机安装时间，只有已安装的包才有
# Group       : Unspecified                             # 软件分组 (group)
# Size        : <安装后占用的字节数>                       # 安装大小 (size)
# License     : Apache-2.0                              # 许可证 (license)
# Signature   : RSA/SHA256, <签名时间>, Key ID <密钥号>    # 签名 (signature)，用于校验包来源
# Source RPM  : httpd-2.4.63-5.el10.src.rpm             # 对应的源码 RPM (source RPM)
# Build Date  : <编译时间>                               # 编译时间 (build date)
# Build Host  : <编译主机>                               # 编译主机 (build host)
# Packager    : CentOS Buildsys <bugs@centos.org>       # 打包者 (packager)
# Vendor      : CentOS                                  # 厂商 (vendor)
# URL         : https://httpd.apache.org/               # 软件主页
# Summary     : Apache HTTP Server                      # 一句话简介 (summary)
# Description :                                         # 详细描述 (description)
# The Apache HTTP Server is a powerful, efficient, and extensible
# web server.

rpm -qi git-core                             # 已安装的包，用包名即可

# -p package file：查询尚未安装的包文件 (package file, not yet installed)，
rpm -qip httpd-2.4.63-5.el10.x86_64.rpm       

# 这里操作的是未安装的包文件，所以一定要加包全名 ============ <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
#且必须在包文件所在目录执行，或写出完整路径 (path)

# 大多数信息起色在组建这个包的时候已经写入了，所以即使未安装，仍然可以查询到大部分信息
# 只有直接依赖本机和安装时间等信息是无法查询的，
# 因为这些信息只有在安装后才会记录在 /var/lib/rpm 数据库里


# 4.3 查询 (query) 文件的安装位置 (install location) 
# 已安装包的文件路径列表 (list)，
rpm -ql git                                  # -l list：列出 git 包装到系统里的全部文件路径
# 未安装包文件的文件路径列表 (list)，
rpm -qlp httpd-2.4.63-5.el10.x86_64.rpm      # 查询包文件「计划」安装到哪些位置


# 4.4 反过来查询系统文件属于哪个包
# 这个文件必须是包自己生成的，不能是用户自己创建的，否则 rpm 会提示「file /path/to/file is not owned by any package」
rpm -qf /usr/share/git-core/contrib/diff-highlight   # -f file：反查该文件由哪个包安装
# git-2.47.3-1.el9_6.x86_64                          # 结果是包全名（不含 .rpm）；该文件属于 git 包，不属于 git-core
rpm -qf /etc/yum.conf                 # -f file：反查该文件由哪个包安装
# yum-4.14.0-<发布号>.el9.noarch       # 属于 yum 包；noarch = 不分架构 (no architecture)，因为 yum 是 Python 脚本和配置文件，不含机器码
#                                     # EL8 起 /etc/yum.conf 是指向 dnf/dnf.conf 的符号链接 (symbolic link)，rpm 查的是这个链接本身，所以结果是 yum 而不是 dnf




# 4.5 查询依赖性 (dependency)  # -R = --requires（upcase R）：
rpm -qR httpd                                    # 已安装的包：用包名，从 /var/lib/rpm 数据库读出
# 输出示例（节选）：
# /bin/sh                                        # 需要 shell，由 bash 包提供
# httpd-core = 2.4.63-5.el10                     # 需要 httpd-core 包，且版本必须完全一致
# libc.so.6()(64bit)                             # 需要 C 标准库，由 glibc 包提供
# 大致数量：约 20–30 行需求项 (capability)；同一个包常对应好几行（如 glibc 提供多个 libc.so.6(...) 行）
#   归并后，httpd 直接依赖的包大约十来个，主程序和大部分库依赖在 httpd-core 里，它再依赖 apr、pcre2、openssl 等
#   rpm 不自动下载这些依赖，所以单用 rpm 安装 httpd 要一个个补齐，这正是 yum / dnf 要解决的问题（见第 5 节）
rpm -qR httpd | wc -l                            # 统计需求项行数（不等于包数）
dnf repoquery --requires --resolve httpd         # 把需求项换算成实际的包名，统计包数用这条


rpm -qRp httpd-2.4.63-5.el10.x86_64.rpm          # 尚未安装的包文件：加 -p，用包全名；安装前先看缺什么 ====<<<<
rpm -q --whatprovides 'libapr-1.so.0()(64bit)'   # 反查某个库文件需求项由本机哪个已安装的包提供



############################################################
# 5. yum / dnf 在线管理 (online management)
############################################################
# 为了解决依赖性问题，出现了 yum 和 dnf：从网络上的软件仓库 (repository) 自动下载并安装依赖
# CentOS 8 / RHEL 8 起 dnf 取代 yum，yum 命令实际指向 dnf (见 dnf_over_yum.txt)

# yum = Yellowdog Updater, Modified（改良版 Yellowdog 更新器）  ==============================   <<<<<<<<<<<<<<<
#   来源：Yellow Dog Linux（运行在 PowerPC 苹果电脑上的发行版）的更新工具 YUP (Yellowdog UPdater)，
#   杜克大学 (Duke University) 改写后称 yum，后来成为 Red Hat 系的标准工具

# dnf = Dandified YUM（「讲究版」yum；dandified 意为打扮讲究的） ==============================   <<<<<<<<<<<<<<<<
#   来源：yum 的重写版，Fedora 22 起取代 yum，RHEL 8 起成为默认；现在的 yum 命令实际指向 dnf



# 5.1 准备：确认网络和仓库
ifconfig                                     # 查看本机 IP，确认网卡已连通；属于旧的 net-tools 包，新系统可能没装
ip addr                                      # 新写法：同样查看 IP，RHEL 7 起默认自带

# 配置网卡 (network interface)：课程里 CentOS 6 用的 setup 工具，RHEL 7 起已不再提供
#   现在由 NetworkManager 统一管理网络，用下面两个命令配置：
nmtui                                        # 文本菜单界面 (text UI)，用法最接近当年的 setup ====<<<<
nmcli connection show                        # 命令行 (CLI) 方式：列出所有网络连接 (connection)
#   RHEL 9 起网卡配置文件不再是 /etc/sysconfig/network-scripts/ifcfg-*，而是 /etc/NetworkManager/system-connections/
#   WSL 的网络由 Windows 提供，不用在 Linux 里配置网卡

ping -c 4 www.google.com                     # 测试能否访问外网；-c 4 发 4 个包后停止
ls /etc/yum.repos.d/                         # 软件仓库 (repository) 配置文件所在目录
# oracle-linux-ol9.repo  uek-ol9.repo  virt-ol9.repo
#   一个 .repo 文件里可以定义多个源，所以文件数 ≠ 源 (repository) 数

# 列出当前 yum 源
yum repolist                                 # 只列已启用 (enabled) 的源：源 ID (repo id) 和名称 ====<<<<
yum repolist all                             # 列出全部源，最后一列显示 enabled / disabled
yum repolist -v                              # 详细信息：每个源的网址 (baseurl)、包数量、对应的 .repo 文件
cat /etc/yum.repos.d/oracle-linux-ol9.repo   # 查看源的原始配置：[源ID]、baseurl、enabled=1 表示启用


# 默认 yum 源：能联网 vs 不能联网
#   课程 (CentOS 6)：
#     能联网   → CentOS-Base.repo，默认启用 base / updates / extras 三个网络源
#     不能联网 → CentOS-Media.repo，光盘源 (local media repository)，默认 enabled=0； ( =0 就是不生效)
#                挂载光盘、改成 enabled=1，并把 CentOS-Base.repo 改名为 .bak 停用网络源
#   .repo 文件里不写 enabled 这一行时，默认 enabled=1，即该源生效 (yum 和 dnf 都如此) === 本视频中旧没有这个词
#   选项名是 enabled（带 d），写成 enable 不会被识别，相当于没写，源仍然生效

#   现在 (RHEL 8/9、Oracle Linux 9)：
#     能联网   → 系统源拆成两个：BaseOS (系统核心包) + AppStream (应用和多版本软件)
#                Oracle Linux 9 对应 ol9_baseos_latest、ol9_appstream，外加 ol9_UEKR7 (Oracle 自己的内核 UEK)
#                RHEL 需要注册订阅 (subscription) 才能用官方源；Oracle Linux、Rocky、AlmaLinux 免费直接用
#     不能联网 → 不再自带 Media.repo，要自己写一个光盘源文件，同样分 BaseOS 和 AppStream 两段 ====<<<<

#   CentOS 的接班人 (successor)：
#     CentOS 8 原定支持到 2029 年，Red Hat 2020 年宣布提前到 2021-12-31 停止维护 (EOL, end of life)
#     CentOS 7 也已于 2024-06-30 停止维护

#     之后 CentOS 只剩 CentOS Stream：它是 RHEL 的上游 (upstream) 测试版，更新快，一般不用于1生产环境 (production)
#     生产环境里接替 CentOS 的，主要是以下免费的 RHEL 兼容发行版 (RHEL-compatible distribution)：

#       Rocky Linux   CentOS 创始人 Gregory Kurtzer 发起，目标与 RHEL 完全一致，目前用得最多之一 ====<<<<
#       AlmaLinux     CloudLinux 公司发起，社区基金会管理，与 Rocky 并列最常用 ====<<<<
#       Oracle Linux  Oracle 维护，免费，可选 RHEL 原版内核或 Oracle 自己的 UEK 内核（本课程用的就是它）
#       RHEL 本身     付费订阅；个人开发者订阅 (Developer Subscription) 免费，最多 16 台
#     国内另有国产替代 (信创) 路线：openEuler (华为)、Anolis OS 龙蜥 (阿里)、OpenCloudOS (腾讯)、银河麒麟
#     这些都用 RPM 包和 dnf，本章的 rpm / yum / dnf 命令全部通用

#   光盘 yum 源的完整配置步骤见 5.5

# 5.2 查询
yum list                                     # 列出仓库中所有可用 (available) 和已安装的包
yum search httpd                             # 按关键词搜索 (search) 与 Apache 相关的包

# rpm 管理的包明确区分包名和包全名，安装时必须用包全名；
# yum / dnf 则不区分，安装时只要用包名即可 =================================== <<<<<<<<<<<<<
# yum 很智能，直接会到网络yum源 下载和查询



# 5.3 安装、升级、卸载：用包名，依赖自动处理
sudo dnf install gcc -y                      # 安装 gcc 及其依赖，-y 自动确认；约 1 分钟
sudo dnf -y update httpd                     # 只升级 httpd；约 1 分钟
sudo dnf -y update       # XXXXXX !!!        # 升级整个系统 (all packages)；服务器上强烈不建议，可能影响正在运行的服务
sudo dnf remove httpd                        # 卸载 (uninstall)；会连同依赖 httpd 的包一起卸载，执行前先看清列表

# 服务器建议
1）最小化安装
2）只安装必要的软件包
3）只升级必要的软件包，不全局升级
4）减少卸载，尤其避免yum 卸载

# 5.4 软件组 (group)， 比单独安装一个一个软件方便的多
yum grouplist                                # 列出所有可用软件组
sudo yum groupinstall "Development Tools"    # 按组名一次安装一组软件，组名含空格要加  “引号”
sudo yum groupremove "Development Tools"     # 按组名一次卸载一组软件，组名含空格要加  “引号”




# 5.5 光盘 yum 源配置 (local media repository)：服务器不能联网时，用安装光盘 (ISO) 作为 yum 源
#   原理：安装光盘里本身就有全部 RPM 包和仓库索引 (repodata)，挂载后把 baseurl 指向挂载目录即可
#   课程 (CentOS 6) 与现在 (RHEL 9 / Oracle Linux 9) 的区别：
#     CentOS 6   系统自带 CentOS-Media.repo，只需改 baseurl 和 enabled=1；光盘根目录就是一个源
#     EL 8/9     没有自带的光盘源文件，要自己写；光盘里分 BaseOS 和 AppStream 两个源，两段都要写 ====<<<<


# 第 1 步：挂载光盘 (mount)

#   虚拟机：先在虚拟机设置里把光驱 (CD/DVD) 连接到安装 ISO，并勾选「已连接」
lsblk                                        # 确认光驱设备存在，一般名为 sr0，类型 (TYPE) 为 rom
sudo mkdir -p /mnt/cdrom                     # 新建挂载点 (mount point)  ==== 空目录才可以作为挂载点
sudo mount /dev/cdrom /mnt/cdrom             # /dev/cdrom 是指向 /dev/sr0 的链接；提示 read-only 属正常，光盘只读
# sudo mount -o loop /path/to/OracleLinux-R9-U6-x86_64-dvd.iso /mnt/cdrom   # 没有光驱 (如 WSL) 时，直接挂载 ISO 文件


ls /mnt/cdrom                                # 应看到 BaseOS、AppStream 两个目录 ====<<<<
ls /mnt/cdrom/BaseOS                         # 每个目录下有 Packages (RPM 包) 和 repodata (仓库索引)


# 第 2 步：停用网络源 (disable network repositories)，避免 yum 联网失败后报错、拖慢速度

#   方法 A（课程做法）：把网络源的 .repo 文件改名；yum 只读取以 .repo 结尾的文件，改名后即失效
cd /etc/yum.repos.d/                         # 进入源配置目录
sudo mv oracle-linux-ol9.repo oracle-linux-ol9.repo.bak   # 改名停用；其他网络源文件同理
#   方法 B（现在推荐）：不改文件名，用 dnf 命令把指定的源设为 enabled=0
sudo dnf config-manager --set-disabled ol9_baseos_latest ol9_appstream ol9_UEKR7   # 源 ID 用 yum repolist all 查；该命令来自 dnf-plugins-core 包
#   方法 C（最省事）：什么都不改，只在安装时临时指定源，见第 5 步

# 第 3 步：编写光盘源配置文件

#   [源ID]     方括号里是源 ID，自己起名，不能与已有源重复
#   name       源的说明文字
#   baseurl    源的地址；本地目录用 file:// 开头，再接绝对路径，所以是三个斜杠
#   enabled    1 = 启用，0 = 停用；不写时默认为 1
#   gpgcheck   1 = 安装前校验包的签名 (signature)，确认包来自官方、未被篡改
#   gpgkey     校验签名用的公钥 (public key)，系统已自带在 /etc/pki/rpm-gpg/
sudo tee /etc/yum.repos.d/local-media.repo <<'EOF'   # tee 以 root 权限写文件；EOF 之间的内容作为文件内容保存
[local-baseos]
name=Local DVD - BaseOS
baseurl=file:///mnt/cdrom/BaseOS                            # ============ <<<< 真实路径 file  第三个/ 才是 root  “file://” 表明来自文件
enabled=1                                                   # 必须 = 1 ，表示打开，才能生效
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-oracle

[local-appstream]
name=Local DVD - AppStream
baseurl=file:///mnt/cdrom/AppStream
enabled=1
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-oracle
EOF
ls /etc/pki/rpm-gpg/                         # 确认公钥文件名；Rocky / Alma / RHEL 的文件名不同，按实际修改 gpgkey

# 第 4 步：清理缓存 (cache) 并验证
sudo dnf clean all                           # 清掉旧的网络源缓存，避免读到过期的索引
sudo dnf makecache                           # 读取光盘源的 repodata，生成新缓存
dnf repolist                                 # 应只列出 local-baseos 和 local-appstream ====<<<<

# 第 5 步：安装测试
sudo dnf install -y httpd                    # 依赖会自动从光盘源补齐
sudo dnf --disablerepo='*' --enablerepo='local-*' install -y httpd   # 方法 C：跳过第 2 步，只对这一次安装临时只用光盘源

# 第 6 步（可选）：开机自动挂载，否则重启后 /mnt/cdrom 为空，光盘源失效
echo '/dev/cdrom  /mnt/cdrom  iso9660  ro,nofail  0 0' | sudo tee -a /etc/fstab   # 追加到开机挂载表 (fstab)；nofail = 光盘不在时也能正常开机
sudo mount -a                                # 按 fstab 重新挂载一遍，检查这一行有没有写错

# 恢复网络源：服务器能联网后
sudo mv /etc/yum.repos.d/oracle-linux-ol9.repo.bak /etc/yum.repos.d/oracle-linux-ol9.repo   # 方法 A 的恢复：改回 .repo
sudo dnf config-manager --set-enabled ol9_baseos_latest ol9_appstream ol9_UEKR7            # 方法 B 的恢复
sudo dnf config-manager --set-disabled local-baseos local-appstream                       # 停用光盘源，以后从网络安装最新版本
#   光盘里的包停留在 ISO 发布时的版本，没有之后的安全更新；能联网时应以网络源为主 ====  <<<
