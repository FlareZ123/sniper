#!/usr/bin/env python3
"""Exact finite-state infinite-length comparisons and all-n window certificate."""
from fractions import Fraction as F
from pathlib import Path
from math import comb
import argparse, subprocess, tempfile
ROOT=Path(__file__).resolve().parent
ROWS=[
(8,5,32,28,24,6404898,6378157),
(9,5,25,20,20,7758914,7651694),
(9,6,42,32,36,7001809,6980664),
(10,5,21,16,16,8960493,8944853),
(10,6,34,20,28,8318009,8242255),
(10,7,55,36,48,7552900,7541604),
(11,5,21,12,16,10100681,10077890),
(11,6,26,20,20,9709576,9684313),
(11,7,39,28,32,9094792,9043508),
(11,8,68,52,60,8290451,8281260),
(12,5,21,12,16,11246518,11182776),
(12,6,26,16,20,10903000,10871954),
(12,7,34,28,24,10547895,10498745),
(12,8,47,40,36,9908007,9886380),
(13,5,21,12,16,12350201,12274263),
(13,6,25,20,16,12140900,12137961),
(13,7,31,20,24,11698663,11673558)]
def build(src, target):
    subprocess.run(["g++","-O3","-std=c++17",str(ROOT/src),"-o",str(target)],check=True)
def read(p):
    data=[]
    for line in p.read_text().splitlines():
        k,e,l,h,L,U=map(int,line.split())
        assert k==len(data) and 0<l<=h
        scale=F(2)**e
        data.append((l*scale,h*scale,L,U))
    return data
def bounds(data,n,t,m):
    if m<t:
        v=1 if m==0 else (n-m+1)*(n+1)**(m-1)
        return F(v),F(v)
    return data[m-t][:2]
def dense(tmp,max_n):
    build("dense_ratio64_agent2.cpp",tmp/"d64")
    build("dense_ratio32_agent2.cpp",tmp/"d32")
    for n in range(8,max_n+1):
        rows=[r for r in ROWS if r[0]==n]
        if not rows: continue
        needed={}
        for _,t,M,k,j,_,_ in rows:
            needed[t]=max(needed.get(t,0),k,M-t)
            needed[t+1]=max(needed.get(t+1,0),j,M-t-1)
        ds={}
        for t,K in sorted(needed.items()):
            # Same recurrence and selected checkpoints as the original run.
            c=tmp/("d32" if n==13 or n==12 and t==9 else "d64")
            output=tmp/f"{n}_{t}.txt"
            # Additional last-horizon reporting is harmless; all recorded
            # ratio horizons are divisible by 4 and exponents are unchanged.
            with output.open("w") as f:
                subprocess.run([str(c),str(n),str(t),str(K),"4"],stdout=f,check=True)
            ds[t]=read(output)
        for _,t,M,k,j,L,U in rows:
            a,b=ds[t],ds[t+1]
            assert M==max(t+k-1,t+j) and a[k][2]==L and b[j][3]==U and L>U
            for m in range(t+2,M+1):
                assert bounds(a,n,t,m)[0]>bounds(b,n,t+1,m)[1],(n,t,m)
            print("PASS",n,t,M,L,U,flush=True)
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
def power(a,k):
    r=[1]
    for _ in range(k):r=mul(r,a)
    return r
def shift(p,n):
    return [sum(p[j]*comb(j,i)*n**(j-i) for j in range(i,len(p))) for i in range(len(p))]
def sub(a,b):
    return [(a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def window(tmp):
    build("window_capacity_agent2.cpp",tmp/"win")
    proc=subprocess.run([str(tmp/"win"),"7","6","42"],capture_output=True,text=True,check=True)
    assert proc.stderr.splitlines()[0]=="states 262144"
    polys=[]
    for line in proc.stdout.splitlines():
        m,*p=map(int,line.split());assert m==len(polys) and len(p)==m+1
        polys.append(p)
    assert sum(polys[39])==1513302582475250605775688411
    N=11;t=5;D=[N-t,1];H=[N*(N-t)-t,2*N-t,1];P=mul(D,power([N+1,1],t))
    nc=0
    for m in range(9,40):
        W=shift(polys[m],N-6)
        if m==39:diff=sub(power(H,m),mul(W,power(D,m)))
        else:
            e=m-t-1
            diff=sub(mul(P,power(H,e)),mul(W,power(D,e)))
        assert diff[0]>0 and min(diff)>=0,(m,diff)
        nc+=len(diff)
    assert nc==1339
    print("PASS window 31 polynomials",nc,"coefficients; full constant",diff[0])
if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--max-n",type=int,default=13)
    ap.add_argument("--window-only",action="store_true")
    ap.add_argument("--dense-only",action="store_true")
    args=ap.parse_args()
    with tempfile.TemporaryDirectory() as d:
        tmp=Path(d)
        if not args.dense_only:window(tmp)
        if not args.window_only:dense(tmp,args.max_n)
