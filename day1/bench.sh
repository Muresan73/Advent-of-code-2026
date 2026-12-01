#!/usr/bin/env sh
echo Clojure
hyperfine ./day1.script.clj --metrics all
echo Odin
hyperfine ./day1 --metrics all
