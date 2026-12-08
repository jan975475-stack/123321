# 拾光計畫｜網站套件

## 專案簡介
「拾光計畫」是一個生活靈感與活動探索網站。訪客可以瀏覽活動、依分類篩選、搜尋關鍵字、查看活動細節，以及收藏感興趣的活動。

## 檔案
- `index.html`：網站前端，包含 HTML、CSS 與互動 JavaScript。
- `data.json`：網站名稱、分類與活動示範資料。
- `database.sql`：SQLite 資料庫結構與範例資料。
- `README.md`：本使用說明。

## 如何預覽
1. 解壓縮 ZIP。
2. 使用 Chrome、Edge 或 Firefox 開啟 `index.html`。
3. 網站可直接在瀏覽器中使用，不需要安裝套件或啟動伺服器。

## 目前功能
- 活動卡片與活動詳細資訊視窗
- 分類篩選
- 關鍵字搜尋
- 收藏／取消收藏
- 查看收藏清單
- 收藏資料使用瀏覽器 `localStorage` 保存

## 修改活動資料
目前 `index.html` 內含一份可直接運作的示範資料，方便以單一 HTML 檔案離線預覽。若要修改活動，請編輯 `index.html` 中的 `fallback` 資料區，以及同步更新 `data.json`。

## 資料庫說明
`database.sql` 使用 SQLite 語法，建立 `categories`、`activities`、`favorites` 三張資料表並加入示範資料。可使用 DB Browser for SQLite 或 SQLite 命令列工具匯入。

## 重要提醒
這是一個可直接預覽的前端展示版本。SQL 檔提供後端資料庫的結構範本；目前 HTML 的收藏功能存在使用者自己的瀏覽器中，尚未連接伺服器或 SQL 資料庫。若要多人共用帳號、跨裝置同步或管理活動，需要另外建立後端 API 與資料庫連線。

## 建議環境
- 現代桌面或手機瀏覽器
- UTF-8 編碼
