############################################################
# 查看本机配置 (local machine configuration)
# 下载 RPM 包之前，先确认架构和发行版与包全名一致（见 1_rpm_packages_install.sh 第 2 节）
############################################################

# 1. 架构和发行版：下载包之前先确认这两项
uname -m                                     # CPU 架构 (architecture)：x86_64 / aarch64，与包全名里的架构字段对照 ====<<<<
cat /etc/os-release                          # 发行版 (distribution) 名称和版本，如 Oracle Linux 9.6
rpm -E %{dist}                               # 本机包全名里的发行版标记，如 .el9，下载的包应带相同标记 ====<<<<
uname -r                                     # 内核版本 (kernel release)，末尾也带 el9 和架构

# 2. CPU
lscpu                                        # CPU 型号、核数等详细信息

# 3. 内存 (memory)
free -h                                      # 内存总量和已用量，-h 用 GB/MB 显示

# 内存类型 (DDR4 / DDR5) 和频率 (speed)：free 看不到，要读主板固件 (BIOS/SMBIOS) 里的硬件信息
sudo dnf install -y dmidecode                       # dmidecode 默认未安装，先装上（Ubuntu 用 sudo apt install dmidecode）
sudo dmidecode -t memory | grep -E "Type:|Speed:"   # 物理机 Linux：Type 显示 DDR4/DDR5，Speed 显示频率 (MT/s) ====<<<<
#   报错 sudo: dmidecode: command not found = 没装这个命令，不是 sudo 的问题
#   WSL 里装上后仍然查不到，会提示 No SMBIOS nor DMI entry point found，原因见下一行
#   WSL 和虚拟机 (virtual machine) 里读不到真实硬件：WSL 没有 /sys/firmware/dmi，虚拟机显示的是虚拟硬件
#   WSL 下改在 Windows 的 PowerShell 里查：
#   Get-CimInstance Win32_PhysicalMemory | Select-Object Manufacturer,Capacity,Speed,ConfiguredClockSpeed,SMBIOSMemoryType
#   SMBIOSMemoryType 是类型代码：26 = DDR4，34 = DDR5
#   本机实际输出 (2026-12-14，在 WSL 里用 powershell.exe 运行)：
#   Manufacturer        Capacity   Speed ConfiguredClockSpeed SMBIOSMemoryType
#   Micron Technology 8589934592   3200                 3200               26
#   Micron Technology 8589934592   3200                 3200               26
#   → 2 条 8 GB 美光 (Micron) 内存，DDR4，频率 3200 MT/s，共 16 GB

# 4. 磁盘 (disk)
df -h                                        # 各分区磁盘空间 (disk space)，-h 用 GB/MB 显示
