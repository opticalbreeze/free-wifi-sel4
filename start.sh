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

# GUI表示のためにディスプレイを確認
if [ -z "$DISPLAY" ]; then
    echo "警告: DISPLAY環境変数が設定されていません"
fi

# メインプログラムを実行
echo "Guest2-Repeaterを起動しています..."
python3 main.py



