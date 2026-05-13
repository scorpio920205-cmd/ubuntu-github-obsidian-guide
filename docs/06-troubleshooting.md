# 06 - 故障排除

> 收集常見問題與解決方案，涵蓋 Ubuntu、Git/GitHub、Obsidian 的疑難雜症。

---

## 📋 目錄

1. [Ubuntu 環境問題](#1-ubuntu-環境問題)
2. [Git / GitHub 問題](#2-git--github-問題)
3. [SSH 連線問題](#3-ssh-連線問題)
4. [Obsidian 問題](#4-obsidian-問題)
5. [Obsidian Git 外掛問題](#5-obsidian-git-外掛問題)
6. [網路與防火牆](#6-網路與防火牆)

---

## 1. Ubuntu 環境問題

### ❌ `sudo: apt: command not found`

**原因**：非 Debian/Ubuntu 系統，或 PATH 設定錯誤。

**解決**：
```bash
# 確認作業系統
cat /etc/os-release

# 檢查 apt 位置
which apt

# 若為 WSL，可能需要更新
wsl --update
```

---

### ❌ `E: Could not get lock /var/lib/dpkg/lock`

**原因**：另一個 apt 程序正在執行。

**解決**：
```bash
# 等待其他程序完成
ps aux | grep apt

# 或強制移除鎖定（小心！）
sudo rm /var/lib/dpkg/lock
sudo rm /var/lib/dpkg/lock-frontend
sudo rm /var/lib/apt/lists/lock
sudo rm /var/cache/apt/archives/lock
sudo dpkg --configure -a
```

---

### ❌ 網路連線問題

**解決**：
```bash
# 測試網路
ping -c 3 google.com

# 刷新 DNS
sudo systemd-resolve --flush-caches
sudo resolvectl dns

# 更換 apt 鏡像
sudo sed -i 's/archive.ubuntu.com/mirrors.tuna.tsinghua.edu.cn/g' /etc/apt/sources.list
sudo apt update
```

---

## 2. Git / GitHub 問題

### ❌ `fatal: not a git repository`

**原因**：当前目錄不是 git repo。

**解決**：
```bash
# 在正確目錄執行
cd ~/ObsidianVault
git status

# 或初始化新 repo
git init
```

---

### ❌ `fatal: Authentication failed`

**原因**：憑證過期或無效。

**解決**：
```bash
# 方法 1：重新設定 credential helper
git config --global credential.helper store
# 之後操作時輸入正確的 username 與 token

# 方法 2：更新 remote URL（含 token）
git remote set-url origin https://<TOKEN>@github.com/username/repo.git

# 方法 3：使用 gh 重新設定
gh auth setup-git
```

---

### ❌ `error: src refspec main does not match any`

**原因**：尚未有任何提交。

**解決**：
```bash
git add .
git commit -m "Initial commit"
git branch -M main
git push -u origin main
```

---

### ❌ `! [rejected] main -> main (fetch first)`

**原因**：遠端有新的提交，本地落後。

**解決**：
```bash
# 方法 1：pull 並 merge（可能產生衝突）
git pull origin main
git push origin main

# 方法 2：rebase（保持線性歷史）
git pull --rebase origin main
git push origin main

# 方法 3：強制推送（⚠️ 慎用，會覆蓋遠端）
git push -f origin main
```

---

### ❌ `Merge conflict` 衝突

**原因**：同一檔案在多處修改。

**解決**：
```bash
# 查看衝突檔案
git status

# 編輯衝突檔案，保留要的內容
# 衝突標記：<<<<<<< HEAD ... ======= ... >>>>>>>

# 標記已解決
git add <conflict-file>
git commit -m "Resolve conflict in <file>"
git push
```

---

### ❌ 忘記 GitHub Personal Access Token

**原因**：Token 只顯示一次。

**解決**：
1. 前往 [github.com/settings/tokens](https://github.com/settings/tokens)
2. 檢查是否有未過期的 token
3. 若無，**重新產生新 token**
4. 更新本地 credential：
```bash
git config --global credential.helper store
# 下次 push 時輸入新 token
```

---

## 3. SSH 連線問題

### ❌ `git@github.com: Permission denied (publickey)`

**原因**：SSH 公鑰未設定或設定錯誤。

**解決**：
```bash
# 1. 確認金鑰存在
ls -la ~/.ssh/

# 2. 確認公鑰內容
cat ~/.ssh/id_ed25519.pub

# 3. 確認已加入 GitHub
# 前往 https://github.com/settings/keys 檢查

# 4. 測試連線
ssh -T git@github.com

# 5. 若仍失敗，手動指定金鑰
ssh -vT git@github.com  # 查看詳細錯誤
```

---

### ❌ `ssh: connect to host github.com port 22: Connection refused`

**原因**：SSH port 22 被防火牆封鎖。

**解決**：
```bash
# 編輯 SSH config
nano ~/.ssh/config
```

加入：
```ssh-config
Host github.com
    HostName ssh.github.com
    Port 443
    User git
    IdentityFile ~/.ssh/id_ed25519
```

測試：
```bash
ssh -T git@github.com
```

---

### ❌ `Could not open a connection to your authentication agent`

**原因**：ssh-agent 未啟動。

**解決**：
```bash
# 啟動 ssh-agent
eval "$(ssh-agent -s)"

# 加入金鑰
ssh-add ~/.ssh/id_ed25519

# 確認
ssh-add -l
```

---

### ❌ SSH 金鑰需要密碼，每次都要輸入

**解決**：
```bash
# 將金鑰加入 ssh-agent（輸入一次後，會話內不需再輸入）
ssh-add ~/.ssh/id_ed25519

# 設定開機自動啟動
echo 'eval "$(ssh-agent -s)"' >> ~/.bashrc
echo 'ssh-add ~/.ssh/id_ed25519' >> ~/.bashrc
source ~/.bashrc
```

---

## 4. Obsidian 問題

### ❌ Obsidian 無法啟動

**原因**：缺少依賴或權限問題。

**解決**：
```bash
# 確認 AppImage 有執行權限
chmod +x ~/Obsidian.AppImage

# 嘗試終端機執行查看錯誤
~/Obsidian.AppImage

# 安裝依賴
sudo apt install -y libfuse2 libgtk-3-0
```

---

### ❌ 無法安裝社群外掛

**原因**：社群外掛未啟用。

**解決**：
1. **Settings** > **Community plugins**
2. 點擊 **Turn on community plugins**
3. 若仍失敗，檢查網路連線

---

### ❌ 中文輸入法無法使用

**解決**：
```bash
# 確認使用 Wayland 或 X11
echo $XDG_SESSION_TYPE

# Obsidian 偏好使用 Wayland
# 若為 X11，確認 fcitx 或 ibus 設定正確

# 更新至最新版本
# Obsidian 1.5+ 改善了中文輸入支援
```

---

### ❌ Vault 損壞或資料遺失

**解決**：
```bash
# 從 GitHub 恢復
cd ~/ObsidianVault
git fetch origin
git reset --hard origin/main

# 若有未提交的本地變更（會遺失）
git stash
git reset --hard origin/main
```

**預防**：
- 每天至少提交一次：`Obsidian Git: Quick commit`
- 啟用自動同步功能
- 定期檢查 GitHub 歷史

---

## 5. Obsidian Git 外掛問題

### ❌ Obsidian Git 外掛無反應

**解決**：
1. 確認外掛已啟用（Settings > Community plugins）
2. 嘗試停用後重新啟用
3. 檢查 `~/.obsidian/plugins/obsidian-git` 目錄是否存在
4. 重新安裝外掛：停用 > 刪除資料夾 > 重新安裝

---

### ❌ `Error: Authentication failed`

**原因**：GitHub 登入過期。

**解決**：
```bash
# 重新設定
gh auth setup-git

# 或手動設定 token
# 1. 產生新 token：github.com/settings/tokens
# 2. 設定 git credential
git config --global credential.helper store
# 3. 下次 push 輸入新 token
```

---

### ❌ `Error: There are merge conflicts`

**原因**：有未解決的 Git 衝突。

**解決**：
```bash
cd ~/ObsidianVault

# 查看衝突檔案
git status

# 手動編輯衝突檔案（<<<<<<< HEAD ... ======= ... >>>>>>>）

# 標記解決
git add .

# 提交解決
git commit -m "resolve merge conflicts"
git push
```

---

### ❌ Auto commit / push 不作用

**解決**：
1. 確認 Settings > Obsidian Git > Auto commit 已開啟
2. 檢查時間設定（30 分鐘為間隔）
3. 確認 Vault 路徑無中文或特殊字元
4. 手動嘗試一次 commit/push 看看錯誤訊息

---

## 6. 網路與防火牆

### ❌ 公司/學校網路無法連線 GitHub

**原因**：防火牆封鎖了 GitHub。

**解決**：

```bash
# 方法 1：使用 SSH over HTTPS (port 443)
# 見「SSH 連線問題」章節

# 方法 2：設定 Git proxy
git config --global http.proxy http://proxy.example.com:8080
git config --global https.proxy http://proxy.example.com:8080

# 方法 3：使用 GH CLI 代替
gh api repos
```

---

### ❌ WSL2 網路緩慢

**解決**：
```powershell
# 在 PowerShell（管理員）中執行
# 編輯 C:\Windows\System32\drivers\etc\hosts
# 加入：
140.82.114.4 github.com

# 或使用鏡像
# 詳見 https://docs.github.com/en/get-started/getting-started-with-git/caching-your-github-credentials-in-git
```

---

### ❌ `curl: (7) Failed to connect`

**解決**：
```bash
# 測試網站可達性
curl -v https://github.com

# 檢查代理設定
echo $HTTP_PROXY
echo $HTTPS_PROXY

# 清除代理（如不需要）
unset HTTP_PROXY
unset HTTPS_PROXY
```

---

## 🔧 常用診斷指令

```bash
# 檢查工具版本
git --version
gh --version
ssh -V

# 檢查 GitHub 連線
curl -s https://api.github.com | head

# 測試 SSH
ssh -T git@github.com
ssh -vT git@github.com

# 檢查 gh 登入狀態
gh auth status

# 檢查 git 設定
git config --list

# 查看 git 遙控器
git remote -v

# 查看最近提交
git log --oneline -10
```

---

## 📞 取得幫助

| 資源 | 網址 |
|------|------|
| GitHub Docs | https://docs.github.com |
| Obsidian 論壇 | https://forum.obsidian.md |
| GitHub CLI 問題 | `gh issue` |
| Ubuntu 社群 | https://ubuntu.com/community |

---

*最後更新：2025.05*