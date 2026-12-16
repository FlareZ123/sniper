#!/usr/bin/env python3
"""Exact support replay for the dimension-seven row-centroid theorem."""
from fractions import Fraction as F
from itertools import permutations, product
from functools import lru_cache
from math import factorial, prod
from pathlib import Path
import gzip, json, sys

def comps(n,k):
    if n==1:yield (k,)
    else:
        for i in range(k+1):
            for e in comps(n-1,k-i):yield (i,)+e

def canon(e):
    if len({a%2 for a in e[4:]})!=1 or sum(x>0 for x in e[:4])>2:return None
    return (e[0],)+tuple(sorted(e[1:4],reverse=True))+tuple(sorted(e[4:],reverse=True))
E=sorted({canon(e) for e in comps(7,6)}-{None},reverse=True)
assert len(E)==35

def multin(e):return factorial(sum(e))//prod(factorial(i) for i in e)

@lru_cache(None)
def permavg(v,e):return F(sum(prod(a**b for a,b in zip(w,e)) for w in permutations(v)),6)

def moment(seed):
    a,b,u,p=seed
    return [a**e[0]*permavg(b,e[1:4])*permavg(u,e[4:])*(p if e[4]%2 else 1) for e in E]

def target(r,r2):
    # The independent formal coefficients of r and r^2 are supplied by r,r2.
    q={e:F(0) for e in comps(7,4)}
    signs=[v for v in product((-1,1),repeat=3) if prod(v)==1]
    for e in q:
        if e==(4,0,0,0,0,0,0):q[e]=1;continue
        for i in range(4):
            if any(e[j] for j in range(4) if j!=i):continue
            v=sum(F(multin(e),4)*prod(s[j]**e[j+4] for j in range(3)) for s in signs)
            if i==0:
                if e[0]==3:assert not v;continue
                v*= (1,r,r2)[e[0]]
            q[e]+=v
    y=[]
    for e in E:
        z=F(0)
        for i,j in enumerate(e):
            if j>=2:
                f=list(e);f[i]-=2;z+=q[tuple(f)]*(1 if i<4 else 4)
        y.append(z/multin(e))
    return y

def solve(cols,y):
    # Exact overdetermined Gauss-Jordan; every supplied support is independent.
    n=len(cols);a=[list(row)+[rhs] for row,rhs in zip(zip(*cols),y)];m=len(a)
    assert 0<n<=m and len(y)==m
    for k in range(n):
        p=next(i for i in range(k,m) if a[i][k]);a[k],a[p]=a[p],a[k]
        v=a[k][k];a[k]=[x/v for x in a[k]]
        for i in range(m):
            if i==k or not a[i][k]:continue
            v=a[i][k];a[i]=[x-v*z for x,z in zip(a[i],a[k])]
    assert all(not x for row in a[n:] for x in row)
    w=[row[-1] for row in a[:n]];assert all(x>0 for x in w)
    assert all(sum(wi*vi for wi,vi in zip(w,row))==rhs for row,rhs in zip(zip(*cols),y))
    return w

def main():
    p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('row_centroid16_data.json.gz')
    d=json.loads(gzip.decompress(p.read_bytes()));mesh=list(map(F,d['mesh']))
    assert mesh==sorted(set(mesh)) and mesh[0]==0 and mesh[-1]==1
    ctl={(r,r*r) for r in mesh}|{((r+s)/2,r*s) for r,s in zip(mesh,mesh[1:])}
    seeds=[]
    for a,b,u,p in d['seeds']:
        a=F(a);b=tuple(map(F,b));u=tuple(u)
        assert len(b)==len(u)==3 and p in (-1,1) and all(type(x)==int and x>=0 for x in u)
        assert (a!=0)+sum(x!=0 for x in b)<=2 and (a or any(b) or any(u))
        seeds.append(moment((a,b,u,p)))
    seen=set();count=0
    for a,b,ids in d['supports']:
        a,b=F(a),F(b);assert (a,b) in ctl-seen;seen.add((a,b))
        assert len(ids)==len(set(ids)) and all(type(i)==int and 0<=i<len(seeds) for i in ids)
        w=solve([seeds[i] for i in ids],target(a,b));count+=len(w)
    assert seen==ctl
    print('PASS:',len(mesh)-1,'intervals;',len(ctl),'controls;',count,'strict rational orbit weights;',35*len(ctl),'exact identities')
if __name__=='__main__':main()
