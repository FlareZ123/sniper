#!/usr/bin/env python3
"""Exact rational certificate for eight-coordinate cyclic parity sextics.
No external numerical solver is used. Data file: sign8_agent35.txt.
"""
from fractions import Fraction as F
from itertools import combinations, product
from collections import Counter
from math import prod, isqrt
from pathlib import Path
C={0,51,85,102,153,170,204,255}
CUTS=[((-24,0,24,17,0,0),17),((0,2,0,-1,0,0),1),
      ((24,0,-24,17,0,0),17),((2,-2,2,-1,0,0),1),
      ((1,1,-2,-1,0,0),1),((-2,1,1,-1,0,0),1)]
for j,k in [(0,4),(2,4),(1,5)]:
    for s in (-1,1):
        a=[0]*6;a[j]=-1;a[k]=s;CUTS.append((tuple(a),0))
CUTS += [((0,0,0,-1,2,-1),0),((0,0,0,-1,-2,-1),0),((0,0,0,-1,0,1),0)]
CUTS += [((2*s,-2,-2*s,1,0,2*t),1) for s,t in product((-1,1),repeat=2)]

def solve(a,b):
    # Fraction-free elimination followed by exact back-substitution.
    m=[list(row)+[rhs] for row,rhs in zip(a,b)]
    n=len(m);div=1
    for i in range(n-1):
        p=next((j for j in range(i,n) if m[j][i]),None)
        if p is None:return None
        m[i],m[p]=m[p],m[i]
        v=m[i][i]
        for j in range(i+1,n):
            c=m[j][i]
            for k in range(i+1,n+1):
                x=v*m[j][k]-c*m[i][k]
                assert x%div==0
                m[j][k]=x//div
            m[j][i]=0
        div=v
    if not m[-1][-2]:return None
    z=[F(0)]*n
    for j in range(n-1,-1,-1):
        z[j]=(F(m[j][-1])-sum(m[j][k]*z[k] for k in range(j+1,n)))/m[j][j]
    return tuple(z)

def vertices():
    vs=set()
    for ids in combinations(range(len(CUTS)),6):
        x=solve([CUTS[i][0] for i in ids],[CUTS[i][1] for i in ids])
        if x is not None and all(sum(v*w for v,w in zip(a,x))<=b for a,b in CUTS):vs.add(x)
    return vs

def sym(v):
    a,b,c,h,d,e=v
    return {(a,b,c,h,d,e),(c,b,a,h,d,e),(a,b,c,h,-d,e),(c,b,a,h,-d,e)}

def compositions(n,d):
    if n==1:yield (d,);return
    for k in range(d+1):
        for e in compositions(n-1,d-k):yield (k,)+e

def parity(e):return sum((a%2)<<i for i,a in enumerate(e))

def basis(d):
    return sorted({tuple(sorted({e[i:]+e[:i] for i in range(8)}))
                   for e in compositions(8,d) if parity(e) in C})

def lap(orb):
    ans=Counter()
    for e in orb:
        for i,k in enumerate(e):
            if k>=2:
                u=list(e);u[i]-=2;ans[tuple(u)]+=k*(k-1)
    return ans

def unpack(s):
    kind=s[0];fields=s[1:].split(',');y=tuple({'a':-1,'b':-2}.get(ch,int(ch) if ch.isdigit() else 0) for ch in fields[0])
    assert len(y)==8 and any(y)
    if kind=='i':assert len(fields)==1;return kind,y,0,0
    assert all(v>=0 for v in y)
    if kind=='e':assert len(fields)==1;return kind,y,0,0
    assert kind=='c' and len(fields)==3
    w,sgn=map(int,fields[1:]);assert w in C and w and sgn in (-1,1)
    v=prod(y[i] for i in range(8) if w>>i&1);r=isqrt(v);assert r*r==v
    return kind,y,w,sgn*r

def eval_monomial(u,atom):
    kind,y,w,r=atom
    if kind=='i':return prod(v**k for v,k in zip(y,u))
    p=parity(u)
    if p!=0 and (kind!='c' or p!=w):return 0
    return prod(v**(k//2) for v,k in zip(y,u))*(1 if p==0 else r)

def value(orb,atom):return sum(eval_monomial(e,atom) for e in orb)

def data():
    p=Path(__file__).with_name('sign8_agent35.txt')
    for line in p.read_text().splitlines():
        v,atoms=line.split('|');yield tuple(map(F,v.split())),[(F(w),unpack(s)) for w,s in (t.split(':') for t in atoms.split())]

def main():
    ds=list(data());vs=vertices();assert len(CUTS)==19 and len(vs)==36 and len(ds)==19
    assert vs==set().union(*(sym(v) for v,_ in ds))
    b6,b4=basis(6),basis(4)
    assert len(b6)==21 and len(b4)==7
    assert [len(q) for q in b4]==[8,8,8,8,4,4,2]
    for v,atoms in ds:
        q=(F(1),*v)
        assert all(w>0 for w,_ in atoms)
        for orb in b6:
            target=sum(lap(orb)[r[0]]*len(r)*c for r,c in zip(b4,q))
            lhs=sum(w*value(orb,a) for w,a in atoms)
            assert lhs==target,(v,orb,lhs,target)
    print('PASS:',len(vs),'exact vertices,',len(ds),'representatives,',len(ds)*len(b6),'positive quadrature identities,',sum(len(a) for _,a in ds),'atoms')

if __name__=='__main__':main()
