# kansuji
![test](https://github.com/ratarara/robosys2026/actions/workflows/test.yml/badge.svg)

標準入力から読み込んだ漢数字を、算用数字に変換して出力するコマンドです。

## こんなときに使えます
- 漢数字のままでは `sort` や `awk` で数として扱えません。`kansuji` で変換してからパイプでつなぐと、並べ替えや合計ができます。

```
$ printf "三百\n二十\n千\n" | ./kansuji | sort -n
20
300
1000
$ printf "三百\n二十\n千\n" | ./kansuji | awk '{s+=$1} END{print s}'
1320
```

- 住所などで「三丁目」と「3丁目」のように漢数字と算用数字が混ざっているとき、漢数字の部分を取り出して変換すれば表記をそろえられます。

```
$ echo 三丁目 | sed 's/丁目//' | ./kansuji
3
```


## インストール
```
$ git clone https://github.com/ratarara/robosys2026.git
$ cd robosys2026
```

## 使い方
1行に1つの漢数字を入力すると、1行ずつ変換して出力します。

```
$ echo 千二百三十四 | ./kansuji
1234
$ echo 一兆二億三万四 | ./kansuji
1000200030004
$ echo 一〇二四 | ./kansuji
1024
```

- 使える文字: 〇、一〜九、十、百、千、万、億、兆
- `一〇二四` のように数字を並べる書き方にも対応しています。
- 漢数字として読めない行があると、標準エラー出力にメッセージを出し、終了ステータス1で終了します。読めた行は出力されます。

```
$ printf "三\nあ\n五\n" | ./kansuji
3
kansuji: あ: 漢数字ではない文字があります: あ
5
```

## 必要なソフトウェア
- Python
  - テスト済みバージョン: 3.10〜3.14

## テスト環境
- Ubuntu 24.04 LTS

## ライセンス
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- テストスクリプトの書き方は、下記のスライド（CC BY-SA 4.0 by Taro Suzuki）を参考にしています。
    - https://github.com/tarolab-cit/lectures/tree/main/robosys2026
- © 2026 Kaho Hiyane
