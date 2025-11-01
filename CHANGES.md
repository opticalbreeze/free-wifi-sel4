# 変更履歴

## 主な変更点

### 1. 設定の外部化 (`config.py`)
- 設定値を定数から読み込む方式に変更
- Raspberry Pi OSでのフォント設定に変更
- Webドライバーのパスを複数候補から自動検出

### 2. コードの整理 (`main.py`, `lib_utils.py`)
- 設定値を`config.py`から読み込むように変更
- エラーハンドリングの改善
- ユーティリティ関数を`lib_utils.py`に集約

### 3. インストール/起動スクリプト
- `install.sh`: 自動インストールスクリプト
- `start.sh`: 起動スクリプト（元の`guest2-rep.sh`を改良）
- `update_webdriver.sh`: Webドライバー更新スクリプト

### 4. ドキュメント
- `README.md`: インストール・使用方法の説明
- `CHANGES.md`: 変更点の説明（このファイル）

## 元のコードからの主な変更

| 項目 | 元のコード | 変更後 |
|------|-----------|--------|
| 設定ファイル | コード内にハードコード | `config.py`に分離 |
| フォント | Ubuntu Mono | DejaVu Sans Mono (Raspberry Pi対応) |
| パス | 固定値 `/home/tester/` | プロジェクト相対パス |
| 起動方法 | `guest2-rep.sh` | `start.sh` |
| 依存関係 | 仮想環境必須 | 仮想環境不要（任意） |

## Raspbian（ラズビアン）専用対応

### 変更点
1. **chromedriverパス**: 複数の候補を自動検出
2. **フォント**: Raspbian（ラズビアン）で利用可能なフォントに変更
3. **権限**: sudoコマンドを明示的に使用
4. **GUI**: ディスプレイ環境の自動検出

### 環境要件
- Raspbian（Raspberry Pi OS）専用（他のOSでは動作しません）
- Python 3
- tkinter
- Chromium + chromedriver

## 使用方法

### 初回セットアップ
```bash
chmod +x install.sh start.sh update_webdriver.sh
./install.sh
```

### 起動
```bash
./start.sh
```

### Webドライバー更新
```bash
./update_webdriver.sh
```

## 注意事項

1. このプログラムはRaspbian（Raspberry Pi OS）専用です
2. Raspbian（ラズビアン）ではGUI環境が必要です
3. 必要に応じて`config.py`で設定を調整してください
4. 他のOS（Ubuntu、Debian、Lubuntu等）では動作しません



