# 05 - Obsidian Vault 與 Git 同步

> 將 Obsidian vault 同步至 GitHub，實現跨設備筆記同步與版本控制。

---

## 📋 目錄

1. [初始化 Vault 為 Git Repo](#1-初始化-vault-為-git-repo)
2. [建立 .gitignore](#2-建立-gitignore)
3. [建立 GitHub Repo](#3-建立-github-repo)
4. [首次提交](#4-首次提交)
5. [設定 Obsidian Git 外掛](#5-設定-obsidian-git-外掛)
6. [自動化同步](#6-自動化同步)
7. [多設備同步策略](#7-多設備同步策略)

---

## 1. 初始化 Vault 為 Git Repo

```bash
# 進入你的 vault 目錄
cd ~/ObsidianVault

# 初始化 git repo
git init

# 設定分支名稱為 main
git checkout -b main
```

---

## 2. 建立 .gitignore

在 vault 根目錄建立 `.gitignore`：

```bash
nano .gitignore
```

內容：

```gitignore
# Obsidian 設定（不要同步，因為含路徑資訊）
.obsidian/

# 快取與產生的檔案
.obsidian.json
.obsidian.xml
.trash/
.media/

# 系統檔案
.DS_Store
Thumbs.db

# 暫存檔
*.tmp
*.swp
*~

# 可選：如果你不希望同步某些資料夾
# 01-Knowledge/私人/
# 02-Projects/機密專案/
```

> ⚠️ **重要**：`.obsidian/` 資料夾包含你的個人設定與外掛配置，建議加入 `.gitignore`，否則在不同設備開啟時可能會有衝突。

---

## 3. 建立 GitHub Repo

### 方法 A：使用 gh CLI

```bash
# 在 vault 目錄執行
gh repo create my-obsidian-vault --public --clone=false

# 或從 GitHub 建立後再 clone
gh repo create my-obsidian-vault --public
```

### 方法 B：在 GitHub 網頁建立

1. 前往 [github.com/new](https://github.com/new)
2. Repository name: `my-obsidian-vault`
3. 選擇 `Private` 或 `Public`
4. **不要**勾選 `Initialize this repository with a README`
5. 點擊 **Create repository**
6. 複製 SSH/HTTPS URL

---

## 4. 首次提交

```bash
# 在 vault 目錄執行
cd ~/ObsidianVault

# 加入遙控器（更換為你的 repo URL）
git remote add origin git@github.com:username/my-obsidian-vault.git

# 或使用 HTTPS
git remote add origin https://github.com/username/my-obsidian-vault.git

# 確認遙控器
git remote -v

# 將所有檔案加入 staging
git add .

# 提交
git commit -m "feat: 初始化 Obsidian vault"

# 推送到 GitHub
git push -u origin main
```

---

## 5. 設定 Obsidian Git 外掛

### 安裝外掛

1. 開啟 Obsidian > **Settings** > **Community plugins**
2. 點擊 **Turn on community plugins**（如需要）
3. 搜尋 **Obsidian Git**，點擊 **Install**

### 設定自動同步

```
Settings > Obsidian Git
  - Auto pull on startup: 開啟（開啟時自動拉取）
  - Auto pull interval: 30 分鐘
  - Auto commit & push: 開啟
  - Auto commit interval: 30 分鐘
  - Commit message on auto-save: "vault backup: {{date}}"
```

### 手動同步（可選）

| 動作 | 說明 |
|------|------|
| `Ctrl+P` > `Obsidian Git: Commit` | 手動提交變更 |
| `Ctrl+P` > `Obsidian Git: Push` | 推送到 GitHub |
| `Ctrl+P` > `Obsidian Git: Pull` | 從 GitHub 拉取 |
| `Ctrl+P` > `Obsidian Git: Quick commit` | 快速提交並推送 |

---

## 6. 自動化同步

### 系統服務（systemd）

建立 systemd service 讓 Obsidian Git 在背景自動同步：

```bash
mkdir -p ~/.config/systemd/user
nano ~/.config/systemd/user/obsidian-git-sync.service
```

內容：

```ini
[Unit]
Description=Obsidian Git Auto Sync

[Service]
Type=oneshot
ExecStart=/usr/bin/bash -c 'cd ~/ObsidianVault && git add -A && git commit -m "auto-sync $(date)" && git push'
```

建立 timer：

```bash
nano ~/.config/systemd/user/obsidian-git-sync.timer
```

內容：

```ini
[Unit]
Description=Obsidian Git Auto Sync Timer

[Timer]
OnBootSec=1min
OnUnitActiveSec=30min
Unit=obsidian-git-sync.service

[Install]
WantedBy=timers.target
```

啟用：

```bash
systemctl --user enable obsidian-git-sync.timer
systemctl --user start obsidian-git-sync.timer
```

---

## 7. 多設備同步策略

### 建議架構

```
                    ┌─────────────┐
                    │  GitHub    │
                    │  Repo      │
                    └──────┬──────┘
                           │
         ┌─────────────────┼─────────────────┐
         │                 │                 │
         ▼                 ▼                 ▼
    ┌─────────┐      ┌─────────┐      ┌─────────┐
    │ 桌上型 │      │  筆電   │      │  手機   │
    │ Linux  │      │ macOS  │      │iOS/Android│
    │ Obsidian│     │ Obsidian│     │Logseq/Tana │
    └─────────┘      └─────────┘      └─────────┘
```

### 注意事項

1. **.obsidian/ 不同步**：每個設備有自己的設定
2. **衝突處理**：使用 Obsidian Git 的 `Commit` 前先 `Pull`
3. **頻寬考量**：大檔案（如圖片）建議使用 Git LFS 或外部儲存
4. **自動化**：`Auto commit interval` 設定 30 分鐘

### 大型附件處理（可選）

若 vault 有大量圖片，建議使用 Git LFS：

```bash
# 安裝 git-lfs
sudo apt install git-lfs -y

# 在 vault 目錄啟用
cd ~/ObsidianVault
git lfs install
git lfs track "*.png" "*.jpg" "*.gif" "*.pdf" "*.mp4"
git add .gitattributes
git add .
git commit -m "chore: 設定 LFS 管理大型附件"
git push
```

---

## 📝 每日使用流程

```bash
# 1. 開啟 Obsidian
obsidian

# 2. 編輯筆記，Obsidian Git 外掛自動同步

# 3. 或手動同步
# Ctrl+P > Obsidian Git: Quick commit

# 4. 在其他設備開啟 Obsidian，自動同步
```

---

## ⚠️ 常見問題

| 問題 | 解決方案 |
|------|----------|
| 衝突訊息 | 手動編輯衝突檔案，保留雙方修改或選擇版本 |
| push 被拒絕 | 先 pull 再 push：`git pull --rebase && git push` |
| .obsidian 同步衝突 | 刪除本地 .obsidian，重新同步後重設外掛設定 |
| 遺失提交 | 使用 `git reflog` 找回 |
| GitHub token 過期 | 重新設定 GH auth：`gh auth setup-git` |

---

**下一步**: [06 - 故障排除](06-troubleshooting.md)