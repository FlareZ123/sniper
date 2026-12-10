#!/usr/bin/env python3
"""Replay the capped mass187 budget-8 certificates, with pinned originals.

Run from any directory: python3 reproduce_capped187_agent5.py
Requires g++ and Python 3; no solver or random choices.
"""
from pathlib import Path
import hashlib, subprocess, tempfile, sys
HERE=Path(__file__).resolve().parent
def pinned(name,sha):
    b=(HERE/name).read_bytes()
    assert hashlib.sha1(f"blob {len(b)}\0".encode()+b).hexdigest()==sha, name
    return b.decode()
def change(s,a,b,n):
    assert s.count(a)==n,(a,s.count(a),n)
    return s.replace(a,b)
def run(args,**kw):
    return subprocess.run([str(x) for x in args],check=True,text=True,capture_output=True,**kw)
with tempfile.TemporaryDirectory() as td:
    d=Path(td)
    src=pinned("PairedSplit18748.cpp","f87460bc0e4e32677621164fca1d83fd87ce113d")
    src=change(src,"at most six","at most eight",1)
    src=change(src,"cost>6","cost>8",3)
    src=change(src,"nc>6","nc>8",1)
    src=change(src,"C<=6","C<=8",1)
    (d/"paired8.cpp").write_text(src)
    central=pinned("central_split_18748.py","1536f314b35f1ef5e49b4f411e8ef6ed68900d01")
    (d/"central8.py").write_text(change(central,"budget=6-sum","budget=8-sum",1))
    run(["g++","-O3","-std=c++17",d/"paired8.cpp","-o",d/"paired8"])
    for m in (2,3):
        q=run([d/"paired8",m])
        print(q.stderr,end="")
        (d/f"paired{m}.txt").write_text(q.stdout)
        expected = (
            "m 2 profiles 153 153\nm 2 C 1 paired 352 after branch gap 257 unique signatures 35\nm 2 C 0 paired 360 after branch gap 328 unique signatures 18\n"
            if m==2 else
            "m 3 profiles 16376 16376\nm 3 C 1 paired 57752 after branch gap 52744 unique signatures 763\nm 3 C 0 paired 31384 after branch gap 29640 unique signatures 199\n"
        )
        assert q.stderr==expected
    q=run([sys.executable,d/"central8.py",d/"paired2.txt",d/"paired3.txt"])
    print(q.stdout,end="")
    assert q.stdout=="one double {'cone': 4}\none triple {'cone': 2}\ntwo doubles {'cone': 2}\n"
    run(["g++","-O3","-std=c++17",HERE/"AffineTripleCapped5.cpp","-o",d/"affine"])
    q=run([d/"affine"])
    print(q.stdout,end="")
    assert q.stdout=="E2 tuples 4913 E3 leaves 620944 survivors 13776 exceptions 0\n"
print("CAPPED MASS187 CERTIFICATES PASS")
