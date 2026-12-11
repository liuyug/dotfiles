@echo off

setlocal
set socks5proxy="socks5://127.0.0.1:7891"
set httpproxy="http://127.0.0.1:7891"

set cmd=%1
set url=%2

if x%cmd% == xgit (
    git clone https://gh-proxy.org/%url%
) else if x%cmd% == xpip (
    rem pip install --proxy=http://127.0.0.1:7891 %url%
    pip install --proxy=%proxy% %2
) else if x%cmd% == xcurl (
    curl -O -J %url%
) else (
    echo git    : git clone ...
    echo pip    : pip install ...
    echo curl   : curl download ...

)
