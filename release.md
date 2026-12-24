# リリース手順書（別PCへのセットアップ）

この手順は、Windows PCにアプリをGitから取得し、Chromeで起動するためのものです。IDEは使いません。操作はコマンドプロンプトを中心に行います。

## 事前に用意するもの

- Git for Windows（`git` コマンド）
- Google Chrome
- このリポジトリのGit URL

Git URLはこの手順書を作成した作業フォルダーから確認できなかったため、以下の `<GIT_REPOSITORY_URL>` を実際のURLに置き換えてください。Gitが未導入の場合は、Git for Windowsをインストールしてください。インストール後、新しいコマンドプロンプトを開きます。

## 1. GitとChromeを確認する

コマンドプロンプトを開き、次を実行します。

```bat
git --version
where chrome
```

`git --version` でバージョンが表示されればGitを使えます。Chromeが `where chrome` で見つからない場合は、通常のインストール先を確認します。

- `C:\Program Files\Google\Chrome\Application\chrome.exe`
- `C:\Program Files (x86)\Google\Chrome\Application\chrome.exe`

## 2. Gitからアプリを取得する

保存先を決めてからcloneします。例ではユーザーのドキュメント内に取得します。

```bat
cd /d "%USERPROFILE%\Documents"
git clone <GIT_REPOSITORY_URL> WorkCalApp
cd /d "%USERPROFILE%\Documents\WorkCalApp"
```

`<GIT_REPOSITORY_URL>` は実際のGit URLに置き換えてください。clone先のフォルダー名を `WorkCalApp` 以外にした場合は、その名前で `cd` してください。

アプリ本体は次のファイルです。

```text
第二稿\test.html
```

設定画面は `第二稿\menu.html` です。HTMLファイルをChromeで開けば利用できます。ネット接続やIDE、ビルド作業は不要です。

## 3. デスクトップショートカットを作る

以下をメモ帳に貼り付け、アプリのルートフォルダーに `setup.bat` という名前で保存します。保存時の「ファイルの種類」は「すべてのファイル」にします。

このバッチファイルは、バッチ自身の場所から `第二稿\test.html` を探し、Chromeのアプリ表示で開くショートカットをデスクトップに作成します。Chromeの場所は標準のインストール先を順番に確認します。環境変数はWindows全体に登録せず、このバッチ実行中だけ使います。

```bat
@echo off
setlocal
set "APP_DIR=%~dp0"
set "APP_HTML=%APP_DIR%第二稿\test.html"
set "DESKTOP_DIR=%USERPROFILE%\Desktop"
if not exist "%APP_HTML%" (
  echo アプリが見つかりません: "%APP_HTML%"
  pause
  exit /b 1
)
set "CHROME_EXE=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME_EXE%" set "CHROME_EXE=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME_EXE%" (
  echo Chromeが見つかりません。Google Chromeをインストールしてください。
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -Command "$app = (Resolve-Path -LiteralPath $env:APP_HTML).Path; $uri = ([System.Uri]$app).AbsoluteUri; $desktop = [Environment]::GetFolderPath('Desktop'); $link = Join-Path $desktop '勤務実績入力.lnk'; $shell = New-Object -ComObject WScript.Shell; $sc = $shell.CreateShortcut($link); $sc.TargetPath = $env:CHROME_EXE; $sc.Arguments = '--app=' + $uri; $sc.WorkingDirectory = Split-Path -Parent $app; $sc.Description = '勤務実績入力をChromeで開く'; $sc.Save()"
if errorlevel 1 (
  echo ショートカットの作成に失敗しました。
  pause
  exit /b 1
)
echo デスクトップに「勤務実績入力」を作成しました。
echo Chromeのプロファイルに勤務データを保存します。
endlocal
pause
```

コマンドプロンプトでリポジトリのフォルダーに移動し、次を実行します。

```bat
setup.bat
```

`%USERPROFILE%\Desktop` がOneDriveなどへ移動されているPCでも、バッチはWindowsが返すデスクトップの場所を使います。ショートカットが作成されたら、デスクトップの「勤務実績入力」をダブルクリックします。

## 4. 既存データを移す

勤務履歴はブラウザーの `localStorage` に保存され、Chromeのプロファイルごとに分かれています。新しいPCでは保存データは自動で移りません。

### 元PC

1. これまでデータを使っていたブラウザーでアプリを開きます。
2. 「CSV出力」を押し、出力されたCSVファイルをUSBメモリーなどに保存します。
3. 時給と交通費の設定値を控えます。設定値はCSVに含まれません。

### 新PC

1. 上記の手順でセットアップし、Chromeのショートカットからアプリを開きます。
2. 「CSV読み込み」で元PCのCSVを選択します。
3. 設定メニューを開き、控えておいた時給と交通費を入力して保存します。

アプリは同じ日付のデータを読み込むと、その日付の登録内容を上書きします。CSVを読み込むときは、内容を確認してから実行してください。

## 5. 日常利用と更新

- 日常利用：デスクトップの「勤務実績入力」を開きます。
- 設定：アプリ画面の「設定メニュー」から変更します。
- バックアップ：定期的に「CSV出力」でCSVを別の場所にも保存します。
- Gitから更新を取得する場合：アプリを閉じて、コマンドプロンプトでリポジトリへ移動し `git pull` を実行します。

```bat
cd /d "%USERPROFILE%\Documents\WorkCalApp"
git pull
```

`git pull` はアプリのHTMLファイルを更新します。Chromeのプロファイルに保存した履歴・設定は通常そのまま残ります。更新前にCSVバックアップを取ってください。

## トラブル時

- `git` が認識されない：Git for Windowsをインストール後、新しいコマンドプロンプトを開きます。
- Chromeが見つからない：Google Chromeをインストールするか、`setup.bat` のChromeパスを実際の場所に合わせます。
- アプリが見つからない：clone先に `第二稿\test.html` があるか確認します。
- データが表示されない：元PCで使っていたブラウザーと新PCのChromeは保存領域が別です。元PCからCSVを出力し、新PCで読み込んでください。
