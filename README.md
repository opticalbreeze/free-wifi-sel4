# Guest2-Repeater - 院内フリーWi-Fi中継器

院内フリーWi-Fi(INT_guest2)の認証を自動化し、常時接続を維持するプログラムです。

## 🎯 初心者の方へ

**まず最初に**: 📘 **[BEGINNER_GUIDE.md](BEGINNER_GUIDE.md)** を読んでください

初心者向けの完全なセットアップガイドです。コピー&ペーストで実行できるコマンドを順番に説明しています。

---

## 📋 概要

このプログラムは以下の機能を提供します：

- インターネット接続状態の自動監視（5分間隔）
- 接続断時の自動再接続
- キャプティブポータル（認証ページ）の自動処理
- Webドライバーの自動更新（12時間間隔）
- GUI（tkinter）での状態表示

## 🛠️ 必要な環境

- **Raspbian（ラズビアン）** / **Raspberry Pi OS** 専用
- Python 3
- Chromium ブラウザ
- Chromedriver
- tkinter (GUI表示用)
- **sudo権限** (Wi-Fi制御と再起動コマンド用)

**注意**: このプログラムはRaspbian（Raspberry Pi OS）専用です。他のOSでは動作しません。

## 📦 インストール

### 🎯 初心者の方

**📘 [BEGINNER_GUIDE.md](BEGINNER_GUIDE.md)** - 完全な初心者向けガイド（おすすめ）

### 技術的な詳細が必要な方

**📗 [SETUP_RASPBERRYPI.md](SETUP_RASPBERRYPI.md)** - 詳細なセットアップガイド

### 1. インストールスクリプトを実行

```bash
chmod +x install.sh
./install.sh
```

このスクリプトは以下を自動的にインストールします：
- システムパッケージの更新
- Chromiumとchromedriver
- Python3の依存パッケージ（selenium, requests）
- **sudo権限の設定（パスワードなし実行の設定）**

**重要**: インストール時にsudoパスワードなしで実行できるように設定するか選択できます。
安全のため、必要最小限のコマンドのみに限定されています。

### 2. 手動インストール（必要に応じて）

```bash
# 必要なパッケージをインストール
sudo apt-get update
sudo apt-get install python3 python3-pip python3-tk chromium-browser chromium-chromedriver

# Pythonパッケージをインストール
pip3 install selenium requests
```

## 🚀 使用方法

### GitHubから直接起動（クイックスタート）

GitHubから`start.sh`をダウンロードして実行する場合：

```bash
# カレントディレクトリにstart.shをダウンロード
curl -O https://raw.githubusercontent.com/YOUR_USERNAME/YOUR_REPOSITORY/main/start.sh

# または wget を使用する場合
# wget https://raw.githubusercontent.com/YOUR_USERNAME/YOUR_REPOSITORY/main/start.sh

# 実行権限を付与
chmod +x start.sh

# 実行
./start.sh
```

**注意**: `YOUR_USERNAME`と`YOUR_REPOSITORY`を実際のGitHubリポジトリ情報に置き換えてください。

### 通常の起動

プロジェクト全体をダウンロードしている場合：

```bash
./start.sh
```

または

```bash
python3 main.py
```

### アプリケーション機能

- **再接続ボタン**: 手動で再接続処理を実行
- **PC再起動ボタン**: Raspbian（ラズビアン）を再起動

### 自動処理

- インターネット接続確認: 5分間隔
- 切断検出時の自動再接続: 最大3回までリトライ
- Webドライバー更新: 12時間間隔

## ⚙️ 設定変更

`config.py`を編集して設定を変更できます：

```python
# ログ設定
ENABLE_DEBUG_LOG = True          # デバッグログ
ENABLE_TRACEMALLOC_LOG = False   # メモリ使用量
MAX_LINES_LOG = 1000             # ログ表示行数

# タイマー設定（秒）
INTERVAL_ALIVE = 5 * 60          # 接続確認周期
INTERVAL_WEBDRIVER = 12 * 3600   # Webドライバー更新周期
```

## 🔧 トラブルシューティング

### chromedriverが見つからない場合

```bash
# chromedriverのパスを確認
which chromedriver

# シンボリックリンクを作成（必要に応じて）
sudo ln -s /usr/lib/chromium-browser/chromedriver /usr/bin/chromedriver
```

### Webドライバーの更新

```bash
./update_webdriver.sh
```

### 権限エラーが発生する場合

```bash
# スクリプトに実行権限を付与
chmod +x start.sh
chmod +x update_webdriver.sh

# sudo権限の確認
sudo -v

# 手動でsudo権限を設定する場合
sudo visudo -f /etc/sudoers.d/guest2-repeater
# 以下の行を追加：
# your_username ALL=(ALL) NOPASSWD: /usr/sbin/rfkill, /usr/sbin/reboot
```

### Raspbian（ラズビアン）での追加設定

```bash
# システムパッケージのアップデート
sudo apt-get update && sudo apt-get upgrade

# デスクトップ環境がない場合（ヘッドレス使用時）
# VNCやSSH X forwardingを使用
export DISPLAY=:0
```

### GUIが表示されない場合

```bash
# DISPLAY環境変数を確認
echo $DISPLAY

# VNCやリモートデスクトップを使用している場合は設定が必要
export DISPLAY=:0
```

## 📁 ファイル構成

```
.
├── main.py                      # メインプログラム（初心者向けコメント付き）
├── config.py                    # 設定ファイル
├── lib_utils.py                 # ユーティリティ関数
├── start.sh                     # 起動スクリプト
├── install.sh                   # インストールスクリプト
├── update_webdriver.sh          # Webドライバー更新スクリプト
├── install_autostart.sh         # 自動起動設定スクリプト
├── uninstall_autostart.sh       # 自動起動解除スクリプト
├── guest2-repeater.service      # systemdサービスファイル
├── README.md                    # このファイル（概要）
├── BEGINNER_GUIDE.md            # 🎯 初心者向け完全ガイド（おすすめ）
├── SETUP_RASPBERRYPI.md         # 詳細なセットアップガイド
├── RASPBERRYPI_REQUIREMENTS.md  # 実行要件
├── MAIN_CODE_GUIDE.md           # main.pyコード解説
└── CHANGES.md                   # 変更履歴
```

## 🔒 セキュリティに関する注意

このプログラムは以下の設定により、セキュリティリスクが生じる可能性があります：

- `--ignore-ssl-errors`: SSL証明書エラーを無視
- `--ignore-certificate-errors`: 証明書エラーを無視

これらはキャプティブポータルでの認証処理に必要な場合があるため設定されていますが、一般的なブラウジングでは推奨されません。

## 📝 ログ

アプリケーションのログはGUI画面に表示されます。最大1000行まで表示され、それ以上のログは自動的に古いものから削除されます。

## ⚠️ 注意事項

- このプログラムは院内フリーWi-Fi接続のために設計されています
- 接続が3回失敗した場合は手動確認が必要です
- PC再起動ボタンはsudo rebootを実行します（sudo権限が必要、Raspbian専用）

## 📄 ライセンス

このプロジェクトは院内Wi-Fi中継システム用に作成されています。

## 🤝 サポート

問題が発生した場合：
1. `config.py`の設定を確認
2. chromedriverのパスを確認
3. Wi-Fi接続状態を確認
4. ログを確認（デバッグモード有効時）



