# Ubuntu GitHub + Obsidian 部署指南

> 在 Ubuntu 24.04 環境下，從零開始建置 GitHub 與 Obsidian 的完整工作流程。

## 📁 目錄結構

```
ubuntu-github-obsidian-guide/
├── README.md                    # 本檔案
├── docs/
│   ├── 01-ubuntu-env.md        # Ubuntu 環境準備
│   ├── 02-github-cli.md        # GitHub CLI 安裝與設定
│   ├── 03-git-ssh.md           # Git SSH 金鑰設定
│   ├── 04-obsidian-install.md  # Obsidian 安裝
│   ├── 05-obsidian-vault-git.md# Obsidian Vault 與 Git 同步
│   └── 06-troubleshooting.md   # 故障排除
└── scripts/
    └── setup.sh                # 快速安裝腳本
```

## 🚀 快速開始

```bash
# 1. 複製此repo
git clone https://github.com/scorpio920205-cmd/ubuntu-github-obsidian-guide.git
cd ubuntu-github-obsidian-guide

# 2. 執行快速安裝腳本
chmod +x scripts/setup.sh && ./scripts/setup.sh

# 3. 依照文件順序完成設定
```

## 📖 文件導覽

| 章節 | 內容 |
|------|------|
| [01 - Ubuntu 環境準備](docs/01-ubuntu-env.md) | 系統更新、必要套件、安裝工具 |
| [02 - GitHub CLI 安裝與設定](docs/02-github-cli.md) | `gh` CLI 安裝、登入驗證 |
| [03 - Git SSH 金鑰設定](docs/03-git-ssh.md) | SSH 金鑰產生、Github 設定 |
| [04 - Obsidian 安裝](docs/04-obsidian-install.md) | AppImage / Snap 安裝方式 |
| [05 - Obsidian Vault 與 Git 同步](docs/05-obsidian-vault-git.md) | Vault 初始化、Git 同步、Obsidian Git 外掛 |
| [06 - 故障排除](docs/06-troubleshooting.md) | 常見問題與解決方案 |

## 🛠 工具版本需求

- **Ubuntu**: 22.04 LTS 或 24.04 LTS
- **Git**: 2.40+
- **GitHub CLI**: 2.40+
- **Obsidian**: 1.0+

## ⚡ 快速安裝（一行指令）

```bash
# 安裝所有必要工具
sudo apt update && sudo apt install -y git curl wget gh
```

---

*文件版本: 2025.05 | 適用於 Ubuntu 22.04/24.04 LTS*