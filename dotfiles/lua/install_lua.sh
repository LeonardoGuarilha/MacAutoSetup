#!/usr/bin/env bash

curl -LO http://www.lua.org/ftp/lua-5.4.0.tar.gz
tar xvzf lua-5.4.0.tar.gz
cd lua-5.4.0/src
make macosx
sudo cp lua /usr/local/bin/lua