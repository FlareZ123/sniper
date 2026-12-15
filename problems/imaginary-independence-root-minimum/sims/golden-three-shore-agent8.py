#!/usr/bin/env python3
"""Generate the exact either-shore census, restricted to new size-three components."""
import argparse
import gzip
import hashlib
from pathlib import Path

p = argparse.ArgumentParser()
p.add_argument("output", type=Path)
p.add_argument("--max-large", type=int, default=4)
p.add_argument("--old-large", type=int, default=2)
p.add_argument("--coarse", action="store_true")
a = p.parse_args()
assert 2 <= a.old_large < a.max_large <= 12
raw = gzip.decompress(Path(__file__).with_name("golden-small-shore-agent8.cpp.gz").read_bytes())
assert hashlib.sha256(raw).hexdigest() == "95bdfd270877e6f761557efcdefb119348594ac01dfe338f18db4cceaf5b42b6"
s = raw.decode("utf-8")
def replace_exact(old, new):
    global s
    assert s.count(old) == 1, old
    s = s.replace(old, new)
replace_exact("if(s>cap){addtype(a,b,{},true,false);continue;}",
              f"if(s>cap||(s==3&&l>{a.max_large})){{addtype(a,b,{{}},true,false);continue;}}")
replace_exact("bool novel=!full&&(oldcap? s>oldcap : a>(q==7?1:2));",
              f"bool novel=!full&&s==3&&max(a,b)>{a.old_large};")
if a.coarse:
    replace_exact("#include <vector>", "#include <vector>\n#include <tuple>")
    replace_exact("void test(int qr,int kr,V mixed){",
                  Path(__file__).with_name("golden-coarse-support-agent8.inc").read_text() + "\nvoid test(int qr,int kr,V mixed){")
    replace_exact("for(auto L:dirs){I upper[5]={};",
                  "if(q==7){for(auto L:rootdirs){todo=coarse_test(target,L,todo,qr,kr);if(!todo)break;}if(!todo){coarse++;passed++;return;}}for(auto L:dirs){I upper[5]={};")
    replace_exact('<<" rooted="<<rooted<<"\\n";', '<<" rooted="<<rooted<<" coarse="<<coarse<<"\\n";')
    replace_exact('<<" minsep="<<minsep', '<<" coarse="<<coarse<<" mincoarse="<<mincoarse<<" minsep="<<minsep')
a.output.write_text(s, encoding="utf-8")
