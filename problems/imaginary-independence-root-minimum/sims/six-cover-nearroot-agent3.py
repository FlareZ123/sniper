#!/usr/bin/env python3
"""All-order quantitative separation for h=3,4 among six-cover residue-compatible graphs."""
from math import gcd,isqrt
from fractions import Fraction
from pathlib import Path
import tempfile,subprocess,re
P=Path(__file__).resolve().parent
K=6;R=121;L=10**8
DIRECTIONS=[(u,v) for u in range(9) for v in range(-8,9) if gcd(u,v)==1]+[(-1,0),(-1,1),(-1,-1)]
assert len(DIRECTIONS)==92
def table(h,u,v,k=K,r=R):
    g=[[0]*(r+1) for _ in range(k+1)]
    for s in range(1,k+1):
        A,B=((-1)**(s//2),0) if s%2==0 else (0,(-1)**(s//2));den=h**(s//2)
        for d in range(r):
            g[s][d]=L*(u*A+v*B)//den
            A,B,den=h*A+B,h*(B-A),(h+1)*den
        n=L*L*(u*u+h*v*v)*h**r;den=h**s*(h+1)**r
        q=isqrt(n//den);g[s][r]=-q-int(q*q*den<n)
    return g
def weights(path,h,k=K,r=R):
    with path.open("w") as f:
        print(len(DIRECTIONS),file=f)
        for u,v in DIRECTIONS:
            g=table(h,u,v,k,r);print(u*L,file=f)
            for s in range(1,k+1):print(*g[s][s:],file=f)
def residue(h,m,ds,r=R):
    k=len(ds);mod=h**3;inv=pow(h+1,-1,mod);A=-h*inv%mod;B=2*h*inv%mod
    def mul(x,y):
        a,b=x;c,d=y
        return (a*c+b*d*A)%mod,(a*d+b*c+b*d*B)%mod
    res={};p=(1,0)
    for s in range(1,k+1):
        p=mul(p,(1,-1));q=p
        for d in range(s,r+1):res[s,d]=q;q=mul(q,(0,1))
        assert res[s,r]==(0,0)
    adj=[0]*k
    for j in range(1,k):
        for i in range(j):
            if m>>(j*(j-1)//2+i)&1:adj[i]|=1<<j;adj[j]|=1<<i
    good=[True];reach={(1,0)}
    for S in range(1,1<<k):
        a=S&(S-1);v=(S&-S).bit_length()-1;good.append(good[a] and adj[v]&a==a)
        if not good[S]:continue
        s=S.bit_count();lo=max(s,max(ds[i] for i in range(k) if S>>i&1));hi=min(r,sum(ds[i] for i in range(k) if S>>i&1))
        op={res[s,d] for d in range(lo,hi+1)}
        reach={((a+c)%mod,(b+d)%mod) for a,b in reach for c,d in op}
    return (0,0) in reach
def main():
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)
        for src,exe in [("cover-census-incremental-agent3.cpp","census"),("six-cover-nearroot-agent3.cpp","boxes")]:
            subprocess.run(["g++","-O3","-std=c++17",str(P/src),"-o",str(p/exe)],check=True)
        masks=[int(l) for l in subprocess.check_output([str(p/"census"),"6"],text=True).splitlines()]
        assert len(masks)==len(set(masks))==156
        (p/"masks").write_text("\n".join(map(str,masks))+"\n")
        for h,nb,nres,D in [(3,1240806,0,71),(4,387498,36,91)]:
            weights(p/"weights",h)
            a=subprocess.run([str(p/"boxes"),str(h),str(p/"weights"),str(p/"masks"),str(R)],capture_output=True,text=True,check=True)
            rows=[tuple(map(int,m)) for m in re.findall(r"^(\d+) nodes=(\d+) residual=(\d+)$",a.stderr,re.M)]
            assert [v[0] for v in rows]==masks and sum(v[1] for v in rows)==nb
            res=[tuple(map(int,l.split())) for l in a.stdout.splitlines()]
            assert sum(v[2] for v in rows)==len(res)==len(set(res))==nres
            for m,*ds in res:assert not residue(h,m,ds)
            C=24*Fraction(3,5)*Fraction(8,5)**6
            assert C*C*Fraction(h,h+1)**D<Fraction(1,10000)
            print("PASS",h,nb,nres,"all closed; seven-cover degree cap",D-1,flush=True)
if __name__=="__main__":main()
