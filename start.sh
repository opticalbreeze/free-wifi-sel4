#!/bin/bash
# Guest2-Repeater 起動スクリプト

# 実行ユーザーを確認
if [ "$EUID" -eq 0 ]; then 
   echo "エラー: rootユーザーで実行しないでください"
   exit 1
fi

# sudo権限の確認
if ! sudo -n true 2>/dev/null; then
    echo "警告: sudo権限の設定が確認できません"
    echo "        パスワードを入力してください"
    sudo -v
fi

# スクリプトのディレクトリに移動
cd "$(dirname "$0")"

# Python環境の確認
if ! command -v python3 &> /dev/null; then
    echo "エラー: Python3がインストールされていません"
    exit 1
fi

# 仮想環境のパス
VENV_DIR="$(pwd)/venv"

# 仮想環境の確認
if [ ! -d "$VENV_DIR" ]; then
    echo "エラー: 仮想環境が見つかりません"
    echo "        ./install.sh を実行してインストールしてください"
    exit 1
fi

# GUI表示のためにディスプレイを自動設定
if [ -z "$DISPLAY" ]; then
    DISPLAY_SET=false
    
    # 利用可能なXディスプレイを検索（:0から:9まで）
    # ソケットファイルの存在確認のみ（追加パッケージ不要）
    for i in 0 1 2 3 4 5 6 7 8 9; do
        if [ -S /tmp/.X11-unix/X$i ]; then
            export DISPLAY=:$i
            echo "DISPLAY環境変数を:$iに設定しました（Xサーバー検出）"
            DISPLAY_SET=true
            break
        fi
    done
    
    # Xサーバーが見つからない場合、VNCサーバーを確認
    if [ "$DISPLAY_SET" = false ]; then
        if pgrep -x Xvnc > /dev/null 2>&1 || pgrep -x vncserver > /dev/null 2>&1; then
            # VNCサーバーが動いている場合、最初のVNCディスプレイを検出
            # Xvncプロセスのコマンドラインからディスプレイ番号を抽出
            VNC_DISPLAY=$(ps aux | grep -E '[X]vnc|[v]ncserver' | head -1 | grep -oP ':\K\d+' | head -1)
            if [ -n "$VNC_DISPLAY" ]; then
                export DISPLAY=:$VNC_DISPLAY
                echo "DISPLAY環境変数を:$VNC_DISPLAYに設定しました（VNC検出）"
                DISPLAY_SET=true
            fi
        fi
    fi
    
    # どれも見つからない場合、Xvfbを起動して仮想ディスプレイを作成
    if [ "$DISPLAY_SET" = false ]; then
        # Xvfbがインストールされているか確認
        if command -v Xvfb > /dev/null 2>&1; then
            # Xvfbが既に動いているか確認
            if ! pgrep -x Xvfb > /dev/null 2>&1; then
                echo "Xvfbを起動しています（ヘッドレスモード）..."
                Xvfb :99 -screen 0 1024x768x24 > /dev/null 2>&1 &
                sleep 2  # Xvfbの起動を待つ
            fi
            export DISPLAY=:99
            echo "DISPLAY環境変数を:99に設定しました（Xvfb使用）"
        else
            export DISPLAY=:0
            echo "警告: DISPLAY環境変数を:0に設定しました（デフォルト）"
            echo "      モニター接続がない場合は、Xvfbをインストールしてください:"
            echo "      sudo apt-get install xvfb"
        fi
    fi
fi

# 仮想環境をアクティベートしてメインプログラムを実行
echo "Guest2-Repeaterを起動しています..."
"$VENV_DIR/bin/python" main.py



