# XOOPS 模組修補追蹤（歸檔紀錄）

### 2026-12-07 16:58｜完成使用者確認項目（MC-011、MC-012、MC-013）

- 新發現：無
- 已修正：MC-011、MC-012、MC-013（變更檔案：`theme_config.php`、`config.php`、`theme.tpl`、`theme.html`、`README`、`theme.ini`）
- 已驗證：MC-011、MC-012、MC-013（PHP 8.3／8.4／8.5 全 `.php` 檔 lint 通過；PHP 8.5 `E_ALL` + Smarty 4.5.8 於 `_IS_EZCLASS=true` 渲染兩樣板確認無 UA 腳本且 0 警告）
- 重新開啟：無
- 未執行的驗證與原因：MC-007、MC-009 仍待於本機瀏覽器開啟 `http://localhost/` 套用此佈景之 `tad_web` 頁面實測視覺版面與鍵盤焦點
- 建議接手順序：於本機瀏覽器開啟 `tad_web` 頁面驗證一般／關站／blank／側欄模式與鍵盤操作後，即可結案 MC-007 與 MC-009

### 2026-12-07 16:55｜for_tad_web_theme_2 全面稽核（PHP／Smarty／CSS／JS／資安／BS5／無障礙 AAA）

- 新發現：MC-001～MC-013
- 已修正：MC-001～MC-010（變更檔案：`theme_autorun.php`、`config.php`、`theme_config.php`、`language/tchinese_utf8/main.php`、`language/english/main.php`、`theme.tpl`、`theme.html`、`css/style.css`；完整保留使用者既有 `.gitignore` 與 `|replace:` 變更）
- 已驗證：MC-001～MC-006、MC-008、MC-010（PHP 8.3.36／8.4.27／8.5.12 全部 `.php` 檔 `php -l` 通過；PHP 8.5 `E_ALL` 直接存取與防禦性執行測試通過；PHP 8.5 `E_ALL` + Smarty 4.5.8 編譯與 6 種情境渲染測試 0 警告且 XSS 跳脫通過）
- 重新開啟：無
- 未執行的驗證與原因：未於本機瀏覽器開啟 `http://localhost/` 實際套用此佈景之 `tad_web` 頁面檢視視覺版面、鍵盤焦點流與 jQuery 4.0 互動；Smarty 3 與 Smarty 5 本機未安裝故僅靜態檢查；本佈景無資料表與 SQL 查詢故略過 MySQL 檢查
- 建議接手順序：1) 請使用者確認 MC-011（AAA 預設配色）、MC-012（UA 追蹤碼）與 MC-013（README 升版）；2) 於本機瀏覽器開啟套用 `for_tad_web_theme_2` 的 `tad_web` 頁面，驗證一般／關站／blank／側欄左右隱藏模式與鍵盤操作後結案 MC-007、MC-009
