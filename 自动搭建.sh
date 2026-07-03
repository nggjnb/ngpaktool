#!/data/data/com.termux/files/usr/bin/bash
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

check_command() {
    if [ $? -eq 0 ]; then
        print_success "$1"
        return 0
    else
        print_error "$1"
        return 1
    fi
}

echo "=========================================="
echo "   闹硅工具配置环境(请挂VPN)"
echo "=========================================="
echo ""

total_steps=13
current_step=1

# 更新源
pkg install root-repo -y
pkg update -y

print_status "步骤 $current_step/$total_steps: 安装音频播放器..."
pkg install mpv ffmpeg -y
check_command "音频播放器安装"
((current_step++))

print_status "步骤 $current_step/$total_steps: 安装qemu..."
pkg install qemu-user-i386 -y
check_command "qemu安装"
((current_step++))

print_status "步骤 $current_step/$total_steps: 安装Python..."
pkg install python -y
check_command "Python安装"
((current_step++))

print_status "步骤 $current_step/$total_steps: 安装libexpat..."
pkg install libexpat -y
check_command "libexpat安装"
((current_step++))

print_status "步骤 $current_step/$total_steps: 安装python-pip..."
pkg install python-pip -y
check_command "python-pip安装"
((current_step++))

print_status "步骤 $current_step/$total_steps: 使用pip安装colorama..."
pip install colorama
check_command "colorama(pip)安装"
((current_step++))

print_status "步骤 $current_step/$total_steps: 使用pip3安装colorama..."
pip3 install colorama
check_command "colorama(pip3)安装"
((current_step++))

print_status "步骤 $current_step/$total_steps: 安装figlet和libpixman..."
pkg install figlet libpixman -y
check_command "figlet和libpixman安装"
((current_step++))

print_status "步骤 $current_step/$total_steps: 单独安装libpixman..."
pkg install libpixman -y
check_command "libpixman单独安装"
((current_step++))

print_status "步骤 $current_step/$total_steps: 更新和升级包..."
pkg update && pkg upgrade -y
check_command "包更新和升级"
((current_step++))

print_status "步骤 $current_step/$total_steps: 安装openssl..."
pkg install openssl -y
check_command "openssl安装"
((current_step++))

print_status "步骤 $current_step/$total_steps: 安装ca-certificates..."
pkg install ca-certificates -y
check_command "ca-certificates安装"
((current_step++))

print_status "步骤 $current_step/$total_steps: 安装requests..."
pip install requests
check_command "requests安装"
((current_step++))

echo ""
echo "=========================================="
echo "   搭建完成摘要"
echo "=========================================="

echo ""
print_status "检查关键组件安装状态:"
if command -v mpv &> /dev/null; then
    print_success "音频播放器: 已安装"
else
    print_error "音频播放器: 未安装(请挂上VPN)"
fi
if command -v qemu-i386 &> /dev/null; then
    print_success "qemu: 已安装"
else
    print_error "qemu: 未安装"
fi
if command -v python &> /dev/null; then
    print_success "Python: 已安装"
else
    print_error "Python: 未安装"
fi
if command -v pip &> /dev/null; then
    print_success "pip: 已安装"
else
    print_error "pip: 未安装"
fi
if command -v pip3 &> /dev/null; then
    print_success "pip3: 已安装"
else
    print_error "pip3: 未安装"
fi
if pip list 2>/dev/null | grep -q colorama || pip3 list 2>/dev/null | grep -q colorama; then
    print_success "colorama: 已安装"
else
    print_error "colorama: 未安装"
fi
if pip list 2>/dev/null | grep -q requests || pip3 list 2>/dev/null | grep -q requests; then
    print_success "requests: 已安装"
else
    print_error "requests: 未安装"
fi

echo ""
echo "=========================================="
if command -v python &> /dev/null && command -v pip &> /dev/null; then
    print_success "环境搭建完成！"
    echo "所有关键依赖已成功安装就绪。"
else
    print_warning "环境搭建完成，但有一些组件可能未正确安装。"
    echo "请检查上面的错误信息。"
fi
echo "=========================================="

# ========== 修正部分 ==========

# 1. 添加 alias（修正语法：用分号连接）
echo "alias ng='cd 闹硅工具v9 && chmod +x 闹硅工具v9 && ./闹硅工具v9'" >> $HOME/.bashrc

# 2. 检查是否已存在，避免重复添加
if ! grep -q "alias ng=" $HOME/.bashrc 2>/dev/null; then
    echo "alias ng='cd 闹硅工具v9 && chmod +x 闹硅工具v9 && ./闹硅工具v9'" >> $HOME/.bashrc
    print_success "别名 ng 已添加"
else
    print_warning "别名 ng 已存在，跳过"
fi

# 3. 修改 motd（同样检查避免重复）
if ! grep -q "输入 ng 启动闹硅工具" $PREFIX/etc/motd 2>/dev/null; then
    echo "" >> $PREFIX/etc/motd
    echo "输入 ng 启动闹硅工具" >> $PREFIX/etc/motd
    print_success "欢迎信息已添加"
else
    print_warning "欢迎信息已存在，跳过"
fi

echo ""
echo "=========================================="
echo "✅ 配置完成！"
echo ""
echo "请执行以下命令使其生效："
echo "  source ~/.bashrc"
echo ""
echo "然后输入 ng 启动闹硅工具"
echo "=========================================="