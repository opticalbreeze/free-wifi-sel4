# Raspbian（ラズビアン）専用セットアップガイド

このドキュメントは、Guest2-RepeaterをRaspbian（Raspberry Pi OS）でセットアップ・実行するための詳細なガイドです。

**重要**: このプログラムはRaspbian（Raspberry Pi OS）専用です。他のOSでは動作しません。

## 📋 前提条件

- Raspberry Pi 4B以上（推奨）
- Raspbian（Raspberry Pi OS）(64-bit推奨) がインストール済み
- インターネット接続
- sudo権限を持つユーザー

## 🚀 セットアップ手順

### 1. システムの準備

```bash
# システムのアップデート
sudo apt-get update
sudo apt-get upgrade

# 日本時間に設定（必要に応じて）
sudo timedatectl set-timezone Asia/Tokyo
```

### 2. プロジェクトの配置

#### 方法A: GitHubから直接ダウンロード（推奨）

```bash
# 作業用ディレクトリを作成
mkdir -p ~/guest2-repeater
cd ~/guest2-repeater

# GitHubからstart.shをダウンロード
curl -O https://raw.githubusercontent.com/YOUR_USERNAME/YOUR_REPOSITORY/main/start.sh

# または wget を使用する場合
# wget https://raw.githubusercontent.com/YOUR_USERNAME/YOUR_REPOSITORY/main/start.sh

# 実行権限を付与
chmod +x start.sh

# 実行（初回は自動でインストールも実行されます）
./start.sh
```

**注意**: `YOUR_USERNAME`と`YOUR_REPOSITORY`を実際のGitHubリポジトリ情報に置き換えてください。

#### 方法B: プロジェクト全体をダウンロード

```bash
# Gitを使用してクローンする場合
git clone https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
cd YOUR_REPOSITORY

# または、ZIPファイルをダウンロードして展開する場合
# wget https://github.com/YOUR_USERNAME/YOUR_REPOSITORY/archive/refs/heads/main.zip
# unzip main.zip
# cd YOUR_REPOSITORY-main

# 実行権限の付与
chmod +x install.sh start.sh update_webdriver.sh
```

#### 方法C: 既存のプロジェクトディレクトリを使用

```bash
# プロジェクトディレクトリに移動
cd /path/to/2025.10.07_Wi-Fi中継器

# 実行権限の付与
chmod +x install.sh start.sh update_webdriver.sh
```

### 3. インストール

```bash
./install.sh
```

インストール中に以下の質問が表示されます：

**sudo権限の設定について**
- `y` を選択: パスワードなしで必要なコマンドを実行可能に
- `n` を選択: 実行時にパスワード入力が必要

**推奨**: `y` を選択してください（ヘッドレス運用に便利）

## ⚙️ 設定のカスタマイズ

### config.py の編集

```bash
nano config.py
```

主な設定項目：

```python
# ログ設定
ENABLE_DEBUG_LOG = True          # デバッグログ
MAX_LINES_LOG = 1000             # ログ表示行数

# タイマー設定
INTERVAL_ALIVE = 5 * 60          # 接続確認周期（5分）
INTERVAL_WEBDRIVER = 12 * 3600   # Webドライバー更新周期（12時間）

# テストページURL
TEST_PAGE_URL = "http://example.com"
TEST_PAGE_CURRENT_URL = "https://example.com/"
```

## 🖥️ 使用方法

### デスクトップ環境での起動

```bash
./start.sh
```

### ヘッドレス環境での起動

SSHから実行する場合：

```bash
# DISPLAY環境変数の設定
export DISPLAY=:0

# 起動
./start.sh
```

VNC経由でGUIを表示する場合：

```bash
# VNCサーバーの起動（あらかじめインストール済み）
# 次に、VNCクライアントで接続して実行
./start.sh
```

## 🔧 トラブルシューティング

### chromedriverが見つからない

```bash
# chromedriverの場所を確認
which chromedriver
ls -la /usr/bin/chromedriver
ls -la /usr/lib/chromium-browser/chromedriver

# シンボリックリンクを作成
sudo ln -s /usr/lib/chromium-browser/chromedriver /usr/bin/chromedriver
```

### sudo権限エラー

```bash
# sudo権限の確認
sudo -v

# 手動でsudo権限を設定
sudo visudo -f /etc/sudoers.d/guest2-repeater
```

以下の行を追加：
```
your_username ALL=(ALL) NOPASSWD: /usr/sbin/rfkill, /usr/sbin/reboot
```

### GUIが表示されない

```bash
# DISPLAY環境変数を確認
echo $DISPLAY

# 設定（必要に応じて）
export DISPLAY=:0

# フォントの問題の場合
# フォントが自動的にフォールバックされます
```

### Wi-Fi制御が動作しない

```bash
# rfkillコマンドの確認
which rfkill
sudo rfkill list

# 手動でテスト
sudo rfkill block wifi
sudo rfkill unblock wifi
```

### Pythonモジュールのエラー

```bash
# 必要なモジュールを再インストール
pip3 install --upgrade selenium requests

# tkinterがインストールされているか確認
python3 -m tkinter
```

## 🔄 自動起動の設定

### 簡単な方法（推奨）

自動起動設定スクリプトを使用：

```bash
# 実行権限を付与
chmod +x install_autostart.sh

# 自動起動を設定
./install_autostart.sh
```

このスクリプトは以下を自動的に実行します：
- プロジェクトディレクトリの自動検出
- サービスファイルの作成と配置
- systemdサービスの有効化
- すぐに起動するか確認

### 手動で設定する場合

```bash
# サービスファイルを作成
sudo nano /etc/systemd/system/guest2-repeater.service
```

以下の内容を追加（パスを実際のパスに置き換えてください）：

```ini
[Unit]
Description=Guest2-Repeater Wi-Fi Repeater for Raspbian
After=network.target network-online.target
Wants=network-online.target

[Service]
Type=simple
User=pi
Group=pi
WorkingDirectory=/home/pi/FREE_Wi-Fi中継器コピー
Environment="DISPLAY=:0"
Environment="XAUTHORITY=/home/pi/.Xauthority"
ExecStartPre=/bin/sleep 10
ExecStart=/bin/bash /home/pi/FREE_Wi-Fi中継器コピー/start.sh
Restart=always
RestartSec=10
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=graphical.target
```

サービスを有効化：

```bash
# サービスの有効化
sudo systemctl daemon-reload
sudo systemctl enable guest2-repeater.service
sudo systemctl start guest2-repeater.service

# 状態確認
sudo systemctl status guest2-repeater.service

# ログ確認
journalctl -u guest2-repeater.service -f
```

### 自動起動を解除する場合

```bash
# 実行権限を付与
chmod +x uninstall_autostart.sh

# 自動起動を解除
./uninstall_autostart.sh
```

または手動で：

```bash
sudo systemctl stop guest2-repeater.service
sudo systemctl disable guest2-repeater.service
sudo rm /etc/systemd/system/guest2-repeater.service
sudo systemctl daemon-reload
```

## 📊 リソース使用状況

### メモリ使用量

- 基本: 約150-200MB
- Selenium使用時: 約300-500MB

### CPU使用率

- 待機中: 1-3%
- 再接続処理中: 50-100%（一時的）

## 🎯 最適化のヒント

1. **メモリが少ない場合**
   - `ENABLE_TRACEMALLOC_LOG = False` に設定
   - ヘッドレスモードの使用を推奨

2. **CPUが弱い場合**
   - `INTERVAL_ALIVE` を長めに設定（例: 10分）
   - `INTERVAL_WEBDRIVER` を長めに設定（例: 24時間）

3. **ディスク容量が少ない場合**
   - ログの最大行数を減らす
   - 不要なログファイルを削除

## 📝 ログの確認

```bash
# アプリケーション内でログを確認
# GUI画面のログエリアを参照

# デバッグモードで起動
# config.py で ENABLE_STDOUT_LOG = True に設定
python3 main.py
```

## 🔒 セキュリティの注意事項

1. **sudo権限**: 必要最小限のコマンドのみに限定
2. **パスワード**: sudo設定でパスワードなし実行を許可する場合は注意
3. **ネットワーク**: 院内Wi-Fiに接続する際は適切な認証情報を使用

## 🆘 サポート

問題が発生した場合：

1. Raspbian（Raspberry Pi OS）で実行していることを確認
2. `config.py` の設定を確認
3. ログを確認（デバッグモード有効時）
4. システムログを確認：`journalctl -xe`
5. Webブラウザで手動接続をテスト

## 📚 関連ドキュメント

- [README.md](README.md) - プロジェクトの概要
- [CHANGES.md](CHANGES.md) - 変更履歴
- [config.py](config.py) - 設定ファイルの詳細

