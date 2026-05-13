# 01 - Ubuntu 環境準備

> 在開始安裝 GitHub 與 Obsidian 之前，先完成 Ubuntu 環境的基本設定。

---

## 📋 目錄

1. [系統更新](#1-系統更新)
2. [必要套件](#2-必要套件)
3. [驗證安裝](#3-驗證安裝)

---

## 1. 系統更新

```bash
# 更新套件清單
sudo apt update

# 升級已安裝套件
sudo apt upgrade -y
```

> ⏱ 預計時間：5-10 分鐘（取決於網路速度）

---

## 2. 必要套件

### 安裝基礎工具

```bash
sudo apt install -y \
    git         `# 版本控制` \
    curl        `# HTTP 客戶端` \
    wget        `# 檔案下載` \
    unzip       `# 壓縮檔解壓縮` \
    xclip       `# 剪貼簿工具（複製 SSH 金鑰用）` \
    jq          `# JSON 處理` \
    build-essential  `# 編譯工具鏈`
```

### 安裝 GitHub CLI (`gh`)

詳見 [02 - GitHub CLI 安裝與設定](02-github-cli.md)

### 安裝 Obsidian

詳見 [04 - Obsidian 安裝](04-obsidian-install.md)

---

## 3. 驗證安裝

```bash
# 檢查各工具版本
git --version
# 預期輸出: git version 2.x.x

curl --version | head -1
# 預期輸出: curl 7.x.x

wget --version | head -1
# 預期輸出: GNU Wget 1.x.x

gh --version
# 預期輸出: gh version 2.x.x
```

---

## ⚠️ 常見問題

| 問題 | 解決方案 |
|------|----------|
| `apt update` 失敗 | 檢查網路連線，或更換 apt 鏡像源 |
| 找不到某個套件 | 確認 Ubuntu 版本相容性 |
| 權限不足 | 確認使用 `sudo` 或擁有 root 權限 |

---

**下一步**: [02 - GitHub CLI 安裝與設定](02-github-cli.md)