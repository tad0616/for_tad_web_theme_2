# for_tad_web_theme_2 開發指引

## 佈景概述

- 用途：搭配 `tad_web`（多人網頁模組）使用的專屬 XOOPS 佈景主題（`Tad Web Theme2`，非網站共用佈景，`config.php` 中 `$theme_set_allowed = 0`），採用 Bootstrap 5。
- 重要入口與目錄：
  - `theme.ini`：佈景中繼資料（名稱、版本、作者、授權）。
  - `theme.tpl` / `theme.html`：主 Smarty 佈景樣板（引入 `tadtools` 的 `themes5_tpl/` 與 `themes_common/`，以及 `tad_web` 的 `templates/tad_web_*.tpl`）。
  - `theme_autorun.php`：載入 `XoopsFormRendererBootstrap5`，並依 `$WebID` 讀取 `XOOPS_VAR_PATH . "/tad_web/$WebID/tad_web_config.json"` 指派樣板變數。
  - `theme_config.php`：各多人網頁（`$tad_web_config`）預設色彩、背景、頁首／Logo 位置與側欄設定。
  - `config.php`：相容 `tad_themes` 的佈景基礎設定與分頁開關。
  - `css/`：`style.css`、`xoops.css`。
  - `images/`：佈景圖片素材。
  - `language/`：`tchinese_utf8/`、`english/` 語系檔（`main.php`、`script.js`）。
  - `README`：版本更新記錄。

## 上層 XOOPS 開發指引

- 網站層共用規範：`../../CLAUDE.md`（相對於本檔）。已在 context 中就不重讀；否則在修改程式／樣板或安排測試前先讀。
- 讀不到時明確回報；與本檔規則衝突時先指出，不自行取捨。

## 開工前讀什麼

| 任務主題 | 先讀文件 |
|---|---|
| 修改主版面、導覽列、側欄或頁尾 | `theme.tpl`、`theme.html`、`css/style.css` |
| 調整多人網頁預設配色／參數與載入流程 | `theme_config.php`、`theme_autorun.php`、`config.php` |
| 調整語系常數或更新版本紀錄 | `language/tchinese_utf8/main.php`、`language/english/main.php`、`theme.ini`、`README` |

## 編碼慣例

- 主樣板同時存在 `theme.tpl` 與 `theme.html`（內容近乎一致），修改主樣板前先確認兩檔差異與是否需同步更新。
- 樣板使用 `<{ ... }>` 作為 Smarty 定界符，並依賴 `tadtools`（`themes5_tpl/`、`themes_common/`）與 `tad_web`（`templates/tad_web_*.tpl`）的共用樣板，修改變數名稱前須核對對應模組。
- 語系檔 `language/*/main.php` 會先載入 `modules/tadtools/language/<lang>/theme_common.php`，新增常數時同步補齊 `tchinese_utf8` 與 `english`。
- 升版時同步核對 `theme.ini` 的 `Version` 與 `README` 標題版本號。

## 邊界

- 本佈景專供 `tad_web` 多人網頁模組使用（`$theme_set_allowed = 0`），不應改成全站共用佈景或破壞 `web_display_mode`、`theme_display_mode`（如 `blank`）與 `theme_side`（`left` / `right` / `none`）等 `tad_web` 切換模式。
- 不要修改本佈景外部的 `modules/tad_web/`、`modules/tadtools/` 或 `XOOPS_VAR_PATH/tad_web/` 設定檔；相關相依僅供唯讀核對。

## 驗證

- 修改任何 `.php` 檔後，以 PHP 8.3 與 PHP 8.5 執行語法檢查，預期所有檔案均回報 `No syntax errors detected`：
  ```powershell
  Get-ChildItem -Recurse -Filter *.php | ForEach-Object { C:\Users\tad\tn\UniServerZ\core\php83\php.exe -l $_.FullName }
  Get-ChildItem -Recurse -Filter *.php | ForEach-Object { C:\Users\tad\tn\UniServerZ\core\php85\php.exe -l $_.FullName }
  ```
- 修改樣板或 CSS 後，在本機（`http://localhost/`）開啟套用此佈景的 `tad_web` 網頁，於 XOOPS 2.5.x 與 2.7.x 各載入一次，確認無 Smarty 錯誤／警告，且一般模式、側欄左右／隱藏與關站／blank 模式顯示正常。

## 瀏覽網站

需要瀏覽或操作網頁時使用 ego-browser skill。需要登入時記下 TaskSpace ID，呼叫 `handOff()` 後停下（不呼叫 `finish()`），等我回覆「已登入」或「登入完成」再接回同一個 TaskSpace。

## 修補追蹤與交接

若根目錄有 `MODULE-CHECK.md`，接手稽核或修補前先讀問題清單與最近一筆紀錄（最新在最上方），再依問題編號核對原始碼及驗證結果。「已修正但未驗證」不等於結案。追蹤檔不是開發指引，也不構成修改授權。
