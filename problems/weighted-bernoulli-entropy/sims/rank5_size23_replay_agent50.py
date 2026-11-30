#!/usr/bin/env python3
"""Replay size 23. First run rank5_large_replay_agent50.py to generate costs
and establish the prior rank-four envelopes. All arithmetic is exact."""
from pathlib import Path
from collections import defaultdict, Counter
from itertools import product, combinations, combinations_with_replacement
import subprocess as sp
import tempfile
import re
M=10**6
root=Path(__file__).resolve().parent
U=defaultdict(int)
for line in open('/tmp/curvature_cost.txt'):
    n,h,d,c=map(int,line.split());U[n,h]=max(U[n,h],c)
assert all(U[n,h]>0 for n in range(5,53) for h in range(2,n+1))
def det(a,b,c):
    return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
T=[a for a in product((-1,0,1),repeat=3) if any(a) and next(x for x in a if x)>0]
axes=[next(i for i,t in enumerate(T) if t==tuple(int(j==k) for j in range(3))) for k in range(3)]
non=[i for i in range(len(T)) if i not in axes]
cache={};mx=defaultdict(int);num=Counter()
def pair(h):
    d=h-2;den=2**(h-1)
    return (max(69*h+31*d*d,70*h+30*d*d)*10000+den-1)//den
def check(cnt):
    n=sum(cnt)
    if n<17:return
    ts=tuple(i for i,c in enumerate(cnt) if c)
    if ts not in cache:
        piv=next(((T[i],T[j],T[k]) for i,j,k in combinations(ts,3) if det(T[i],T[j],T[k])),None)
        if piv is None:cache[ts]=None
        else:
            a,b,c=zip(*piv);d=det(a,b,c);assert d
            rs=[]
            for z in T:
                x=(det(z,b,c),det(a,z,c),det(a,b,z))
                v=[sum(u*w for u,w in zip(x,T[i])) for i in ts]
                if all(t in (0,d,-d) for t in v):rs.append(tuple(i for i,t in zip(ts,v) if t))
            cache[ts]=rs
    num[n]+=1
    rs=cache[ts]
    if rs is None:return
    hs=[sum(cnt[i] for i in r) for r in rs]
    if min(hs)<2:return
    z=sum(U[n,h] for h in hs)
    z=min([z]+[z-U[n,h]+pair(h) for h in hs])
    mx[n]=max(mx[n],z)
for e in range(5):
    for seq in combinations_with_replacement(non,e):
        if sum(sum(x!=0 for x in T[i])-1 for i in seq)>4:continue
        cnt=[0]*13;load=[0]*3
        for i in seq:
            cnt[i]+=1
            for j,x in enumerate(T[i]):load[j]+=bool(x)
        for a in product(*(range(max(0,2-x),8-x) for x in load)):
            for i,x in zip(axes,a):cnt[i]=x
            check(cnt)
assert [num[n] for n in range(17,22)]==[685,201,49,9,1]
r3=[mx[n] for n in range(17,22)]
assert r3==[2267582,1931823,1658574,1380413,1255499]
def run(args,**kw):return sp.run([str(x) for x in args],check=True,**kw)
def build(src,exe):run(["g++","-O3","-std=c++17",src,"-o",exe])
with tempfile.TemporaryDirectory(prefix="rank5-23-") as tmp:
    t=Path(tmp)
    src=(root/"rank4_sparse_agent50.cpp").read_text().replace("I C[41][41]{};","I C[64][64]{},maxcost[35]{};")
    needle="if(tot<=target){stage=1;return true;}"
    assert needle in src
    src=src.replace(needle,"""I best=tot;for(int i=0;i<Rn;i++)best=min(best,tot-B[i]+P[i]);
  if(best>10000000){
   for(int i=0;i<Rn;i++)for(int j=i+1;j<Rn;j++){I cross=0;for(int l=0;l<Rn;l++)if(normal(rs[i].coef,rs[j].coef,rs[l].coef)!=A{})cross+=B[l];best=min(best,2*unit+cross);}
   for(int i=0;i<Rn;i++)for(int j=i+1;j<Rn;j++)for(int k=j+1;k<Rn;k++){A v=normal(rs[i].coef,rs[j].coef,rs[k].coef);if(v==A{})continue;I cross=0;for(int l=0;l<Rn;l++)if(dot(v,rs[l].coef))cross+=B[l];best=min(best,3*unit+cross);}
  }maxcost[N]=max(maxcost[N],best);
  """+needle).replace('<<" fail "<<fail[n]<<endl;','<<" fail "<<fail[n]<<" maxcost "<<maxcost[n]<<endl;')
    (t/"sparse.cpp").write_text(src);build(t/"sparse.cpp",t/"sparse")
    p=run([t/"sparse",14,7,t/"sparse-fail"],stdout=sp.PIPE,text=True)
    print(p.stdout,flush=True)
    assert not (t/"sparse-fail").read_text().strip()
    A=[int(re.search(r"maxcost (\d+)",line)[1]) for line in p.stdout.splitlines() if line and line[0].isdigit()]
    assert A==[9985922,9940397,9213479,7778887,6688648,5199753,3832210,3369940,2914143,2543866,2194499,2021541]
    E={}
    for n in range(5,53):
        if n<=8:E[n]=4*M
        elif n<=13:E[n]=n*M
        elif n<=25:
            short3=r3[n-17] if 17<=n<=21 else 3*M
            E[n]=max(4*M,A[n-14],3*M+19*U[n,8],short3+28*U[n,8] if n<=21 else 0)
        else:E[n]=max(4*M,3*M+19*U[n,(n+6)//4])
    n=23
    assert max(max(k*M+(94-k)*U[n,9] for k in range(4)),max(E[m]+57*U[n,max(9,n-m)] for m in range(5,n)),4*M+90*U[n,9])==22925405
    for name in ["private_capped","private_recursive","private_sign_fast"]:
        build(root/f"rank5_{name}_agent50.cpp",t/name)
    run([t/"private_capped",23,t/"residual"])
    assert sum(1 for _ in open(t/"residual"))==234264
    run([t/"private_recursive",23,t/"residual",t/"recursive"])
    assert sum(1 for _ in open(t/"recursive"))==229355
    run([t/"private_sign_fast",23,t/"recursive"])
    print("PASS rank-five active size 23")
