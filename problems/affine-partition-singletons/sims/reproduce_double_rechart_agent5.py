#!/usr/bin/env python3
"""Replay the J<=34, point-cap-two rechart certificates."""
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
def run(args):
    return subprocess.run([str(x) for x in args],check=True,text=True,capture_output=True)
with tempfile.TemporaryDirectory() as td:
    d=Path(td)
    src=pinned("PairedSplit18748.cpp","f87460bc0e4e32677621164fca1d83fd87ce113d")
    src=change(src,"cost>6","cost>17",3)
    src=change(src,"nc>6","nc>17",1)
    src=change(src,"C<=6","C<=17",1)
    src=change(src,"Root r;r.a={a,b,c};","if(m==3 && a==b && b==c)continue;Root r;r.a={a,b,c};",1)
    src=change(src,"if(!dup)return false;q.forbid|=1<<c;","return false;",1)
    (d/"paired17.cpp").write_text(src)
    central=pinned("central_split_18748.py","1536f314b35f1ef5e49b4f411e8ef6ed68900d01")
    central=change(central,"budget=6-sum","budget=17-sum",1)
    central=change(central,"range(5)","range(3)",1)
    central=change(central,"max(g)>4","max(g)>2",1)
    (d/"central17.py").write_text(central)
    run(["g++","-O3","-std=c++17",d/"paired17.cpp","-o",d/"paired17"])
    for m in (2,3):
        q=run([d/"paired17",m])
        print(q.stderr,end="")
        (d/f"paired{m}.txt").write_text(q.stdout)
        expected=(
            "m 2 profiles 153 153\nm 2 C 1 paired 353 after branch gap 64 unique signatures 3\nm 2 C 0 paired 362 after branch gap 72 unique signatures 2\n"
            if m==2 else
            "m 3 profiles 16056 16056\nm 3 C 1 paired 57944 after branch gap 1913 unique signatures 3\nm 3 C 0 paired 30512 after branch gap 1872 unique signatures 3\n")
        assert q.stderr==expected
    q=run([sys.executable,d/"central17.py",d/"paired2.txt",d/"paired3.txt"])
    print(q.stdout,end="")
    assert q.stdout=="one double {}\none triple {}\ntwo doubles {}\n"
    src=pinned("AffineTripleCapped5.cpp","ff0eece83354a852f06b9870cc20b4b88450788b")
    src=change(src,"C>8","C>17",1)
    src=change(src,"c<=8","c<=17",1)
    src=change(src,"int x=(a*b+a*c+b*c)%p","if(a==b && b==c)continue;int x=(a*b+a*c+b*c)%p",1)
    src=change(src,'if(branches.size()!=3){bad++;cerr<<"exception "<<branches.size()<<"\\n";return;}','if(branches.empty()){bad++;cerr<<"exception: no affine root\\n";return;}\n if(branches.size()!=3)return;',1)
    (d/"affine17.cpp").write_text(src)
    run(["g++","-O3","-std=c++17",d/"affine17.cpp","-o",d/"affine17"])
    q=run([d/"affine17"])
    print(q.stdout,end="")
    assert q.stdout=="E2 tuples 4913 E3 leaves 578560 survivors 13112 exceptions 0\n"
# Heavy profile table used in Section1 (no linear term, after centring).
from math import comb
for mass in (34,51):
    got={}
    for c in range(1,9):
        for D in range(17):
            vals=[(D+c*pow(s,8,17))%17 for s in range(17)]
            if sum(vals)==mass:
                assert c not in got
                got[c]=(D,sum(comb(x,2) for x in vals))
    assert got==({1:(2,25),2:(2,49),7:(10,69),8:(10,53)} if mass==34 else
                 {1:(3,59),2:(3,83),3:(3,123),6:(11,135),7:(11,103),8:(11,87)})
print("DOUBLE-VALUED RECHART CERTIFICATES PASS")
