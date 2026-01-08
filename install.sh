#!/bin/bash
# Guest2-Repeater インストールスクリプト for Raspbian（ラズビアン）専用

set -e  # エラーが発生したら終了

echo "========================================="
echo " Guest2-Repeater インストールスクリプト"
echo "========================================="
echo ""

# rootユーザーで実行されていないか確認
if [ "$EUID" -eq 0 ]; then 
   echo "エラー: rootユーザーで実行しないでください"
   exit 1
fi

echo "1. システムのアップデート..."
sudo apt-get update
sudo apt-get -y upgrade

echo ""
echo "2. 必要なパッケージをインストール..."
sudo apt-get -y install python3 python3-pip python3-tk python3-venv chromium chromium-driver xvfb

echo ""
echo "3. 仮想環境を作成..."
# スクリプトのディレクトリを取得
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VENV_DIR="$SCRIPT_DIR/venv"

if [ -d "$VENV_DIR" ]; then
    echo "仮想環境は既に存在します。再作成しますか？ (y/n)"
    read -r recreate_response
    if [[ "$recreate_response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
        echo "既存の仮想環境を削除しています..."
        rm -rf "$VENV_DIR"
        python3 -m venv "$VENV_DIR"
        echo "✓ 仮想環境を作成しました"
    else
        echo "既存の仮想環境を使用します"
    fi
else
    python3 -m venv "$VENV_DIR"
    echo "✓ 仮想環境を作成しました"
fi

echo ""
echo "4. Python3の依存パッケージをインストール..."
"$VENV_DIR/bin/pip" install --upgrade pip
"$VENV_DIR/bin/pip" install selenium requests

echo ""
echo "5. Chromedriverのパスを確認..."
if [ -f "/usr/bin/chromedriver" ]; then
    echo "✓ /usr/bin/chromedriver が存在します"
elif [ -f "/usr/lib/chromium/chromedriver" ]; then
    echo "✓ /usr/lib/chromium/chromedriver が存在します"
    # シンボリックリンクを作成
    sudo ln -s /usr/lib/chromium/chromedriver /usr/bin/chromedriver
elif [ -f "/usr/lib/chromium-browser/chromedriver" ]; then
    echo "✓ /usr/lib/chromium-browser/chromedriver が存在します"
    # シンボリックリンクを作成
    sudo ln -s /usr/lib/chromium-browser/chromedriver /usr/bin/chromedriver
else
    echo "警告: chromedriverが見つかりません"
    echo "       chromium-driverパッケージが正しくインストールされているか確認してください"
fi

echo ""
echo "6. sudo権限の設定..."
echo "このアプリケーションはWi-Fi制御と再起動コマンドでsudo権限が必要です"
echo "パスワードなしでsudoを実行できるように設定しますか？ (y/n)"
read -r response
if [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
    echo "sudo設定中..."
    sudo bash -c "echo '$(whoami) ALL=(ALL) NOPASSWD: /usr/sbin/rfkill, /usr/sbin/reboot, /usr/bin/chromedriver' > /etc/sudoers.d/guest2-repeater"
    sudo chmod 0440 /etc/sudoers.d/guest2-repeater
    echo "✓ sudo設定完了"
else
    echo "⚠ sudoのパスワード入力が必要になります"
fi

echo ""
echo "7. 起動スクリプトに実行権限を付与..."
chmod +x start.sh

echo ""
echo "========================================="
echo " インストール完了"
echo "========================================="
echo ""
echo "使用方法:"
echo "  ./start.sh を実行してください"
echo ""
echo "設定変更:"
echo "  config.py を編集してください"
echo ""



