#!/usr/bin/env python3
"""Exact enlarged-budget, strict-cap mixed split-wing certificate.
Run with Python 3 and g++; uses the pinned A48 source, no solver."""
from pathlib import Path
import hashlib, subprocess, tempfile
HERE=Path(__file__).resolve().parent
raw=(HERE/"PairedSplit18748.cpp").read_bytes()
assert hashlib.sha1(f"blob {len(raw)}\0".encode()+raw).hexdigest()=="f87460bc0e4e32677621164fca1d83fd87ce113d"
src=raw.decode()
def change(s,a,b,n):
    assert s.count(a)==n,(a,s.count(a),n)
    return s.replace(a,b)
src=change(src,"cost>6","cost>12",3)
src=change(src,"nc>6","nc>12",1)
src=change(src,"C<=6","C<=12",1)
# A common affine branch has sixteen supported sites, forbidden by cap11.
src=change(src,"if(!dup)return false;q.forbid|=1<<c;","return false;",1)
with tempfile.TemporaryDirectory() as td:
    d=Path(td)
    (d/"paired.cpp").write_text(src)
    subprocess.run(["g++","-O3","-std=c++17",str(d/"paired.cpp"),"-o",str(d/"paired")],check=True)
    for m in (2,3):
        q=subprocess.run([str(d/"paired"),str(m)],check=True,text=True,capture_output=True)
        print(q.stderr,end="")
        want=("m 2 profiles 153 153\nm 2 C 1 paired 352 after branch gap 63 unique signatures 2\nm 2 C 0 paired 360 after branch gap 72 unique signatures 2\n" if m==2 else
              "m 3 profiles 16504 16504\nm 3 C 1 paired 61496 after branch gap 1716 unique signatures 2\nm 3 C 0 paired 31616 after branch gap 1664 unique signatures 2\n")
        assert q.stderr==want
        rows=[tuple(map(int,l.split())) for l in q.stdout.splitlines()]
        expected=[(m,c,cost,0,1)+(0,)*17 for c in (1,0) for cost in (0,8)]
        assert rows==expected,(m,rows)
print("CAPPED MIXED SPLIT J<=24 PASS")
