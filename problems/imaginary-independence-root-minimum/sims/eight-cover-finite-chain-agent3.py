#!/usr/bin/env python3
"""Exact finite eight-cover h=2,3 replay, standard library + C++17."""
from math import gcd,isqrt
from pathlib import Path
import tempfile,subprocess,re
D=9;R=D;L=10**8;K=8
DIRECTIONS=[(u,v) for u in range(0,9) for v in range(-8,9) if gcd(u,v)==1]+[(-1,0),(-1,1),(-1,-1)]
assert len(DIRECTIONS)==92
def table(h,u,v):
    g=[[0]*(R+1) for _ in range(K+1)]
    for s in range(1,K+1):
        A,B=((-1)**(s//2),0) if s%2==0 else (0,(-1)**(s//2)); den=h**(s//2)
        for a in range(D+1):
            g[s][a]=L*(u*A+v*B)//den
            A,B,den=h*A+B,h*(B-A),(h+1)*den
    return g
P=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as td:
    p=Path(td); census=p/"census"; exe=p/"boxes"; inc=p/"incidence"
    for src,dst in [("cover-census-incremental-agent3.cpp",census),("eight-cover-finite-chain-agent3.cpp",exe),("eight-cover-incidence-agent3.cpp",inc)]:
        subprocess.run(["g++","-O3","-std=c++17",str(P/src),"-o",str(dst)],check=True)
    masks=[int(l.split()[0]) for l in subprocess.check_output([str(census),"8"],text=True).splitlines()]
    assert len(masks)==len(set(masks))==12346
    (p/"masks").write_text("\n".join(map(str,masks))+"\n")
    for h,expected,residual in [(3,137198,0),(2,3423104,167)]:
        with (p/"weights").open("w") as f:
            print(len(DIRECTIONS),file=f)
            for u,v in DIRECTIONS:
                g=table(h,u,v);print(u*L,file=f)
                for s in range(1,9):print(*g[s][s:],file=f)
        run=subprocess.run([str(exe),str(h),str(p/"weights"),str(p/"masks"),"9"],capture_output=True,text=True)
        assert run.returncode==(1 if residual else 0)
        rows=[tuple(map(int,m)) for m in re.findall(r"^(\d+) nodes=(\d+) residual=(\d+)$",run.stderr,re.M)]
        assert [x[0] for x in rows]==masks and sum(x[1] for x in rows)==expected and sum(x[2] for x in rows)==residual
        profiles=[tuple(map(int,l.split())) for l in run.stdout.splitlines()]
        assert len(profiles)==len(set(profiles))==residual
        assert run.stderr.endswith(f"total {residual}\n")
        print(h,len(rows),expected,"boxes;",residual,"residuals",flush=True)
        if residual:
            (p/"profiles").write_text(run.stdout)
            proof=subprocess.run([str(inc),str(h),str(p/"weights"),str(p/"profiles")],capture_output=True,text=True,check=True)
            checks=re.findall(r"^((?:\d+ ){8}\d+) nodes((?: \d+){9}) prunes(?: \d+){4} residual=(\d+)$",proof.stderr,re.M)
            assert [tuple(map(int,m[0].split())) for m in checks]==profiles
            assert sum(sum(map(int,m[1].split())) for m in checks)==13556
            assert all(m[2]=="0" for m in checks) and proof.stderr.endswith("total 0\n")
            print("incidence:",len(checks),"profiles, 13556 nodes, zero residuals",flush=True)
print("PASS: h=2,3, eight-cover, alpha<=9")
