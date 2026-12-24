# デスクトップショートカット作成手順

## 作成したショートカット

- 名前：`勤務実績入力.url`
- 保存先：デスクトップ（このPCでは `C:\Users\tormb\OneDrive\Desktop`）
- 開くファイル：`C:\Users\tormb\WorkCalApp\第二稿\test.html`
- 方式：Windows のインターネットショートカット（`.url`）

このショートカットはローカルのHTMLファイルを既定のブラウザーで開きます。アプリの利用にインターネット接続は必要ありません。

## 同じショートカットを作る方法

1. メモ帳を開き、次の2行を入力します。

   ```ini
   [InternetShortcut]
   URL=file:///C:/Users/tormb/WorkCalApp/第二稿/test.html
   ```

2. 「名前を付けて保存」を選びます。
3. 保存先にデスクトップを指定します。
4. ファイル名を `勤務実績入力.url` と入力します。
5. 「ファイルの種類」を「すべてのファイル」にして保存します。
6. デスクトップの「勤務実績入力」をダブルクリックして開きます。

## 別のPCや保存場所で使う場合

上の `URL=` のパスを、`第二稿\test.html` の実際の保存場所に合わせて変更してください。URLではフォルダー区切りに `/` を使い、ドライブ名の後ろを `file:///` から書きます。

例：`C:\Apps\WorkCalApp\第二稿\test.html` の場合

```ini
URL=file:///C:/Apps/WorkCalApp/第二稿/test.html
```

## PowerShellで作成する場合

PowerShellを開いて次を実行すると、現在のユーザーのデスクトップに作成できます。

```powershell
$desktop = [Environment]::GetFolderPath('Desktop')
$content = "[InternetShortcut]`r`nURL=file:///C:/Users/tormb/WorkCalApp/第二稿/test.html`r`n"
Set-Content -LiteralPath (Join-Path $desktop '勤務実績入力.url') -Value $content -Encoding ASCII
```
