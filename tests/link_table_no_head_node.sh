#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
g++ -std=c++14 -x c++ link_table_no_head_node.c -o "$out/list"

# 检查最后一次打印的节点数和全部学号，避免计数与实际链表不符。
check_list() {
    printf '%b' "$1" | "$out/list" > "$out/result"
    awk '/^Now, these/ { result = $3; next }
         /^[0-9]/ { result = result " " $1 }
         END { print result }' "$out/result" > "$out/actual"
    echo "$2" > "$out/expected"
    diff -u "$out/expected" "$out/actual"
}

# 初始为空、删除唯一节点、删除中间节点后分别插入。
check_list '0,0\n' '3 1000 1002 1010'
check_list '1003,87\n0,0\n' '3 1000 1002 1010'
check_list '1001,67.5\n1003,87\n1005,99\n0,0\n' '5 1000 1001 1002 1005 1010'
