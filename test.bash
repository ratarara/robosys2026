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

[ "${res}" = 0 ] && echo OK
exit $res
