# Fancher Flutter 專案

這是一個追星行程管理 App，提供 K-pop 活動資訊瀏覽、加入這個與行程管理功能。

## 🌟 功能特色 (Features)

### 1. 首頁 (Home Page)
- 瀏覽近期 K-pop 活動（演唱會、見面會等）。
- 提供搜尋與標籤篩選功能（UI 實作中）。
- 點擊活動可進入 **[確認加入頁面]**。

### 2. 行程規劃 (Schedule Page)
- **日曆檢視**：使用 `table_calendar` 顯示每月行程。
- **雙重標記**：
  - 🟣 **紫色圓點**：演出日 (Performance Day)
  - 🔴 **紅色圓點**：搶票日 (Ticket Grab Day)
- **活動列表**：點擊日期後，下方會顯示當天的活動詳細資訊。

### 3. 資料庫邏輯 (Database Logic)
- 使用 `sqflite` 進行本地資料儲存。
- **[重要] 每次重啟 App 時，資料庫會自動重置 (Reset)**。
  - 這是為了開發測試方便，確保每次啟動都是乾淨的狀態。
  - 邏輯位於 `lib/db_helper.dart` 的 `_initDatabase` 方法中：
    ```dart
    // Delete the database to start fresh each time
    await deleteDatabase(path);
    ```
- 使用者必須在首頁手動點擊「加入」，活動才會寫入資料庫並顯示在日曆上。

## 🛠 技術細節 (Technical Details)

### Activity Model
位於 `lib/models/activity.dart`。包含兩個重要時間點：
- `performanceTime`: 演出時間。
- `bookingTime`: 搶票時間。

### 日曆標記 (Marker Builder)
位於 `lib/screens/schedule_page.dart`。
我們自訂了 `markerBuilder`，根據當天是否有 `performanceTime` 或 `bookingTime` 來繪製不同顏色的圓點標記。

## 🚀 如何執行 (How to Run)

請確保已安裝 Flutter SDK 並設定好環境。

1. **取得依賴套件**：
   ```bash
   flutter pub get
   ```

2. **執行 App**：
   指定目標裝置（例如 Reacher）：
   ```bash
   flutter run -d Reacher
   ```

## 📂 專案結構 (Structure)

```
lib/
├── main.dart           # 程式進入點
├── db_helper.dart      # SQLite 資料庫管理 (含 Reset 邏輯)
├── models/
│   └── activity.dart   # 資料模型 (含 sampleActivities)
├── screens/
│   ├── home_page.dart  # 首頁
│   ├── schedule_page.dart # 行程頁 (日曆)
│   ├── profile_page.dart  # 個人頁 (UI 僅供參考)
│   └── join_confirmation_page.dart # 加入活動確認頁
└── widgets/
    └── event_card.dart # 活動卡片元件
```

## 📝 給接手工程師的留言 (Note for Developers)
- 目前 **資料庫重置邏輯** 是為了測試需求而保留，若要上線請移除 `db_helper.dart` 中的 `deleteDatabase(path)`。
- 首頁的 sample data 位於 `Activity.sampleActivities`，可以直接用於測試。
- ENHYPEN 的圖片已改為本地 Asset (`assets/images/enhypen_fan_meeting.png`)。

開啟emulator:emulator -avd Pixel_7 -no-snapshot -wipe-data -gpu swiftshader_indirect -no-audio
