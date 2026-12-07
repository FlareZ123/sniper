#!/usr/bin/env python3
"""Exact checks of the all-m cube and pentagonal star-algebra formulas."""
from itertools import combinations, product
from collections import Counter
from math import comb, gcd
import argparse
import star_module63 as sm
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

def fast_smith(n, rows):
    piv={}; order={}; todo=[dict(r) for r in rows]; deferred=[]
    while True:
        changed=False
        for row in todo:
            while True:
                keys=[k for k in row if k in piv]
                if not keys: break
                k=min(keys,key=order.__getitem__); c=row.pop(k)
                for j,v in piv[k].items():
                    nv=row.get(j,0)-c*v
                    if nv: row[j]=nv
                    else: row.pop(j,None)
            if not row: continue
            k=next((k for k,v in row.items() if abs(v)==1),None)
            if k is None: deferred.append(row); continue
            c=row.pop(k); order[k]=len(piv); piv[k]={j:c*v for j,v in row.items()}; changed=True
        if not changed: break
        todo,deferred=deferred,[]
    cols=sorted(set().union(*(set(r) for r in deferred))) if deferred else []
    if not cols: return n-len(piv),()
    mat=Matrix([[r.get(c,0) for c in cols] for r in deferred])
    diag=smith_normal_form(mat,domain=ZZ)
    ds=[abs(int(diag[i,i])) for i in range(min(diag.shape)) if diag[i,i]]
    return n-len(piv)-len(ds),tuple(sorted(d for d in ds if d>1))

sm.smith=fast_smith
CUBE=tuple(combinations(range(4),3))
C10=tuple(tuple((i+j)%5 for j in range(3)) for i in range(5))
# u1,u2,u3,u4,z0,z1,z2,z3,z4 have indices 0,...,8; u0 is zero.
VAL={
    (0,0,5):2,
    (0,1,5):2,
    (0,2,2):1,
    (0,2,5):2,
    (0,4,5):2,
    (0,5,5):4,
    (1,1,5):2,
    (1,1,6):1,
    (1,2,2):1,
    (1,2,5):2,
    (1,2,6):1,
    (1,3,3):1,
    (1,3,6):1,
    (1,4,5):2,
    (1,5,5):4,
    (1,5,6):1,
    (1,6,6):2,
    (2,2,5):3,
    (2,2,6):1,
    (2,4,5):2,
    (2,5,5):4,
    (2,5,6):1,
    (2,6,6):1,
    (3,3,6):1,
    (3,5,6):-1,
    (3,6,6):1,
    (4,4,5):2,
    (4,5,5):4,
    (5,5,5):6,
    (5,5,6):1,
    (6,6,6):2,
}
def val(*xs):return 0 if None in xs else VAL.get(tuple(sorted(xs)),0)
def terminal(i):return None if i%5==0 else i%5-1

def algebra():
    count=0
    for i in range(5):
        z=i+4
        for j,k in combinations(range(3),2):
            a,b=terminal(i+j),terminal(i+k)
            for q in range(9):
                assert val(z,z,q)-val(z,a,q)-val(z,b,q)+val(a,b,q)==0
                count+=1
    assert all(val(i,i,i)==0 for i in range(4))
    assert val(0,2,2)-val(0,0,2)==1
    for triples,n,target in [(CUBE,4,11),(C10,5,35)]:
        weights=Counter()
        for coloring in product(range(3),repeat=n):
            if any(len({coloring[i] for i in F})==3 for F in triples):continue
            k=len(set(coloring));assert k<=2
            weights[k]+=2**sum(len({coloring[i] for i in F})==1 for F in triples)
        assert weights[1]==3*2**len(triples) and weights[2]==6*target
    print('PASS',count,'literal cubic rows, four pure cubes, unit detector, both generic partition sums',flush=True)

def add(*ps):
    r=Counter()
    for p in ps:r.update(p)
    return r

def mul(p,q):
    r=Counter()
    for a,b in p.items():
        for c,d in q.items():r[a+c]+=b*d
    return r

def shift(p,k,c=1):return Counter({j+k:c*a for j,a in p.items()})
def binary(m,n):
    W=Counter({i:1 for i in range(m)});V=Counter({i:1 for i in range(m-1)})
    return mul(W,add({0:1},mul({i:comb(n-1,i) for i in range(1,n)},V)))

def prediction(m,typ):
    W=Counter({i:1 for i in range(m)});W2=mul(W,W)
    if typ=='cube':return add(binary(m,4),shift(W2,1,4),shift(W,2,6),shift(W,3,4),shift(W,4)),{}
    p=add(binary(m,5),shift(binary(m,3),1,5),shift(W2,2,5),shift(W,2,5),shift(W,3,10),shift(W,4,5),shift(W,5))
    p.update({i+3:1 for i in range(m-2)})
    return p,{m+1:(comb(m,2),),m+2:(m//gcd(m,2),)}

def check(m,typ,targets):
    F,n=(CUBE,4) if typ=='cube' else (C10,5)
    p,t=prediction(m,typ)
    ds=sorted(t) if targets else range(max(max(p),max(t,default=0))+2)
    for d in ds:
        r=sm.module(n,F,m-1,d);assert r==(p[d],t.get(d,())),(m,typ,d,r,p[d],t.get(d,()))
    print('PASS',typ,m,len(ds),'Smith grades; full predicted active rational rank',sum(p.values()),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('part',choices=['algebra','cube','c10']);ap.add_argument('--m',type=int,nargs='+',default=[3]);ap.add_argument('--targets',action='store_true');a=ap.parse_args()
    if a.part=='algebra':algebra()
    else:
        for m in a.m:check(m,a.part,a.targets)
