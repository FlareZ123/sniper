#!/usr/bin/env python3
"""Exact rational lower anchor for corank <=8 at R=81/20.
Reads the previously published finite-rank residual polynomials, not a fresh search.
"""
from fractions import Fraction as Q
from math import comb, gcd
from functools import reduce
from pathlib import Path
import ast,json,re
here=Path(__file__).resolve().parent
r=Q(20,81)
U=[10**12,939033683889,881784259479,518518518518,424691358024,
   328395061728,241975308641,158024691358,79012345679]
G=[10**6,939033,881783,518518,424691,328395,241975,158024,79012]
old_R=[None,None,None,Q(39,20),Q(233,100),Q(68,25),Q(307,100),Q(341,100),Q(373,100)]
old_a=[0,0,0,490779,124930,60816,93253,10251,42371]
def mul(p,q):
    a=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): a[i+j]+=x*y
    return a
def norm(p):
    return sum(abs(x)*r**i for i,x in enumerate(p))
def inverse_margin(p,s):
    assert p[0]==1
    b=[1]
    for j in range(1,s+1):
        b.append(-sum(p[i]*b[j-i] for i in range(1,min(j,len(p)-1)+1)))
    d=mul(p,b); d[0]-=1
    return (1-norm(d))/norm(b)
def theta(h):
    p=[(-1)**j*comb(h,j) for j in range(h+1)]
    p[1]+=1
    return p
def schur(p,N,D):
    a=[v*N**(len(p)-1-i)*D**i for i,v in enumerate(p)]
    while len(a)>1:
        x,y=a[0],a[-1]
        if abs(y)>=abs(x):return -1 if abs(y)>abs(x) else 0
        a=[x*z-y*t for z,t in zip(a,a[::-1])][:-1]
        g=reduce(gcd,a);assert g>0
        a=[z//g for z in a]
    return int(a[0]!=0)
def main():
    s=(here/'CorankScalar11.lean').read_text()
    history={b:ast.literal_eval(re.search(r'theorem schurExceptions'+str(b)+r' : \((\[\[.*?\]\]) : List',s).group(1)) for b in range(3,8)}
    history[3].append([1,0,-4,-2,3,2]) # K4 exception, below the new target.
    history[8]=json.loads((here/'rank8-exceptions.json').read_text())
    assert [len(history[b]) for b in range(3,9)]==[3,6,6,14,41,86]
    for b in range(1,9):
        h=b+1; u=Q(U[b],10**12)
        assert (1-r*r)**b>=u
        if b<8:
            raw=sum(comb(h,j)*sum(r**(2*j-i) for i in range(1,j)) for j in range(2,h+1))
            assert 1-raw>=u
        else:
            raw=sum((comb(h-1,j)+r*comb(h-1,j-1))*sum(r**(2*j-i) for i in range(1,j)) for j in range(2,h+1))
            assert 1-raw>=u
            p=mul([comb(h-1,i) for i in range(h)],theta(h))
            assert inverse_margin(p,16)>=u
        if b>=3:
            assert 1-old_R[b]/Q(81,20)>=u
            assert Q(G[b-1],10**6)-Q(old_a[b],2*10**6)>=u
            orders=[]
            for p in history[b]:
                j=next(s for s in (0,2,4,8,16,32) if inverse_margin(p,s)>=u)
                orders.append(j)
            print('rank',b,'inverse order counts',{j:orders.count(j) for j in sorted(set(orders))})
        assert G[b]<=G[b-1]
        assert all(U[j]*G[b-j]>=10**12*G[b] for j in range(1,b+1))
    assert schur(theta(10),81,20)==-1
    print('positive anchor',Q(G[8],10**6),'and strict theta-10 exterior witness')
if __name__=='__main__': main()
