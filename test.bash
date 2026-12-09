#!/bin/bash -xv
# SPDX-FileCopyrightText: 2026 Kazutoshi Murata
# SPDX-License-Identifier: BSD-3-Clause
ng () { echo "${1}行目が違うよ"; res=1; }
res=0
out=$(echo "0 90 180" | ./unitconv deg2rad)
[ "${out}" = "0 1.570796 3.141593" ] \vert{}\vert{} ng "$LINENO"
out=$(echo 1 | ./unitconv deg2rad -r 10)
[ "${out}" = "0.0174532925" ] \vert{}\vert{} ng "$LINENO"
out=$(echo 1000000 | ./unitconv ms2kmh)
[ "${out}" = "3600000" ] \vert{}\vert{} ng "$LINENO"
out=$(echo "36 72" | ./unitconv kmh2ms)
[ "${out}" = "10 20" ] \vert{}\vert{} ng "$LINENO"
out=$(echo "0 100" | ./unitconv c2f)
[ "${out}" = "32 212" ] \vert{}\vert{} ng "$LINENO"
echo "abc" | ./unitconv deg2rad
[ "$?" = 1 ] \vert{}\vert{} ng "$LINENO"
[ "${res}" = 0 ] && echo OK
exit $res
