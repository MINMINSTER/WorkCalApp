# リリース手順書（別PCへのセットアップ）

この手順は、Windows PCにアプリをGitから取得し、Chromeで起動するためのものです。IDEやビルド作業は不要です。

## 事前に用意するもの

- Git for Windows
- Google Chrome
- Git URL: [https://github.com/MINMINSTER/First.git](https://github.com/MINMINSTER/First.git)

## 1. GitとChromeを確認する

コマンドプロンプトを開き、次を実行します。

```bat
git --version
```

バージョンが表示されればGitを使えます。Gitが未導入の場合はGit for Windowsをインストールし、新しいコマンドプロンプトを開いてください。

## 2. Gitからアプリを取得する

例としてユーザーのドキュメントに取得します。

```bat
cd /d "%USERPROFILE%\Documents"
git clone https://github.com/MINMINSTER/First.git WorkCalApp
cd /d "%USERPROFILE%\Documents\WorkCalApp"
```

アプリ本体は `First\test.html`、設定画面は `First\menu.html` です。

## 3. Chromeプロファイルを選んでショートカットを作る

リポジトリ内の `release\setup.bat` をメモ帳で開き、必要なら次の設定を変更して保存します。

```bat
set "CHROME_PROFILE=Default"
```

プロファイル名はChromeで `chrome://version` を開き、「プロフィール パス」に表示される末尾のフォルダー名です。通常の最初のプロファイルは `Default`、追加プロファイルは `Profile 1`、`Profile 2` などです。たとえば「プロフィール パス」が `...\User Data\Profile 1` なら、次のように指定します。

```bat
set "CHROME_PROFILE=Profile 1"
```

`release\setup.bat` をダブルクリックします。デスクトップに「WorkCalApp」ショートカットが作られ、指定したプロファイルを使ってアプリが開きます。プロファイルの変更はショートカットを作る前に行ってください。異なるプロファイルを使うと、アプリの履歴や設定も別々に保存されます。

## 4. 既存データを移す

勤務履歴と設定はChromeのプロファイルごとに保存され、新しいPCへ自動では移りません。

### 元PC

1. これまでデータを使っていたプロファイルでアプリを開きます。
2. 「CSV出力」でCSVを保存します。
3. 時給と交通費の設定値を控えます。設定値はCSVに含まれません。

### 新PC

1. 上記の手順で同じ用途のChromeプロファイルを指定してショートカットを作ります。
2. アプリの「CSV読み込み」で元PCのCSVを選択します。
3. 設定メニューで時給と交通費を入力して保存します。

同じ日付のデータを読み込むと、その日付の登録内容が上書きされます。読み込み前にCSVの内容を確認してください。

## 5. 日常利用と更新

- 日常利用：デスクトップの「WorkCalApp」を開きます。
- 設定：アプリ画面の「設定メニュー」から変更します。
- バックアップ：「CSV出力」で定期的にCSVを保存します。
- 更新：アプリを閉じ、コマンドプロンプトでリポジトリへ移動して `git pull` を実行します。

```bat
cd /d "%USERPROFILE%\Documents\WorkCalApp"
git pull
```

更新前にCSVバックアップを取ってください。HTMLの更新後もChromeプロファイルに保存したデータは通常そのまま残ります。

## トラブル時

- `git` が認識されない：Git for Windowsをインストール後、新しいコマンドプロンプトを開きます。
- Chromeが見つからない：Google Chromeをインストールするか、`release\setup.bat` 内のChromeパスを実際の場所に合わせます。
- アプリが見つからない：リポジトリ直下に `First\test.html` があることを確認します。フォルダー名を変更した場合は、バッチ内の `APP_FOLDER` も合わせます。
- 指定したプロファイルが開かない：`chrome://version` の「プロフィール パス」の末尾と `CHROME_PROFILE` が一致するか確認します。
- データが表示されない：別のChromeプロファイルで開いている可能性があります。ショートカットの `CHROME_PROFILE` を確認してください。

