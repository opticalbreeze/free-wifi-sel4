# GitHubへのプッシュ手順

このガイドでは、変更をGitHubリポジトリ `https://github.com/opticalbreeze/FREE_Wifi` にプッシュする手順を説明します。

## 前提条件

- Gitがインストールされていること
- GitHubアカウントにログインしていること
- リポジトリへの書き込み権限があること

## 手順

### 1. ディレクトリに移動

```bash
cd "E:\FREE_Wi-Fi中継器コピー"
```

### 2. Gitリポジトリの初期化（初回のみ）

```bash
git init
```

### 3. 所有権の問題を解決（必要に応じて）

```bash
git config --global --add safe.directory 'E:/FREE_Wi-Fi中継器コピー'
```

### 4. リモートリポジトリを設定

```bash
git remote add origin https://github.com/opticalbreeze/FREE_Wifi.git
```

既にリモートが設定されている場合は、以下で確認・更新できます：

```bash
# 確認
git remote -v

# 更新（既存の場合）
git remote set-url origin https://github.com/opticalbreeze/FREE_Wifi.git
```

### 5. ファイルをステージング

```bash
git add .
```

### 6. コミット

```bash
git commit -m "Raspbian専用に変更、GitHubからダウンロード手順を追加"
```

### 7. ブランチ名をmainに設定

```bash
git branch -M main
```

### 8. GitHubにプッシュ

```bash
git push -u origin main
```

初回のプッシュ時、認証情報の入力が求められる場合があります。

## 認証エラーが発生した場合

### 方法A: Personal Access Tokenを使用

1. GitHubでPersonal Access Tokenを作成
   - Settings → Developer settings → Personal access tokens → Tokens (classic)
   - `repo`権限を付与
2. プッシュ時にユーザー名とトークンを入力

### 方法B: GitHub CLIを使用

```bash
# GitHub CLIでログイン
gh auth login

# その後、通常通りプッシュ
git push -u origin main
```

### 方法C: SSH鍵を使用

```bash
# リモートURLをSSHに変更
git remote set-url origin git@github.com:opticalbreeze/FREE_Wifi.git

# プッシュ
git push -u origin main
```

## 2回目以降のプッシュ

変更を加えた後：

```bash
git add .
git commit -m "変更内容の説明"
git push
```

## トラブルシューティング

### エラー: "dubious ownership"

```bash
git config --global --add safe.directory 'E:/FREE_Wi-Fi中継器コピー'
```

### エラー: "remote origin already exists"

```bash
git remote remove origin
git remote add origin https://github.com/opticalbreeze/FREE_Wifi.git
```

### エラー: "authentication failed"

- Personal Access Tokenを確認
- GitHub CLIで再ログイン: `gh auth login`

