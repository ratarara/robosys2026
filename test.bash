#!/bin/bash
# SPDX-FileCopyrightText: 2026 Kaho Hiyane
# SPDX-License-Identifier: BSD-3-Clause

ng () {
        echo ${1}行目のテスト失敗
        res=1
}

res=0

### NORMAL INPUT ###
out=$(echo 一 | ./kansuji)
[ "$?" = 0 ]      || ng "$LINENO"
[ "${out}" = 1 ]  || ng "$LINENO"

out=$(echo 九 | ./kansuji)
[ "${out}" = 9 ]  || ng "$LINENO"
out=$(echo 十一 | ./kansuji)
[ "${out}" = 11 ] || ng "$LINENO"

out=$(echo 二十 | ./kansuji)
[ "${out}" = 20 ] || ng "$LINENO"

out=$(echo 千二百三十四 | ./kansuji)
[ "${out}" = 1234 ] || ng "$LINENO"

out=$(echo 三億五千万 | ./kansuji)
[ "${out}" = 350000000 ] || ng "$LINENO"

out=$(echo 一兆二億三万四 | ./kansuji)
[ "${out}" = 1000200030004 ] || ng "$LINENO"

out=$(printf "二\n二十\n二千二十六\n" | ./kansuji)
[ "${out}" = "$(printf "2\n20\n2026")" ] || ng "$LINENO"

### STRANGE INPUT ###
out=$(echo あ | ./kansuji)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo | ./kansuji)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo 12 | ./kansuji)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo 二二十 | ./kansuji)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo 十百 | ./kansuji)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo 万 | ./kansuji)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(printf "三\nあ\n五\n" | ./kansuji)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "$(printf "3\n5")" ] || ng "$LINENO"

out=$(echo 一〇二四 | ./kansuji)
[ "${out}" = 1024 ] || ng "$LINENO"

out=$(echo 〇 | ./kansuji)
[ "${out}" = 0 ]  || ng "$LINENO"

out=$(echo 千〇一 | ./kansuji)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"


[ "${res}" = 0 ] && echo OK
exit $res
