# Guest2-Repeater 初心者向けセットアップガイド

## 📖 このガイドについて

このガイドは、ラズパイを初めて使う方でも簡単にセットアップできるように作成しました。
**コピー&ペーストで実行できるコマンド**を順番に説明します。

---

## 📋 まず最初に

### このプログラムは何をするの？

院内フリーWi-Fiに自動的に接続し続けるプログラムです。

- ✅ インターネット接続を5分ごとに確認
- ✅ 切れたら自動で再接続
- ✅ 認証ページのボタンを自動クリック
- ✅ GUIで状態を表示

### 必要なもの

- **Raspberry Pi** (3B以上推奨)
- **Raspbian（ラズビアン）** / **Raspberry Pi OS** がインストール済み
- **インターネット接続**

**重要**: このプログラムはRaspbian（Raspberry Pi OS）専用です。他のOSでは動作しません。

---

## 🚀 セットアップ手順（10分で完了）

### ステップ1: ファイルをラズパイにコピー

#### 方法A: GitHubから直接ダウンロード（推奨・簡単）

```bash
# ターミナルを開く
# 作業用ディレクトリを作成（任意）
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

**例**:
```bash
curl -O https://raw.githubusercontent.com/username/guest2-repeater/main/start.sh
chmod +x start.sh
./start.sh
```

#### 方法B: USBメモリを使用

```bash
# USBメモリをラズパイに接続
# デスクトップでフォルダを開く

# フォルダをホームにコピー
cp -r /media/pi/USB名/2025.10.07_Wi-Fi中継器 ~/
```

#### 方法C: ネットワーク経由（Windowsから）

```powershell
# PowerShellで実行
scp -r "F:\2025.10.07_Wi-Fi中継器" pi@ラズパイのIP:/home/pi/
```

**ラズパイのIPを確認する方法**:
- デスクトップで右上のWi-Fiアイコンをクリック
- または `hostname -I` コマンドで確認

### ステップ2: ターミナルを開く

デスクトップで右クリック → 「ターミナル」を選択

### ステップ3: フォルダに移動

```bash
cd ~/2025.10.07_Wi-Fi中継器
```

### ステップ4: インストール

```bash
chmod +x install.sh
./install.sh
```

**実行時間**: 約5-15分（初回のみ）

**途中で聞かれる質問**:
```
パスワードなしでsudoを実行できるように設定しますか？ (y/n)
```
→ **`y` と入力して Enter** （推奨）

これで必要なソフトウェアが全てインストールされます。

---

## ▶️ 使い方

### 起動

```bash
cd ~/2025.10.07_Wi-Fi中継器
./start.sh
```

**GUIが表示されれば成功です！**

### 終了

ウィンドウの × ボタンをクリックするか、Ctrl+C を押します。

### 2回目以降の起動

```bash
./start.sh
```

毎回このコマンドを実行するだけです。

---

## 📱 GUI画面の見方

起動すると以下のような画面が表示されます：

```
┌────────────────────────────────────┐
│ [日時] 2024-01-01 12:00:00        │
│ [接続] インターネット接続 あり    │
│ [処理] 待機中...                  │
│                                   │
│ ┌──────────┐ ┌──────────┐       │
│ │ 再接続  │ │ PC再起動 │        │
│ └──────────┘ └──────────┘       │
│                                   │
│ ログ表示エリア                    │
└────────────────────────────────────┘
```

### 各表示の意味

- **[日時]**: 現在の日時
- **[接続]**: インターネット接続状態
  - あり = 接続中
  - なし = 切断中
- **[処理]**: 現在の処理内容
- **再接続ボタン**: 手動で再接続を実行
- **PC再起動ボタン**: ラズパイを再起動

### 自動処理

プログラムは自動的に以下を実行します：

1. **5分ごと**: インターネット接続を確認
2. **切れた場合**: 自動で再接続を試みる（最大3回）
3. **12時間ごと**: ブラウザを再起動（メモリ節約）

---

## ⚙️ 設定変更（任意）

接続確認の間隔などを変更できます。

```bash
nano config.py
```

### よく変更する項目

```python
# 接続確認の間隔（デフォルト: 5分）
INTERVAL_ALIVE = 5 * 60  # 10分に変更する場合: 10 * 60

# Webドライバー更新の間隔（デフォルト: 12時間）
INTERVAL_WEBDRIVER = 12 * 3600  # 24時間に変更: 24 * 3600
```

変更後は Ctrl+O → Enter → Ctrl+X で保存して終了

---

## 🖥️ ヘッドレス環境（画面なし）で使用する場合

Raspbian（ラズビアン）に画面がない場合：

### VNCサーバーをインストール

```bash
sudo apt-get install tightvncserver
tightvncserver
```

VNCパスワードを設定します。

### Windowsから接続

1. VNC Viewerをインストール
2. `ラズパイのIP:5901` で接続
3. 画面経由でプログラムを起動

---

## 🔄 自動起動（Raspbian起動時に自動実行）

Raspbian（ラズビアン）を起動すると自動でプログラムが起動するように設定：

### 簡単な方法（推奨）

```bash
# プロジェクトディレクトリに移動
cd ~/FREE_Wi-Fi中継器コピー

# 実行権限を付与
chmod +x install_autostart.sh

# 自動起動を設定
./install_autostart.sh
```

スクリプトが自動的に以下を実行します：
- プロジェクトディレクトリの検出
- サービスファイルの作成
- 自動起動の有効化
- すぐに起動するか確認

### 確認

```bash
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

---

## ⚠️ トラブルシューティング

### エラー1: chromedriverが見つからない

```bash
# 確認
which chromedriver

# 解決方法
sudo ln -s /usr/lib/chromium-browser/chromedriver /usr/bin/chromedriver
```

### エラー2: GUIが表示されない

```bash
# DISPLAY環境変数を設定
export DISPLAY=:0

# 再度起動
./start.sh
```

### エラー3: メモリ不足（Pi 3B）

```bash
# config.pyを編集
nano config.py

# 以下を変更
ENABLE_TRACEMALLOC_LOG = False  # メモリ追跡を無効化
ENABLE_DEBUG_LOG = False         # デバッグログを無効化
```

### エラー4: sudo権限エラー

```bash
# sudo権限を再設定
sudo visudo -f /etc/sudoers.d/guest2-repeater

# 以下を追加
pi ALL=(ALL) NOPASSWD: /usr/sbin/rfkill, /usr/sbin/reboot
```

Ctrl+O → Enter → Ctrl+X で保存

---

## 📊 状態確認コマンド

### 接続状態を確認

```bash
ping -c 3 google.com
```

応答があれば接続OK

### プログラムが動いているか確認

```bash
ps aux | grep main.py
```

プロセスが表示されれば動作中

### Wi-Fi接続状態を確認

```bash
sudo rfkill list
```

---

## 🔧 よくある質問

### Q: プログラムはどこで動いているの？

**A**: バックグラウンドで動いています。GUIが表示されていれば動作中です。

### Q: 接続が切れたらどうなるの？

**A**: 自動で再接続を試みます。最大3回までリトライします。

### Q: 設定を変更したらどうすればいい？

**A**: プログラムを再起動してください（終了して再度起動）。

### Q: ラズパイを再起動してもいいの？

**A**: はい。自動起動を設定していれば、再起動後に自動でプログラムが起動します。

### Q: 他のWi-Fiネットワークに対応したい

**A**: `config.py`の`TEST_PAGE_URL`と`TEST_PAGE_CURRENT_URL`を変更してください。

---

## 📚 関連ドキュメント

- `README.md` - プロジェクト概要
- `SETUP_RASPBERRYPI.md` - 詳細なセットアップガイド
- `MAIN_CODE_GUIDE.md` - コード解説（上級者向け）

---

## ✅ チェックリスト

セットアップが完了したら：

- [ ] ファイルをラズパイにコピーした
- [ ] `./install.sh` を実行した
- [ ] sudo権限を設定した（yを選択）
- [ ] `./start.sh` で起動できた
- [ ] GUIが表示される
- [ ] 再接続ボタンが動作する
- [ ] 自動起動を設定した（任意）

---

## 🆘 サポート

問題が解決しない場合：

1. ログを確認（GUI画面のログ表示エリア）
2. 設定を確認（`config.py`）
3. システムログを確認（`journalctl -xe`）
4. Wi-Fi接続を確認

---

## 🎉 完了！

これで院内フリーWi-Fiの自動接続システムが完成しました。
24時間自動で接続を維持します。

**お疲れさまでした！**

---

## 📝 変更履歴

- v1.0: 初版リリース
- v1.1: Raspberry Pi対応
- v1.2: 初心者向けドキュメント追加

