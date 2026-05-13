# 04 - Obsidian 安裝

> Obsidian 是強大的本地 Markdown 筆記工具，支援豐富的外掛生態系統。

---

## 📋 目錄

1. [系統需求](#1-系統需求)
2. [安裝方式](#2-安裝方式)
3. [首次啟動設定](#3-首次啟動設定)
4. [安裝社群外掛](#4-安裝社群外掛)
5. [卸載](#5-卸載)

---

## 1. 系統需求

| 項目 | 最低需求 | 建議 |
|------|----------|------|
| 處理器 | 1 GHz | 2 GHz+ |
| 記憶體 | 2 GB | 8 GB+ |
| 硬碟空間 | 200 MB | 1 GB+ |
| 作業系統 | Ubuntu 20.04+ | Ubuntu 22.04/24.04 |

---

## 2. 安裝方式

### 方法 A：AppImage（推薦）

最適合大多數 Ubuntu 用戶，無需 root 權限。

```bash
# 下載最新版 Obsidian
wget https://github.com/obsidianmd/obsidian-releases/releases/download/v1.8.9/obsidian_1.8.9_amd64.AppImage -O ~/Obsidian.AppImage

# 賦予執行權限
chmod +x ~/Obsidian.AppImage

# 移到應用程式目錄（可選）
sudo mv ~/Obsidian.AppImage /usr/local/bin/obsidian

# 直接執行
./obsidian
```

> 💡 **建立桌面捷徑**
```bash
# 建立.desktop 檔案
cat > ~/.local/share/applications/obsidian.desktop << 'EOF'
[Desktop Entry]
Name=Obsidian
Exec=/usr/local/bin/obsidian %U
Icon=obsidian
Terminal=false
Type=Application
MimeType=text/markdown;
Categories=Office;TextEditor;
EOF
```

### 方法 B：apt 安裝

```bash
# 安裝 snapd（如未安裝）
sudo apt install snapd -y

# 安裝 Obsidian
sudo snap install obsidian --classic
```

> ⚠️ Snap 版本更新可能較慢，且有 sandbox 限制。

### 方法 C：Flatpak

```bash
# 安裝 flatpak（如未安裝）
sudo apt install flatpak -y
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

# 安裝 Obsidian
flatpak install flathub md.obsidian.Obsidian
```

### 方法 D：手動下載 deb

```bash
# 下載 .deb 檔案
wget https://github.com/obsidianmd/obsidian-releases/releases/download/v1.8.9/obsidian_1.8.9_amd64.deb

# 安裝
sudo dpkg -i obsidian_1.8.9_amd64.deb

# 修復依賴（如有）
sudo apt --fix-broken install -y
```

---

## 3. 首次啟動設定

### 設定精靈

首次啟動 Obsidian 會引導你完成基本設定：

1. **Create New Vault** 或 **Open Existing Folder**
   - 建議建立專用資料夾作為 vault（如 `~/ObsidianVault`）
2. **設定 vault 名稱**
3. **取消勾選「store usage data」**（可選，尊重隱私）
4. 點擊 **Create Vault**

### 推薦設定

```
Settings > Editor
  - Default view mode: Live Preview（好用）
  - Induce line width: 100（最佳行寬）
  - Fold heading: 開啟
  - Indent using: spaces（2 spaces）

Settings > Appearance
  - Theme: Dark（個人偏好）
  - Reduced motion: 開啟（可選）
  - Native window frame: 開啟

Settings > Core plugins
  - 啟用：Daily Notes、Templates
  - 停用：Spell Check（視需求）
```

---

## 4. 安裝社群外掛

Obsidian 的強大之處在於社群外掛。以下是推薦的基本外掛：

### 必需外掛

| 外掛名稱 | 用途 | 安裝方式 |
|----------|------|----------|
| **Obsidian Git** | Git 版本控制同步 | Community plugins 搜尋 |
| **Templater** | 模板系統 | Community plugins 搜尋 |
| **Metadata Menu** | 雙向連結元資料 | Community plugins 搜尋 |

### 安裝步驟

1. 開啟 **Settings** > **Community plugins**
2. 若有安全提示，點擊 **Turn on community plugins**
3. 點擊 **Browse**
4. 搜尋外掛名稱，點擊 **Install**
5. 返回 **Community plugins**，啟用安裝的外掛

### 推薦外掛清單

```
檔案管理：
- Obsidian Git        # Git 版本控制
- File Tree Alternative # 替換檔案樹
- Quick Switcher++    # 快速切換

雙向連結：
- Metadata Menu      # 增強連結功能
- Breadcrumbs        # 導航麵包屑
- Backlinks           # 增強回鏈面板

外觀：
- Minimal Theme       # 極簡主題
- Icons Plugin        # 圖示外掛

效率：
- Templater          # 模板系統
- Quick Add          # 快速新增
- Calendar           # 行事曆
```

---

## 5. 卸載

### AppImage 卸載

```bash
# 移除執行檔
sudo rm /usr/local/bin/obsidian

# 移除桌面捷徑（如有建立）
rm ~/.local/share/applications/obsidian.desktop

# 移除 vault（視需求）
rm -rf ~/ObsidianVault
```

### deb 卸載

```bash
sudo apt remove obsidian -y
```

### snap 卸載

```bash
sudo snap remove obsidian
```

### flatpak 卸載

```bash
flatpak uninstall md.obsidian.Obsidian
```

---

## 📁 建議的 Vault 資料夾結構

```
ObsidianVault/
├── 00-Daily/           # 每日筆記
│   └── templates/
├── 01-Knowledge/       # 知識庫
│   ├── 技術/
│   ├── 投資/
│   └── 學習/
├── 02-Projects/        # 專案
├── 03-Templates/       # 模板
├── .obsidian/          # Obsidian 設定（已忽略 Git）
└── .gitignore
```

---

## ⚠️ 常見問題

| 問題 | 解決方案 |
|------|----------|
| AppImage 無法執行 | 確認有執行權限 `chmod +x` |
| 外掛安裝失敗 | 確認社群外掛已啟用 |
| 中文輸入法問題 | 升級至最新版本 Obsidian |
| 啟動緩慢 | 停用不需要的核心外掛 |
| 資料庫損壞 | 備份 vault，定期提交 Git |

---

**下一步**: [05 - Obsidian Vault 與 Git 同步](05-obsidian-vault-git.md)