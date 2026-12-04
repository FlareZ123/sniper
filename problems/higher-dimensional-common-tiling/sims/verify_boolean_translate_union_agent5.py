#!/usr/bin/env python3
"""Exact replay of Boolean translate-union line/coordinate-plane obstructions."""
from collections import Counter
from functools import reduce
from itertools import product
from math import gcd
import base64, hashlib, zlib
from overlap_edit_distance_agent49 import ENCODED, D0

def add(p,d,s=1):return tuple(x+s*y for x,y in zip(p,d))
def neg(v):return tuple(-x for x in v)
def prim(v):
    g=reduce(gcd,v)
    return tuple(x//g for x in v) if g else None
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def cross(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def canon(v):return v if next(x for x in v if x)>0 else neg(v)

def lift(b,c):
    raw=zlib.decompress(base64.b64decode(ENCODED,validate=True))
    assert hashlib.sha256(raw).hexdigest()=='4203389f1b0ceee671cd66a0bf449f4d3b7a7b99bfc027190ad4bcb6eca44932'
    grid=list(product(range(-4,5),range(-32,33),range(-5,6)))
    assert len(raw)==(len(grid)+7)//8
    assert all(not(raw[i//8] & (1<<(i%8))) for i in range(len(grid),8*len(raw)))
    original={p for i,p in enumerate(grid) if raw[i//8] & (1<<(i%8))}
    assert len(original)==1248
    ds=((1,0,0),(0,1,0),(0,0,1),(1,b,0),(0,c,1))
    adj={p:[] for p in original}
    for d,e in zip(D0,ds):
        remaining=set(original)
        for p in sorted(original,key=lambda p:(dot(p,d),p)):
            if p not in remaining:continue
            q=add(p,d);assert q in remaining
            remaining.remove(p);remaining.remove(q)
            adj[p].append((q,e));adj[q].append((p,neg(e)))
        assert not remaining
    root=min(original);pos={root:root};stack=[root]
    while stack:
        p=stack.pop()
        for q,d in adj[p]:
            t=add(pos[p],d)
            if q in pos:assert pos[q]==t
            else:pos[q]=t;stack.append(q)
    assert set(pos)==original
    return Counter(pos.values()),ds

def odd_runs(C,ds):
    for i,d in enumerate(ds):
        for p in sorted(C):
            if add(p,d,-1) in C:continue
            q=p;n=0
            while q in C:q=add(q,d);n+=1
            if n%2:yield i,p,n

def endpoint_set(C,ds,run):
    i,p,k=run;d=ds[i];assert k>0 and k%2
    assert all(add(p,d,j) in C for j in range(k))
    ends=[add(p,d,-1),add(p,d,k)]
    assert all(e not in C for e in ends)
    A={prim(add(e,q,-1)) for e in ends for q in C}
    assert None not in A
    return A

def plane_possible(n,sets):
    relevant=[]
    for A in sets:
        B={v for v in A if dot(n,v)==0}
        if not B:return False
        if any(neg(v) in B for v in B):continue
        relevant.append(B)
    if not relevant:return True
    # Infinitesimal perturbation of both sides of each critical ray.
    for v in set.union(*relevant):
        h=cross(n,v)
        for s in (-1,1):
            H=tuple(s*x for x in h)
            for t in (-1,1):
                if all(any(dot(H,w)>0 or dot(H,w)==0 and t*dot(v,w)>0 for w in A) for A in relevant):
                    return True
    return False

# Each entry: support size, odd counts in D order, explicit run certificate,
# expected cumulative intersection sizes, coordinate-plane possible flags.
DATA={
1:(697,(17,59,41,17,7),[(1,(0,-29,-5),3),(0,(2,-19,5),3),(2,(-3,-31,-5),7)],(888,14,0),(False,False,False)),
2:(951,(19,73,27,19,25),[(1,(-4,-29,-2),5),(1,(4,-12,4),5),(0,(-4,-23,-2),9)],(1242,26,0),(False,False,True)),
3:(1132,(20,48,16,20,36),[(1,(-4,-30,0),7),(1,(4,-6,0),7),(0,(-4,-20,-1),9)],(1535,40,0),(False,True,True)),
4:(1230,(6,18,2,6,18),[(1,(-3,-25,1),11),(4,(3,-19,-5),7),(0,(-4,-16,-1),9),(3,(-3,-24,1),7),(2,(-1,-12,-3),7),(0,(-4,-4,1),9)],(1741,127,29,6,1,0),(False,True,True))}
def main():
    for b,(mass,counts,cert,sizes,planes) in DATA.items():
        M,ds=lift(b,b+1);C=set(M);assert len(C)==mass and sum(M.values())==1248
        runs=list(odd_runs(C,ds))
        assert tuple(sum(r[0]==i for r in runs) for i in range(5))==counts
        A=None
        for run,k in zip(cert,sizes):
            assert run in runs
            B=endpoint_set(C,ds,run);A=B if A is None else A&B;assert len(A)==k
        assert A==set()
        sets=[endpoint_set(C,ds,run) for run in runs]
        if b==4:
            assert set.intersection(*[{canon(v) for v in A} for A in sets])=={(1,-1,-1),(1,0,-1),(1,4,1),(1,5,1)}
        flags=tuple(plane_possible(n,sets) for n in ((1,0,0),(0,1,0),(0,0,1)))
        assert flags==planes,(b,flags,planes)
        print((b,b+1),mass,counts,sizes,flags,'PASS')
if __name__=='__main__':main()
