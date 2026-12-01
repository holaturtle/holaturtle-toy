# A.R.T.E.M.I.S. OpenCode Portable 2.0 Alpha

獨立 Windows 隨身工作站原型，不修改環境教育遊戲。2.0 為工作站版本，不代表官方引擎版本。

## 啟動
1. 下載本分支 ZIP，將本資料夾複製至隨身碟。
2. 由 https://opencode.ai/download 下載官方 Windows x64 CLI 壓縮檔，解壓後將 opencode.exe 放入 Engine/。請核對官方來源與雜湊（若有公布）。
3. 雙擊 START.cmd；選 3 確認版本，再選 1 開啟。
4. 使用 /connect 選 OpenAI 的 ChatGPT 登入方式，或 Google 的 API Key；/models 選模型。模型與費用以實際帳號為準。選 4 是 CLI 登入捷徑，若引擎不支援則使用 /connect。
5. 選 2 切換專案。建議首測只讀取無敏感資料的測試檔案。

## 設計
- XDG config/data/cache/state 指向 Profile；僅在啟動器程序及子程序生效。
- Runtime/Git/cmd 與 Runtime/Python 可自行放入可信任的可攜式工具；本版不附二進位檔。
- Workspace 是預設工作目錄；專案 Skills 可放 .opencode/skills/<name>/SKILL.md。
- 不自動下載、不自動更新、不要求管理員權限、不繞過執行原則。
- 原型不提供自動模型備援、自動同步、憑證加密或費用硬上限。

## 安全
公開儲存庫絕不可提交 Profile、API Key、OAuth 憑證或學生資料。Profile 可能含明文憑證、對話與資料庫，使用加密隨身碟；不在不可信任電腦登入。瀏覽器或作業系統仍可能留存資料。XDG 不是完整沙箱；Windows 設定隔離需實測。切勿繞過學校資訊安全政策。Git ignore 不是資料防洩漏保證。

## 驗收（尚未執行 Windows 實機）
- Windows 10/11、不同磁碟代號與含空格路徑
- 缺少引擎時顯示提示；版本檢查成功
- OpenAI / Google 連線及唯讀測試
- 確認資料庫及設定位置、重新啟動後可讀取
- 確認主機是否殘留憑證、快取及瀏覽器登入
- 確認退出後無執行中程序再拔除 USB

官方文件：https://opencode.ai/docs/providers/ 、https://opencode.ai/docs/cli/providers/
