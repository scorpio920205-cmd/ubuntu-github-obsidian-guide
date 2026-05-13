#!/bin/bash
#===============================================================================
# Ubuntu GitHub + Obsidian 快速安裝腳本
# 適用：Ubuntu 22.04 / 24.04 LTS
#===============================================================================

set -e  # 遇錯即停

# 顏色設定
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# emoji
CHECK="${GREEN}✓${NC}"
WARN="${YELLOW}⚠${NC}"
ERROR="${RED}✗${NC}"

echo "========================================"
echo "  Ubuntu GitHub + Obsidian 快速安裝"
echo "========================================"
echo ""

#-------------------------------------------------------------------------------
# 1. 系統更新
#-------------------------------------------------------------------------------
echo -e "${CHECK} 步驟 1/5：更新系統套件..."
sudo apt update -qq
sudo apt upgrade -y -qq
echo ""

#-------------------------------------------------------------------------------
# 2. 安裝必要套件
#-------------------------------------------------------------------------------
echo -e "${CHECK} 步驟 2/5：安裝必要套件..."
sudo apt install -y \
    git         \
    curl        \
    wget        \
    unzip       \
    xclip       \
    jq          \
    build-essential \
    libfuse2    \
    libgtk-3-0

echo ""

#-------------------------------------------------------------------------------
# 3. 安裝 GitHub CLI
#-------------------------------------------------------------------------------
echo -e "${CHECK} 步驟 3/5：安裝 GitHub CLI..."
if command -v gh &> /dev/null; then
    echo "  gh 已安裝: $(gh --version)"
else
    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | \
        sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg 2>/dev/null
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | \
        sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
    sudo apt update -qq
    sudo apt install gh -y -qq
    echo "  gh 安裝完成: $(gh --version)"
fi
echo ""

#-------------------------------------------------------------------------------
# 4. 安裝 Obsidian
#-------------------------------------------------------------------------------
echo -e "${CHECK} 步驟 4/5：安裝 Obsidian（AppImage）..."
OBSIDIAN_VERSION="1.8.9"
OBSIDIAN_URL="https://github.com/obsidianmd/obsidian-releases/releases/download/v${OBSIDIAN_VERSION}/obsidian_${OBSIDIAN_VERSION}_amd64.AppImage"
OBSIDIAN_APPIMAGE="$HOME/obsidian.AppImage"

if [ -f /usr/local/bin/obsidian ]; then
    echo "  Obsidian 已安裝"
elif [ -f "$OBSIDIAN_APPIMAGE" ]; then
    chmod +x "$OBSIDIAN_APPIMAGE"
    sudo mv "$OBSIDIAN_APPIMAGE" /usr/local/bin/obsidian
    echo "  移動至 /usr/local/bin/obsidian"
else
    echo "  下載 Obsidian ${OBSIDIAN_VERSION}..."
    wget -q "$OBSIDIAN_URL" -O "$OBSIDIAN_APPIMAGE"
    chmod +x "$OBSIDIAN_APPIMAGE"
    sudo mv "$OBSIDIAN_APPIMAGE" /usr/local/bin/obsidian
    echo "  安裝完成"
fi
echo ""

#-------------------------------------------------------------------------------
# 5. Git 基本設定
#-------------------------------------------------------------------------------
echo -e "${CHECK} 步驟 5/5：Git 基本設定..."

if [ -z "$(git config --global user.name 2>/dev/null)" ]; then
    read -p "  請輸入你的 Git 使用者名稱: " GIT_NAME
    git config --global user.name "$GIT_NAME"
fi

if [ -z "$(git config --global user.email 2>/dev/null)" ]; then
    read -p "  請輸入你的 Git email: " GIT_EMAIL
    git config --global user.email "$GIT_EMAIL"
fi

# SSH 金鑰檢查
if [ ! -f ~/.ssh/id_ed25519.pub ]; then
    echo -e "${WARN}  尚未產生 SSH 金鑰"
    echo -e "${WARN}  建議執行：ssh-keygen -t ed25519 -C \"your.email@example.com\""
else
    echo -e "${CHECK}  SSH 金鑰已存在"
fi

# credential helper
git config --global credential.helper store 2>/dev/null || true

echo ""

#-------------------------------------------------------------------------------
# 完成
#-------------------------------------------------------------------------------
echo "========================================"
echo -e "${GREEN} 安裝完成！${NC}"
echo "========================================"
echo ""
echo "後續步驟："
echo "  1. GitHub CLI 登入：gh auth login"
echo "  2. SSH 金鑰設定：ssh-keygen -t ed25519 -C \"your@email.com\""
echo "  3. 將公鑰加入 GitHub Settings > SSH Keys"
echo "  4. 啟動 Obsidian：obsidian"
echo "  5. 安裝 Obsidian Git 外掛並啟用自動同步"
echo ""
echo "文件位置："
echo "  $(dirname "$0")/../docs/"
echo ""