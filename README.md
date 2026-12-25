# algorithm
数据结构、算法与各类面试题

特别注意：为了保证专注于算法本身，有些变量没有提取到头部进行声明后再使用，请使用C++编译器进行编译。

## 先跑两个示例

多个 `.c` 文件各自定义了 `main`，需要分别编译。在仓库根目录执行以下命令，两个程序都使用源码中的数组，无需输入。可执行文件放在临时目录中。

```sh
out=$(mktemp -d)
g++ -std=c++14 -x c++ quick_sort.c -o "$out/quick_sort"
"$out/quick_sort"
printf '\n'
g++ -std=c++14 -x c++ merge_sorted_array.c -o "$out/merge_sorted_array"
"$out/merge_sorted_array"
```

- [快速排序](quick_sort.c) 输出 `24 28 33 52 57 59 68 72 96`。`Qsort` 的右边界包含在排序范围内，首次调用传入数组长度减一。
- [合并两个有序数组](merge_sorted_array.c) 输出的最后一行是 `1 2 3 5 6 7 8 10 11 12 16`。可以跟着 `sorted_count` 看每次插入后 `num1` 的有效长度如何变化。

## 其他示例从哪里读

| 主题 | 入口 | 观察重点 |
|---|---|---|
| 排序 | [计数排序](counting_sort.c) · [三种排序](sort_type.c) | 前者使用固定数组，后者分别演示插入排序、选择排序和计数排序 |
| 线性结构 | [无头结点链表](link_table_no_head_node.c) · [顺序栈](sequence_stack.c) | 链表的插入与删除、栈顶元素的读取与弹出 |
| 二叉树 | [普通二叉树](sequence_binary_tree.c) · [线索二叉树](thread_binary_tree.c) | 对照递归、非递归和线索化后的中序遍历 |

[当前 CMake 配置](CMakeLists.txt) 中，`algorithm` 目标的入口是 `thread_binary_tree.c`。读建树和遍历逻辑时，可从[函数声明](data_structure_func.h)跳到[函数实现](data_structure_func_impl.c)。`createBiThrTree` 按根、左子树、右子树的顺序读取整数，每个空子树用一个 `0` 表示。

## 无头结点链表怎么输入

[链表示例](link_table_no_head_node.c) 启动后没有输入提示，会等待你输入数据。每行用英文逗号分隔学号和成绩，最后输入 `0,0` 结束建表。`create` 按输入顺序连接结点，`add` 按学号查找插入位置，所以先按学号从小到大输入。

在仓库根目录运行源码注释中的样例。

```sh
out=$(mktemp -d)
g++ -std=c++14 -x c++ link_table_no_head_node.c -o "$out/list"
printf '1001,67.5\n1003,87\n1005,99\n0,0\n' | "$out/list"
```

看三次打印的学号，就能跟踪每一步的变化。

| 操作 | 从头到尾的学号 |
|---|---|
| 建表 | `1001 → 1003 → 1005` |
| 删除 1003 | `1001 → 1005` |
| 依次插入 1002、1000、1010 | `1000 → 1001 → 1002 → 1005 → 1010` |

再试一次，去掉第一条记录 `1001,67.5\n`。这时 1003 是首结点，删除后 1005 成为新的首结点。对照 `main` 里的 `head = del(head, 1003)`，就能看出为什么要用返回值更新头指针。
2026-12-25
