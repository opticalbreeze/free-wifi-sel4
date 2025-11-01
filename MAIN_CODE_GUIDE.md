# main.py コード解説ガイド

## 📘 概要

`main.py`は、Guest2-Repeater（院内フリーWi-Fi中継器）のメインプログラムです。
初心者向けに詳細なコメントを追加しました。

## 📝 ファイル構成

```
main.py
├── インポートセクション（必要なライブラリ）
├── Applicationクラス（メインクラス）
│   ├── __init__()           # 初期化処理
│   ├── _create_widgets()    # GUI作成
│   ├── reconnect_proc()      # 再接続処理（5ステップ）
│   ├── accept_aup()         # 認証処理
│   ├── block_wifi()         # Wi-Fi遮断
│   ├── unblock_wifi()        # Wi-Fi解除
│   └── その他のメソッド
└── main()                    # エントリーポイント
```

## 🔍 主要なメソッドの解説

### 1. `__init__()` - 初期化処理

**役割**: アプリケーション起動時の初期化

**処理内容**:
1. 設定ファイル（config.py）から値を読み込み
2. GUIウィンドウを作成
3. WebDriver（ブラウザ自動操作用）を起動
4. バックグラウンド処理を開始

**初心者ポイント**:
- `self.is_alive`: インターネット接続状態を記憶
- `self.is_reconnecting`: 再接続処理中かどうかのフラグ
- `self.web_driver`: ブラウザを自動操作するためのドライバー

**注意**: このプログラムはRaspbian（Raspberry Pi OS）専用です。

### 2. `reconnect_proc()` - 再接続処理

**役割**: インターネット接続が切れたときに自動で再接続

**5つのステップ**:
```
(1/5) Wi-Fiを遮断       → rfkill block wifi
(2/5) Wi-Fiを解除       → rfkill unblock wifi
(3/5) ブラウザを再起動   → WebDriver更新
(4/5) 認証ページを処理   → 規約に同意
(5/5) 接続を確認        → インターネット確認
```

**エラーハンドリング**:
- 最大3回までリトライ
- 3回失敗した場合は手動確認が必要

### 3. `accept_aup()` - 認証処理

**役割**: キャプティブポータルで規約に同意

**処理フロー**:
1. テストページ（http://example.com）にアクセス
2. キャプティブポータルが表示される
3. 「ui_aup_accept_button」IDのボタンを検出
4. ボタンをクリック

**キャプティブポータルとは**:
- 公衆Wi-Fiで最初に表示される認証ページ
- 「規約に同意します」などのボタンをクリックして接続

### 4. `block_wifi()` / `unblock_wifi()` - Wi-Fi制御

**役割**: Wi-FiをOFF/ONにする

**使用するコマンド**:
- `sudo rfkill block wifi` → Wi-FiをOFF
- `sudo rfkill unblock wifi` → Wi-FiをON

**なぜ必要か**:
- Wi-Fiを一度OFFにしてONにすることで、接続をリセット
- 再接続時にキャプティブポータルが再度表示される

### 5. `is_internet_connection()` - 接続確認

**役割**: インターネット接続を確認

**方法**:
- Google（https://www.google.com）にHEADリクエストを送信
- ステータスコード200が返ってきたら成功
- 3秒でタイムアウト

## 📊 処理フロー

### 起動時
```
1. WebDriver起動（数分かかる）
2. GUI表示
3. バックグラウンド処理開始
```

### 通常動作（5分ごと）
```
1. インターネット接続を確認
2. 接続OK → 待機
3. 接続NG → 自動再接続（最大3回）
```

### 再接続処理（約30秒～数分）
```
1. Wi-Fi遮断（5秒待機）
2. Wi-Fi解除（5秒待機）
3. ブラウザ再起動
4. 認証処理
5. 接続確認
```

## 🔧 設定変更方法

### config.pyで変更できる項目

| 項目 | 説明 | デフォルト値 |
|------|------|------------|
| `INTERVAL_ALIVE` | 接続確認周期（秒） | 300（5分） |
| `INTERVAL_WEBDRIVER` | WebDriver更新周期（秒） | 43200（12時間） |
| `ENABLE_DEBUG_LOG` | デバッグログ表示 | True |
| `MAX_LINES_LOG` | ログ最大行数 | 1000 |

### 例：接続確認を10分に変更

```python
# config.py
INTERVAL_ALIVE = 10 * 60  # 10分（600秒）
```

## 🎯 初心者向けのポイント

### 1. バックグラウンド処理
- `start_interval_event()`: 定期処理（1秒ごと）
- `start_recconet_event()`: 再接続監視

### 2. スレッド（並列処理）
- メインスレッド: GUI処理
- サブスレッド: 接続監視、再接続処理

### 3. 状態管理
- `self.is_alive`: インターネット接続状態
- `self.is_reconnecting`: 再接続中かどうか
- `self.is_initializing`: 初期化中かどうか

### 4. GUI要素
- `label_datetime`: 現在の日時
- `label_alive`: 接続状態
- `btn_reconnect`: 再接続ボタン
- `textbox_logging`: ログ表示

## 🚨 よくあるエラー

### chromedriverが見つからない
```
エラー: chromedriverが見つかりません
解決: install.shを実行してインストール
```

### sudo権限エラー
```
エラー: Permission denied
解決: sudo権限が正しく設定されているか確認
```

### GUIが表示されない
```
エラー: DISPLAY環境変数が設定されていません
解決: export DISPLAY=:0
```

## 📚 学習ポイント

### Pythonの基本的な概念
- クラス: `Application`クラス
- メソッド: `def メソッド名():`
- 変数: `self.変数名`
- インポート: `import モジュール名`

### Tkinter（GUI）
- `tk.Frame`: フレーム（コンテナ）
- `tk.Label`: ラベル（テキスト表示）
- `tk.Button`: ボタン
- `tk.Text`: テキストボックス

### Selenium（ブラウザ自動操作）
- `webdriver.Chrome()`: Chrome起動
- `driver.get()`: ページを開く
- `driver.find_element()`: 要素を検索
- `element.click()`: クリック

## 🔗 関連ファイル

- `config.py`: 設定ファイル
- `lib_utils.py`: ユーティリティ関数
- `start.sh`: 起動スクリプト
- `install.sh`: インストールスクリプト

## 📖 さらに詳しく学びたい人へ

### 推奨リソース
1. Python公式ドキュメント: https://docs.python.org/ja/
2. Tkinter Tutorial: GUIプログラミング
3. Selenium Documentation: ブラウザ自動操作

### カスタマイズのアイデア
- メール通知機能の追加
- 接続ログをファイルに保存
- 別のWi-Fiネットワークに対応

