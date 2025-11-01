"""
ユーティリティ関数
"""
from datetime import datetime, timedelta, timezone

T_DELTA = timedelta(hours=9)
T_JST = timezone(T_DELTA, "JST")

def get_zero_padding_text(value, digit):
    """ゼロ埋めの数値テキストを取得"""
    txt = ""
    txv = str(value)
    cnt = digit - len(txv)
    for i in range(cnt):
        txt += "0"
    txt += txv
    return txt

def get_datetime_text():
    """日時文字列を取得（YYYY-MM-DD HH:MM:SS形式）"""
    now = datetime.now(T_JST)
    txt = ""
    txt += get_zero_padding_text(now.year, 4)
    txt += "-"
    txt += get_zero_padding_text(now.month, 2)
    txt += "-"
    txt += get_zero_padding_text(now.day, 2)
    txt += " "
    txt += get_zero_padding_text(now.hour, 2)
    txt += ":"
    txt += get_zero_padding_text(now.minute, 2)
    txt += ":"
    txt += get_zero_padding_text(now.second, 2)
    return txt

def get_time_text():
    """時刻文字列を取得（HH:MM:SS形式）"""
    now = datetime.now(T_JST)
    txt = ""
    txt += get_zero_padding_text(now.hour, 2)
    txt += ":"
    txt += get_zero_padding_text(now.minute, 2)
    txt += ":"
    txt += get_zero_padding_text(now.second, 2)
    return txt


