#!/usr/bin/env python3
"""Exact scalar C2/C4/C8 census for central r=39, all normalized lifts."""
from itertools import product
from math import comb
M,R=78,39
N=comb(M,R)
assert N%16==0 and N%32!=0
assert [j for j in range(R+1) if comb(M-j,R-j)%2][0]==15

def exact(n):
    q=len(n); f=[[0]*q for _ in range(R+1)]; f[0][0]=1; t=0
    for x,c in enumerate(n):
        for _ in range(c):
            t+=1
            for k in range(min(t,R),0,-1):
                for y,a in enumerate(f[k-1]):f[k][(y+x)%q]+=a
    return f[R]==[N//q]*q

def coef(n,p,w):
    f=[1]+[0]*R;t=0
    for x,c in enumerate(n):
        a=pow(w,x,p)
        for _ in range(c):
            t+=1
            for k in range(min(t,R),0,-1):f[k]=(f[k]+a*f[k-1])%p
    return f[R]

def lifts(n,p,w):
    d=len(n); assert pow(w,d,p)==p-1
    bounds=[range(c//2+1 if s<2 else c+1) for s,c in enumerate(n)]
    out=[]
    for c in product(*bounds):
        nn=tuple(u-v for u,v in zip(n,c))+c
        if coef(nn,p,w)==0 and exact(nn):out.append(nn)
    return out

for b in (15,31):
    n=(78-b,b)
    s4=lifts(n,97,22) # 22^2=-1 mod97
    print('B',b,'C4',s4,flush=True)
    assert s4==([(32,8,31,7)] if b==15 else [(24,16,23,15)])
    s8=lifts(s4[0],97,33) # 33^4=-1 mod97
    print('C8',len(s8),s8,flush=True)
    low=[(n[s%2]-3)//4 for s in range(4)]
    assert all(v>=low[s%4] for a in s8 for s,v in enumerate(a))
    if b==31:
        predicted=[]
        a=s4[0]
        for c in product(*(range(low[s],min(a[s]-low[s],a[s]//2 if s<2 else a[s])+1) for s in range(4))):
            predicted.append(tuple(u-v for u,v in zip(a,c))+c)
        assert set(s8)==set(predicted) and len(s8)==16
print('PASS: scalar dyadic bounds and all 16 B31 C8 profiles.')
