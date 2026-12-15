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
a.output.write_text(s, encoding="utf-8")
