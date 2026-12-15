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



我的总结是yum dnf 和 脚本安装包是三种不同的安装方式，yum dnf 是包管理器，脚本安装包是直接运行脚本来安装软件。

这三者都比较方便， 我的感觉方便程度差不多

硬件比较常用script installer 来安装驱动程序，是因为硬件千差万别，由各个厂商提供的驱动程序不一样，脚本安装包可以根据不同的硬件环境来进行安装和配置。

软件比较常用yum dnf 来安装软件包， 
这个一般有官方源，第三方源，或者自己编译安装。 
这些软件包一般都是经过测试和验证的，安装起来比较安全和稳定。


rpm包安装的是经过编译的包，但有令人头痛的依赖性的问题

源码包安装如果不报错，反而比较简单，
只需要1)编译前准备，2)编译，3)编译安装三步