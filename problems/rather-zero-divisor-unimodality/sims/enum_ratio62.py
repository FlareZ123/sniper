#!/usr/bin/env python3
"""Enumerate n/tau(n)^2 < max(9*p^2,16*(omega+1)^2,128*p)
for p<=47, omega<=10. Exact arithmetic and proved pruning bounds.
Usage: python3 enum_ratio62.py OUTPUT.json
"""
from math import isqrt
from collections import Counter
from coarse62 import coarse

HMAX=19881
PMAX=12*HMAX
sv=bytearray(b'\x01')*(PMAX+1);sv[:2]=b'\x00\x00'
for q in range(2,isqrt(PMAX)+1):
    if sv[q]:sv[q*q::q]=b'\x00'*(((PMAX-q*q)//q)+1)
P=[q for q in range(2,PMAX+1) if sv[q]]
MIN=[(4,9) if q==2 else (3,4) if q==3 else (q,4) for q in P]

def minprod(i,r):
    a=b=1
    for j in range(i,i+r):
        x,y=MIN[j];a*=x;b*=y
    return a,b

def enumerate_all():
    seen=0;bad=[];maxn=0;stats=Counter();visits=0
    for pi,p in enumerate(P):
        if p>47:break
        for k in range(2,11):
            H=max(9*p*p,16*(k+1)**2,128*p)
            def rec(i,r,N,T,Omega,fac,first=False):
                nonlocal seen,maxn,visits
                visits+=1
                if r==0:
                    if Omega>=4 and N.bit_length()<=T and N<H*T*T:
                        seen+=1;maxn=max(maxn,N)
                        if not coarse(N,p,k,T)[0]:
                            bad.append((N,tuple(fac),T));stats[p,k]+=1
                    return
                stop=i+1 if first else len(P)-r+1
                for j in range(i,stop):
                    if j+r>len(P):break
                    q=P[j];u,v=minprod(j,r)
                    if N*u>=H*T*T*v:break
                    u,v=minprod(j+1,r-1)
                    qp=q;e=1
                    while True:
                        N2=N*qp;T2=T*(e+1)
                        if N2*u<H*T2*T2*v:
                            rec(j+1,r-1,N2,T2,Omega+e,fac+[(q,e)])
                        elif q>=3 or e>=2:break
                        e+=1;qp*=q
            rec(pi,k,1,1,0,[],True)
    print('ratio enumerated',seen,'max n',maxn,'coarse failures',len(bad),'max failure',max(x[0] for x in bad),'visits',visits,flush=True)
    assert seen==353457 and maxn==5354228880 and len(bad)==38150
    assert max(x[0] for x in bad)==24504480
    return bad
if __name__=='__main__':
    import json,sys
    with open(sys.argv[1],'w') as f:json.dump(enumerate_all(),f)
