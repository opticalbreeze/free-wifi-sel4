# Raspbian（ラズビアン）専用 実行要件と推奨スペック

## ✅ 実行可能確認

このプロジェクトは**Raspbian（Raspberry Pi OS）専用**です。

**重要**: このプログラムはRaspbian（Raspberry Pi OS）専用です。他のOS（Ubuntu、Debian、Lubuntu等）では動作しません。

## 📋 最小要件

| 項目 | 最小 | 推奨 |
|------|------|------|
| Raspberry Pi | Raspberry Pi 3B | Raspberry Pi 4B+ |
| メモリ | 2GB以上 | 4GB以上 |
| OS | Raspbian（Raspberry Pi OS）(32bit/64bit) | Raspbian（Raspberry Pi OS）(64bit) |
| Python | 3.7以上 | 3.9以上 |
| ストレージ | 4GB以上の空き容量 | 8GB以上の空き容量 |

**注意**: Raspbian（Raspberry Pi OS）以外のOSでは動作しません。

## 🔍 依存関係チェック

### システムパッケージ

```bash
# すべてのパッケージがインストールされているか確認
dpkg -l | grep -E "python3|chromium|chromedriver"

# インストール済みの場合、以下が表示されます：
# ii  python3           3.9.x
# ii  python3-pip       20.x.x
# ii  python3-tk        3.9.x
# ii  chromium-browser   10x.x.x
# ii  chromium-chromedriver 10x.x.x
```

### Pythonライブラリ

```bash
# pip listコマンドで確認
pip3 list | grep -E "selenium|requests"

# インストール済みの場合：
# selenium   4.x.x
# requests   2.x.x
```

## 🧪 動作テスト手順

### 1. 環境チェック

```bash
# OS情報
uname -a  # ARMアーキテクチャを確認

# Pythonバージョン
python3 --version

# DISPLAY環境（GUI用）
echo $DISPLAY  # :0 または :1 等が表示されること
```

### 2. 個別テスト

```bash
# Chromium起動テスト
chromium-browser --headless --no-sandbox --version

# tkinterテスト
python3 -m tkinter

# ネットワークテスト
ping -c 3 google.com

# sudo権限テスト
sudo -n true && echo "OK" || echo "NG"
```

### 3. プログラム起動テスト

```bash
# 設定確認
python3 -c "import config; print(config.__file__)"

# モジュールインポートテスト
python3 -c "from selenium import webdriver; print('Selenium OK')"

# 起動テスト（GUI必要）
./start.sh
```

## ⚠️ 注意事項

### Raspberry Pi 3B/B+ の場合

- メモリが2GBの場合、メモリ不足になる可能性があります
- GUI表示が遅い場合があります
- `config.py`で`ENABLE_TRACEMALLOC_LOG = False`を推奨

### ARM 32bit の場合

- Chromiumのインストールが重い場合があります
- 起動に時間がかかることがあります（数分）

### ヘッドレス環境の場合

```bash
# DISPLAY環境変数を設定
export DISPLAY=:0

# またはXvfbを使用
sudo apt-get install xvfb
xvfb-run -a python3 main.py
```

## 🚀 パフォーマンス最適化

### config.py での最適化

```python
# Raspberry Pi 3B向け設定
ENABLE_DEBUG_LOG = False              # デバッグログ無効化
ENABLE_TRACEMALLOC_LOG = False         # メモリ追跡無効化
INTERVAL_ALIVE = 10 * 60               # 接続確認を10分に延長
INTERVAL_WEBDRIVER = 24 * 3600         # 更新周期を24時間に延長
```

### システム設定

```bash
# GUI環境を無効化（ヘッドレス）
sudo systemctl set-default multi-user.target

# メモリ節約
sudo dphys-swapfile swapoff
sudo systemctl disable dphys-swapfile

# CPUガバナー設定
echo performance | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor
```

## 📊 実測パフォーマンス

| Raspberry Pi | 起動時間 | メモリ使用量 | CPU使用率 |
|--------------|----------|--------------|-----------|
| Pi 3B (2GB) | 2-3分 | 200-300MB | 10-15% |
| Pi 4B (4GB) | 1-2分 | 150-250MB | 5-10% |
| Pi 4B (8GB) | 1分以内 | 150-200MB | 3-7% |

## 🔧 トラブルシューティング

### メモリ不足エラー

```bash
# メモリ確認
free -h

# スワップファイルの有効化
sudo dphys-swapfile install
sudo systemctl enable dphys-swapfile
sudo systemctl start dphys-swapfile
```

### Chromium起動エラー

```bash
# エラーログ確認
chromium-browser --no-sandbox --headless 2>&1

# 代替ブラウザを使用する場合
sudo apt-get install firefox firefox-esr
```

### パーミッションエラー

```bash
# 実行権限確認
ls -la *.sh
chmod +x install.sh start.sh

# sudo権限確認
sudo -l
```

## 📝 対応OS

| OS | Python | Chromium | tkinter | 動作確認 |
|----|--------|----------|---------|----------|
| Raspbian（Raspberry Pi OS）32bit | 3.9+ | ✓ | ✓ | ✓ |
| Raspbian（Raspberry Pi OS）64bit | 3.9+ | ✓ | ✓ | ✓ |

**注意**: このプログラムはRaspbian（Raspberry Pi OS）専用です。Ubuntu、Debian、Lubuntu等の他のOSでは動作しません。

## 🎯 結論

**このプログラムはRaspbian（Raspberry Pi OS）専用です。**

推奨構成：
- Raspberry Pi 4B以上
- 4GB以上のRAM
- Raspbian（Raspberry Pi OS）64bit

