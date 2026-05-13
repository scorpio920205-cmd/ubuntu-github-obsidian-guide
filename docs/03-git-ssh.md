# 03 - Git SSH 金鑰設定

> SSH 金鑰讓你可以在不需要輸入帳密的情況下，安全的與 GitHub 溝通。

---

## 📋 目錄

1. [檢查現有金鑰](#1-檢查現有金鑰)
2. [產生新的 SSH 金鑰](#2-產生新的-ssh-金鑰)
3. [將公鑰加入 GitHub](#3-將公鑰加入-github)
4. [測試 SSH 連線](#4-測試-ssh-連線)
5. [設定 SSH Config](#5-設定-ssh-config)
6. [設定 Git 使用 SSH](#6-設定-git-使用-ssh)

---

## 1. 檢查現有金鑰

```bash
# 查看是否已有 SSH 金鑰
ls -la ~/.ssh/

# 查看現有公鑰內容
cat ~/.ssh/id_ed25519.pub 2>/dev/null || \
cat ~/.ssh/id_rsa.pub 2>/dev/null || \
echo "找不到現有公鑰"
```

若已有金鑰且未設定密碼，可跳過步驟 2。

---

## 2. 產生新的 SSH 金鑰

### 推薦：Ed25519（現代、安全、快速）

```bash
ssh-keygen -t ed25519 -C "your.email@example.com" -f ~/.ssh/id_ed25519 -N ""
```

### 替代：RSA（相容舊系統）

```bash
ssh-keygen -t rsa -b 4096 -C "your.email@example.com" -f ~/.ssh/id_rsa -N ""
```

參數說明：
- `-t ed25519`: 金鑰類型（Ed25519）
- `-C "email"`: 註解（方便識別）
- `-f ~/.ssh/id_ed25519`: 金鑰儲存位置
- `-N ""`: 不設定密碼（留空，若需要安全可設密碼）

---

## 3. 將公鑰加入 GitHub

### 複製公鑰

```bash
# 方法 1：xclip（推薦）
xclip -sel clip < ~/.ssh/id_ed25519.pub

# 方法 2：cat + 手動複製
cat ~/.ssh/id_ed25519.pub

# 方法 3：直接輸出並複製
echo "$(cat ~/.ssh/id_ed25519.pub)"
```

### 在 GitHub 新增公鑰

1. 前往 [GitHub Settings > SSH and GPG keys](https://github.com/settings/keys)
2. 點擊 **New SSH key**
3. 填寫：
   - **Title**: `Ubuntu-24.04`（辨識用）
   - **Key type**: `Authentication key`
   - **Key**: 貼上公鑰內容（以 `ssh-ed25519 AAAA...` 開頭）
4. 點擊 **Add SSH key**

---

## 4. 測試 SSH 連線

```bash
ssh -T git@github.com
```

預期輸出：
```
Hi username! You've successfully authenticated, but GitHub does not provide shell access.
```

> ⚠️ 若看到 `Permission denied (publickey)`，表示金鑰未設定成功，請回上一章節確認。

---

## 5. 設定 SSH Config

編輯 `~/.ssh/config` 優化連線：

```bash
nano ~/.ssh/config
```

內容：

```ssh-config
# GitHub
Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519
    AddKeysToAgent yes
    ForwardAgent no

# 如果有防火牆阻塞 port 22，使用 HTTPS 替代
Host github.com
    HostName ssh.github.com
    Port 443
    User git
    IdentityFile ~/.ssh/id_ed25519
    AddKeysToAgent yes
```

> 💡 **提示**：若公司/學校網路封鎖 SSH port 22，加入上面 `Port 443` 設定可透過 HTTPS port 連線。

---

## 6. 設定 Git 使用 SSH

### 全域設定

```bash
# 將 HTTPS URL 自動轉換為 SSH
git config --global url."git@github.com:".insteadOf "https://github.com/"
```

### 測試

```bash
# 測試 clone（使用 SSH）
git clone git@github.com:scorpio920205-cmd/ubuntu-github-obsidian-guide.git
```

---

## 🛡 安全建議

### 為 SSH 金鑰設定密碼（可選但推薦）

```bash
ssh-keygen -p -f ~/.ssh/id_ed25519
# 輸入新密碼確認
```

### 使用 SSH Agent

```bash
# 啟動 ssh-agent
eval "$(ssh-agent -s)"

# 加入金鑰
ssh-add ~/.ssh/id_ed25519

# 確認金鑰已加入
ssh-add -l
```

### 開機自動啟動 ssh-agent

```bash
# 將以下內容加入 ~/.bashrc
echo 'eval "$(ssh-agent -s)"' >> ~/.bashrc
echo 'ssh-add ~/.ssh/id_ed25519 2>/dev/null' >> ~/.bashrc
source ~/.bashrc
```

---

## ⚠️ 常見問題

| 問題 | 解決方案 |
|------|----------|
| `git@github.com: Permission denied` | 確認公鑰已加入 GitHub |
| `Could not open a connection to your authentication agent` | 執行 `eval "$(ssh-agent -s)"` |
| SSH 連線被拒絕 | 可能 port 22 被封，設定 SSH over HTTPS (port 443) |
| 更換電腦/重灌 | 產生新金鑰，移除舊的 GitHub 公鑰 |
| 多個 GitHub 帳號 | 在 `~/.ssh/config` 設定不同 Host alias |

---

**下一步**: [04 - Obsidian 安裝](04-obsidian-install.md)