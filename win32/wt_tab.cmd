@echo off

if x%1 == xtab (
    rem 以当前目录为起点，新开一个tab 终端窗口
    wt --window 0 new-tab -d .
) else if x%1 == xsplit (
    rem 以当前目录为起点，分割终端窗口
    wt --window 0 split-pane -d .
) else (
    echo wt_tab tab      : 以当前目录，新建 TAB 窗口
    echo wt_tab split    : 以当前目录，分割 窗口
)
