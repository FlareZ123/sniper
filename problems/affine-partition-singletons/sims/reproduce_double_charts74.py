#!/usr/bin/env python3
"""Replay the capped double-valued chart coefficient censuses."""
from pathlib import Path
from collections import Counter
import hashlib, re, subprocess, tempfile
HERE=Path(__file__).resolve().parent
raw=(HERE/"Profile20447.cpp").read_bytes()
assert hashlib.sha1(f"blob {len(raw)}\0".encode()+raw).hexdigest()=="c46bbbfe4e3b1f3833bf155eb1a4d37e39e777d4"
with tempfile.TemporaryDirectory() as td:
    d=Path(td)
    for src,exe in [("Profile20447.cpp","profile"),("Coupled20474.cpp","coupled"),("Capped204Heavy74.cpp","heavy"),("SignedOneDegree974.cpp","signed")]:
        subprocess.run(["g++","-std=c++17","-O3",str(HERE/src),"-o",str(d/exe)],check=True)
    q=subprocess.run([str(d/"profile")],cwd=d,check=True,text=True,capture_output=True)
    assert len(q.stdout.splitlines())==14213
    (d/"profiles20447.txt").write_text(q.stdout)
    for t,h,cases,surv in [(12,0,25,0),(11,1,539,0),(10,1,750,0),(10,2,3375,2),(9,1,855,1),(9,2,3420,9),(9,3,7980,35)]:
        q=subprocess.run([str(d/"coupled"),str(t),str(h)],cwd=d,check=True,text=True,capture_output=True)
        print(q.stderr,end="")
        assert re.search(fr"nodes {cases} unweighted feasible \d+ weighted feasible {surv}\b",q.stderr)
        assert sum(l.startswith("t ") for l in q.stdout.splitlines())==surv
        (d/f"pairs{t}-{h}.out").write_text(q.stdout)
    for k,n,s in [(0,56,1),(1,10,0),(2,19,0)]:
        q=subprocess.run([str(d/"heavy"),str(k)],cwd=d,check=True,text=True,capture_output=True)
        print(q.stderr+q.stdout,end="")
        assert re.search(fr"tested {n} survive {s}\b",q.stderr)
        if k==0:
            assert q.stdout=="SURV t 9 z 0 1 5 7 8 9 10 11 13 heavy 5:68 minC A 10 split 6\n  heavy 0 mass 68\n   type 0: 102/0\n   type 1: 138/0\n   type 2: 230/0\n"
        else:
            assert not q.stdout
    q=subprocess.run([str(d/"signed")],cwd=d,check=True,text=True,capture_output=True)
    rows=[tuple(map(int,l.split())) for l in q.stdout.splitlines()]
    assert len(rows)==len(set(rows))==48
    assert Counter(row[0] for row in rows)=={15:16,21:32}
    for c,*a in rows:
        assert len(a)==17 and a[0]==-1 and sum(a)==17 and max(a)<=12
        assert all(sum(a[x]*pow(x,j,17) for x in range(17))%17==0 for j in range(1,7))
        assert sum(a[x]*pow(x,7,17) for x in range(17))%17!=0
print("DOUBLE CHARTS PASS")
