# 02 - GitHub CLI 安裝與設定

> GitHub CLI (`gh`) 提供命令列介面操作 GitHub，包含 repo、issue、PR 等功能。

---

## 📋 目錄

1. [檢查是否已安裝](#1-檢查是否已安裝)
2. [安裝 gh CLI](#2-安裝-gh-cli)
3. [驗證安裝](#3-驗證安裝)
4. [登入 GitHub](#4-登入-github)
5. [設定 git 憑證](#5-設定-git-憑證)

---

## 1. 檢查是否已安裝

```bash
gh --version
```

若已安裝，會顯示版本號碼。若未安裝，繼續下一步。

---

## 2. 安裝 gh CLI

### 方法 A：透過官方 script（推薦）

```bash
# 下載並執行安裝腳本
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
sudo apt update
sudo apt install gh -y
```

### 方法 B：使用 apt（可能為舊版）

```bash
sudo apt install gh -y
```

### 方法 C：下載 binary（離線環境）

```bash
# 前往 https://github.com/cli/cli/releases 最新版本
# 下載 .deb 檔案
wget https://github.com/cli/cli/releases/download/v2.63.2/gh_2.63.2_linux_amd64.deb
sudo dpkg -i gh_2.63.2_linux_amd64.deb
```

---

## 3. 驗證安裝

```bash
gh --version
# 預期輸出: gh version 2.x.x (2024-10-15)
```

---

## 4. 登入 GitHub

### 互動式登入（有瀏覽器）

```bash
gh auth login
```

引導式選項：
```
? What account do you want to log into?
  > GitHub.com
    GitHub Enterprise Server
? How would you like to authenticate?
  > Login with a web browser
? SSH public key to upload? (recommended)
  > /home/user/.ssh/id_ed25519.pub
```

### 無頭環境（Headless Server）

```bash
# 終端機會顯示一組驗證碼（例如：EFA5-23A6）
gh auth login -h github.com -p HTTPS -w
```

> 💡 **提示**：終端機會停在此步驟等待你驗證。此時在**本機電腦**開啟瀏覽器前往 [github.com/login/device](https://github.com/login/device)，輸入顯示的驗證碼完成授權。

### 使用 Personal Access Token 登入

```bash
# 將 token 存入環境變數（推薦）
export GITHUB_TOKEN="ghp_xxxxxxxxxxxxxxxxxxxx"

# 或互動式輸入
echo "ghp_xxxxxxxxxxxxxxxxxxxx" | gh auth login --with-token
```

### 驗證登入狀態

```bash
gh auth status
```

預期輸出：
```
github.com
  ✓ Logged in to github.com as <username>
  - Active account: true
  - Git operations protocol: https
  - Token: gho_xxxxxxxxxxxx
```

---

## 5. 設定 git 憑證

```bash
# 透過 gh 設定 git 憑證（推薦）
gh auth setup-git
```

或手動設定：

```bash
# 使用 store 模式（憑證永久保存在 ~/.git-credentials）
git config --global credential.helper store

# 或使用 cache 模式（記憶體保存 8 小時）
git config --global credential.helper 'cache --timeout=28800'
```

### 設定 Git 使用者資訊

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

---

## 🔧 gh CLI 常用指令

```bash
# 建立新 repo
gh repo create my-project --public --clone

# 列出所有 repo
gh repo list

# 建立 issue
gh issue create --title "Bug report" --body "描述問題"

# 建立 PR
gh pr create --title "Feature" --body "描述內容"

# 檢視 PR 狀態
gh pr status
```

---

## ⚠️ 常見問題

| 問題 | 解決方案 |
|------|----------|
| `gh: command not found` | 重新安裝或確認路徑 `/usr/bin/gh` |
| `gh auth login` 無法開啟瀏覽器 | 使用 `gh auth login -w` 無頭模式 |
| 驗證失敗 | 檢查 token 權限，確認有 `repo` scope |
| Token 過期 | 重新執行 `gh auth login` |

---

**下一步**: [03 - Git SSH 金鑰設定](03-git-ssh.md)