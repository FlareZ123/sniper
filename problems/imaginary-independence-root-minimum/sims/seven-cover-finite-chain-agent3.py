#!/usr/bin/env python3
"""Exact finite seven-cover replay, standard library + C++17."""
from math import gcd,isqrt
from pathlib import Path
import tempfile,subprocess,re
D=120;R=D+1;L=10**8;K=7
DIRECTIONS=[(u,v) for u in range(0,9) for v in range(-8,9) if gcd(u,v)==1]+[(-1,0),(-1,1),(-1,-1)]
assert len(DIRECTIONS)==92
def table(h,u,v):
    g=[[0]*(R+1) for _ in range(K+1)]
    for s in range(1,K+1):
        A,B=((-1)**(s//2),0) if s%2==0 else (0,(-1)**(s//2)); den=h**(s//2)
        for a in range(D+1):
            g[s][a]=L*(u*A+v*B)//den
            A,B,den=h*A+B,h*(B-A),(h+1)*den
        n=L*L*(u*u+h*v*v)*h**R;d=h**s*(h+1)**R;z=isqrt(n//d);g[s][R]=-z-int(z*z*d<n)
    return g
P=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as td:
    p=Path(td); census=p/"census"; exe=p/"boxes"
    subprocess.run(["g++","-O3","-std=c++17",str(P/"cover-seven-clique-types-agent3.cpp"),"-o",str(census)],check=True)
    subprocess.run(["g++","-O3","-std=c++17",str(P/"seven-cover-finite-chain-agent3.cpp"),"-o",str(exe)],check=True)
    masks=[int(l.split()[0]) for l in subprocess.check_output([str(census)],text=True).splitlines()]
    assert len(masks)==len(set(masks))==1044
    (p/"masks").write_text("\n".join(map(str,masks))+"\n")
    for h,expected in [(2,404122),(3,24040),(4,3670)]:
        with (p/"weights").open("w") as f:
            print(len(DIRECTIONS),file=f)
            for u,v in DIRECTIONS:
                g=table(h,u,v);print(u*L,file=f)
                for s in range(1,8):print(*g[s][s:],file=f)
        run=subprocess.run([str(exe),str(h),str(p/"weights"),str(p/"masks"),"10"],capture_output=True,text=True,check=True)
        rows=[tuple(map(int,m)) for m in re.findall(r"^(\d+) nodes=(\d+) residual=(\d+)$",run.stderr,re.M)]
        assert [x[0] for x in rows]==masks and sum(x[1] for x in rows)==expected and all(x[2]==0 for x in rows)
        assert not run.stdout.strip() and run.stderr.endswith("total 0\n")
        print(h,len(rows),expected,"boxes; zero residuals",flush=True)
print("PASS: h=2,3,4, seven-cover, alpha<=10")
