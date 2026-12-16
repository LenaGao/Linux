# script installer 是一种安装包，它是一个脚本文件，通常是一个 shell 脚本，用户可以直接运行它来安装软件。
# 脚本安装包通常包含了安装所需的所有步骤和依赖项，用户只需要执行脚本即可完成安装。
# 非常类似Windows的exe安装包 ， 
# 只不过是用shell脚本选择下一步 下一步来实现的。 选择默认就用 回车 Enter 键。

# 硬件驱动 (hardware driver) 经常有脚本安装包 (script installer)

curl -o webmin-setup-repo.sh https://raw.githubusercontent.com/webmin/webmin/master/webmin-setup-repo.sh
sudo sh webmin-setup-repo.sh  -y       # 这个就是脚本安装包 ======= 执行安装脚本

# Webmin and Usermin can be installed with:
sudo  dnf install webmin usermin


https://172.21.22.209:10000/ 
# http://127.0.0.1:555/  local linux computer

# gao@ DESKTOP-C8OKE65  11:03 $ sudo systemctl enable webmin
# webmin.service is not a native service, redirecting to systemd-sysv-install.
# Executing: 

sudo /usr/lib/systemd/systemd-sysv-install enable webmin



# 我的总结：本章涉及四种安装方式（installation method）——
#   1) RPM 包（rpm package）：用 rpm 命令直接安装已编译好的二进制包；
#   2) yum / dnf：包管理器（package manager），dnf 是 yum 的下一代，二者属于同一种方式；
#   3) 源码包（source package）：自己编译后安装；
#   4) 脚本安装包（script installer）：直接运行厂商提供的脚本来安装。
#
# yum / dnf 和脚本安装包用起来都比较方便，我的感觉方便程度差不多。
#
# 硬件驱动（hardware driver）常用 script installer 安装（如 NVIDIA 的 .run 文件），原因是：
#   驱动由各硬件厂商自己提供，通常不在发行版的官方源（official repository）里；
#   而且驱动的内核模块（kernel module）必须与当前运行的内核版本匹配，
#   脚本可以在安装时检测硬件和内核版本，就地编译并配置对应的驱动。
#
# 普通软件常用 yum / dnf 安装：
#   软件包来自官方源或第三方源（third-party repository，如 EPEL）；
#   官方源的软件包经过发行版测试和签名验证（signature verification），安装比较安全、稳定；
#   yum / dnf 会自动解决依赖（dependency）。
#
# rpm 命令安装的是已编译好的二进制包，但不会自动解决依赖，
#   缺什么依赖要自己逐个找来装，这就是令人头痛的依赖性问题。
#
# 源码包安装如果不报错，反而比较简单，通常只需三步：
#   1) ./configure     # 编译前准备：检查编译环境和依赖, 生成 Makefile
#   2) make            # 编译：                        按 Makefile 把源码编译成二进制文件
#   3) make install    # 编译安装：                    把编译结果复制到安装目录
#   报错时多半是缺少依赖库或编译器，同样需要自己补装。
