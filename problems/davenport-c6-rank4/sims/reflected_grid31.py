#!/usr/bin/env python3
"""Exact reflected-grid exclusions for small exterior blocks; no numerical rank tests."""
from itertools import product
from functools import reduce
from operator import xor
from parity_grid31 import grid,monomial,solve
from grid_transport31 import SHAPES

POINTS=tuple(product(range(5),repeat=3))
G=4
EXT=set(range(5,16))
CASES=(
 # removed length, types with odd removed multiplicity, exterior extra masks
 (2,(),((5,6),(5,6,7))),
 (2,(8,12),((5,6),(5,6,7),(5,9,10,11))),
 (3,(5,6,7),((8,),(8,9,10),(8,12),(9,10,11,12))),
 (3,(5,9,12),((6,7),)),
)
PAIR=(
 '002 011 014 023 032 041 101 104 110 113 140 142 401 410 412 442',
 '011 014 041 101 104 110 113 124 131 140 142 214 241 244 311 401 410 412 421 424 442',
 '011 014 041 101 104 401',
)
CROSS=('001 010 042','001 010 100 114 141 411','001')
# The good-triple filter equals the earlier uncentered degree-five pair filter.
from grid_pairs31 import LAM2
TRIPLE=[{u for u in POINTS if (sum(u)%5==0 and any(u)) or u in LAM2[s]} for s in range(3)]

def parity(a,b):return (a&b).bit_count()%2

def bounds(r,T,S):
    O=EXT-set(T);assert set(S)<=O
    B=9-(r-len(T))//2;b=reduce(xor,T,0);sign=(B+len(S))%2
    d=[-1]*4
    for a in range(16):
        z=16-B-sum((j in S)!=bool(parity(a,j)) for j in O)
        p=(sign+parity(a,G^b))%2;z-=(z-p)%2
        i=2*parity(a,b)+p;d[i]=max(d[i],z)
    return d

def system(s,u,d):
    v,mu=SHAPES[s];pts=sorted(grid(v,mu));sig=tuple((mu[i]+(v[i] if v else 0))%5 for i in range(3))
    mons=[(b,a) for b in range(2) for a in POINTS if sum(a)<=d[2*b+sum(a)%2]]
    A=[];rhs=[]
    for q in range(2):
        for t in pts:
            x=tuple((t[i]-3*sig[i]+(q-3)*u[i])%5 for i in range(3))
            A.append([monomial(x,a)*(-1 if b*q else 1)%5 for b,a in mons]);rhs.append(int(q==0 and t==(0,0,0)))
    return A,rhs

def check(s,u,bs,allowed):
    for d in bs:
        A,rhs=system(s,u,d)
        f=solve(A,rhs)
        if f is None:
            assert not allowed,(s,u,d)
            rows=list(zip(*A))+[rhs];target=[0]*(len(rows)-1)+[1]
            w=solve(rows,target);assert w is not None
            assert all(sum(a*b for a,b in zip(row,w))%5==r for row,r in zip(rows,target))
            return False
        assert all(sum(a*b for a,b in zip(row,f))%5==r for row,r in zip(A,rhs))
    assert allowed,(s,u)
    return True

def parse(x):return {tuple(map(int,u)) for u in x.split()}

if __name__=='__main__':
    for i,(r,T,SS) in enumerate(CASES):
        bs=[bounds(r,T,S) for S in SS]
        print('case',i,'bounds',bs,flush=True)
        for s in range(3):
            allow=parse(PAIR[s]) if i==0 else parse(CROSS[s]) if i in (1,2) else TRIPLE[s]
            n=sum(check(s,u,bs,u in allow) for u in POINTS)
            assert n==len(allow)
            print('shape',s,'survivors',n,'dual obstructions',125-n,flush=True)
