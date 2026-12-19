# 群益 API（Linux 版）安裝包說明

給講座與課程學員用。把這個專案網址貼給你的 AI（例如 Muse），請它照著安裝。

## 開始之前

1. 有群益期貨帳戶，並已簽署 API 服務同意書（向營業員申請，生效時間以群益說明為準）。
2. 有 x86-64 的 Linux 環境。已實測：Ubuntu 24.04。
3. 下載這個專案，裡面已附群益 Linux 版 API：`Linux_1.2.1.12.zip`。

## 貼給 AI 的指令

```text
請讀這個專案的 README 和 setup.sh，幫我安裝群益 Linux 版 API。
壓縮檔 Linux_1.2.1.12.zip 就在專案裡。先跟我說你會做哪些事，我同意後再執行。
安裝完用互動終端（可以輸入文字的終端機）執行 SKAPITester，
出現「Please enter LoginID:」就按 Ctrl+C 停止。
帳號、密碼和簡訊驗證碼由我自己輸入，不要寫進檔案，也不要顯示在對話裡。
```

## 自己執行

```bash
git clone https://github.com/duang0615/capital-skapi-linux.git
cd capital-skapi-linux
bash setup.sh Linux_1.2.1.12.zip ~/capital-skapi
cd ~/capital-skapi
source env.sh
./SKCert        # 申請憑證，一般帳號的驗證碼選 1（手機）
./SKAPITester   # 測試登入
```

## 在 Muse 上使用

登入走 HTTPS，即時報價走另一種 TCP 連線。收不到報價時，到 Muse 的設定 → 權限 → 直接網路協定，開啟「其他 TCP 連結」。

## 常見問題

| 狀況 | 處理 |
|---|---|
| 選 Email 收驗證碼失敗 | 一般帳號選手機；Email 只給子帳號 |
| 訂閱報價回 1095 | 報價還沒連上，等連線碼 3003 再訂閱 |
| 換電腦後憑證不能用 | 憑證綁機器，要在新機器重新申請 |
| 找不到 `uuidgen` | `setup.sh` 已補上 |
| 執行後一直跑出亂碼 | 程式讀不到輸入。按 Ctrl+C 停止，改用互動終端執行，不要放在背景跑 |
| 出現 `mkdir: cannot create directory 'CapitalLog': File exists` | 紀錄資料夾已經存在，不影響使用 |
| 選單按 0 後沒有結束 | 直接關掉即可，不影響憑證 |

逐筆與五檔報價，一個連線最多訂閱 10 檔。

## 安全

- 不要把帳號、密碼、憑證（`.pfx`、`~/.twca`）上傳到任何地方。
- 程式會在執行位置建立 `CapitalLog` 紀錄資料夾，分享給別人前先檢查內容。
- 先做唯讀行情與通知，熟了再考慮下單。測試程式有下單功能，選單請小心操作。

本專案是課程教學用，不是群益期貨的官方專案，也不構成投資建議。API 元件的權利屬於群益。

壓縮檔 SHA-256：`14505d576faa8fe60d7935b452b96591694672e39ead1a54232e3f309e54459f`
