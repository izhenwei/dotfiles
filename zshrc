eval "$(/opt/homebrew/bin/brew shellenv)"   # 环境路径

# ======================
# 1. 基础环境
# ======================
export TERM="xterm-256color"
autoload -U colors && colors

# ======================
# 2. 现代工具替代品
# ======================
# 文件列表命令
alias ls='ls -G'
alias ll='ls -la'
alias la='ls -A'
alias l='ls -CF'

# 如果需要使用 eza，可以手动调用
alias eza='eza --no-icons'  # 禁用图标

if command -v bat &> /dev/null; then 
   alias cat='bat'
fi

# ======================
# 3. 核心别名
# ======================
# 导航
alias ..='cd ..'
alias ...='cd ../..'
alias ~='cd ~'

# 系统
alias c='clear'
alias h='history'
alias j='jobs -l'

# 搜索
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'

# 安全
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# Git
alias gs='git status'
alias ga='git add'
alias gc='git commit -m'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
alias gd='git diff'

# ======================
# 4. 实用函数
# ======================
# 帮助菜单
help() {
    echo "=== 🚀 终端美化版 ==="
    echo ""
    echo "📁 文件操作:"
    echo "  ll     - 详细文件列表（带图标）"
    echo "  la     - 显示所有文件"
    echo "  lt     - 树状显示目录"
    echo "  cat    - 彩色文件查看（bat）"
    echo ""
    echo "🧭 导航:"
    echo "  ..     - 返回上级目录"
    echo "  ...    - 上两级目录"
    echo "  ~      - 回家目录"
    echo ""
    echo "⚡ 系统:"
    echo "  c      - 清屏"
    echo "  h      - 查看历史"
    echo "  ds     - 查看目录大小"
    echo ""
    echo "🔧 工具:"
    echo "  tree   - 树状目录"
    echo "  bat    - 彩色文件查看"
    echo "  eza    - 现代 ls"
    echo ""
    echo "📦 Git:"
    echo "  gs     - 状态"
    echo "  ga     - 添加"
    echo "  gc     - 提交"
    echo "  gp     - 推送"
}

# 目录大小排序
ds() {
    echo "📊 目录大小分析:"
    du -sh "$@" 2>/dev/null | sort -h
}

# 查找文件
ff() {
    echo "🔍 查找文件: *$1*"
    find . -name "*$1*" -type f 2>/dev/null
}

# 显示 ls 颜色含义
lscolors() {
    echo "=== ls 命令颜色含义 ==="
    echo ""
    echo "🎨 颜色编码说明:"
    echo "🔵 蓝色    - 目录（文件夹）"
    echo "🟢 绿色    - 可执行文件（脚本、程序）"
    echo "⚪ 白色    - 普通文件（文本、文档）"
    echo "🔴 红色    - 压缩文件（.zip, .tar.gz）"
    echo "🟣 紫色    - 图片、多媒体文件"
    echo "🔘 青色    - 符号链接（快捷方式）"
    echo "🟤 棕色    - 管道、socket 文件"
    echo ""
    echo "📝 示例:"
    echo "  蓝色名字/    → 这是一个目录"
    echo "  绿色名字.sh   → 可执行脚本"
    echo "  白色名字.txt  → 普通文本文件"
    echo "  红色名字.gz   → 压缩文件"
    echo ""
    echo "💡 提示: 颜色由 LSCOLORS 环境变量控制"
    echo "当前设置: $LSCOLORS"
}

# ======================
# 5. 环境变量
# ======================
export CLICOLOR=1
# LSCOLORS 颜色编码（ExFxBxDxCxegedabagacad）：
# 目录:蓝色(Ex) 符号链接:青色(Fx) socket:棕色(Bx) 管道:棕色(Dx)
# 可执行:绿色(Cx) 块设备:紫色(eg) 字符设备:棕色(ed)
# setuid:黑白(ab) setgid:黑白(ag) 可写目录:黑白(ac) 粘滞位:黑白(ad)
export LSCOLORS="ExFxBxDxCxegedabagacad"
export HISTSIZE=2000
export SAVEHIST=2000
export HISTFILE=~/.zsh_history
export EDITOR="vim"

# ======================
# 6. 插件系统
# ======================
# 语法高亮
if [ -f /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
    source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# 自动建议
if [ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
    source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"
fi

# ======================
# 7. 自动补全
# ======================
autoload -U compinit
compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# ======================
# 8. 提示符
# ======================
# 简洁实用的提示符
PROMPT="%n@%m %~ %# "
RPROMPT="[%*]"

# ======================
# 10. 最后设置
# ======================
setopt correct
setopt share_history
setopt auto_cd
setopt extended_glob

# OpenClaw Completion
source "/Users/willy/.openclaw/completions/openclaw.zsh"
