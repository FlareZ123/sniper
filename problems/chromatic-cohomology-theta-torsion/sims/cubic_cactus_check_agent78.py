#!/usr/bin/env python3
"""Literal integer checks for the A3 rooted J_a closure theorem."""
from collections import Counter
from itertools import product
import random
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form
from cactus_profile_agent78 import (presentation, local_intervals, block_generators,
                            literal_edges, module, block_lengths, poly_mul)


def smith(m,n,edges,thresholds):
    rows,cols=presentation(m,(m,)*n,edges)
    f=Counter(); tau=Counter()
    for g,basis in rows.items():
        cs=[dict(c) for c in cols[g]]
        for i,v in enumerate(basis):
            if any(x>=a for x,a in zip(v,thresholds)): cs.append({i:m})
        live=set(range(len(basis))); units=0
        while True:
            p=next(((j,i,v) for j,c in enumerate(cs) for i,v in c.items() if abs(v)==1),None)
            if p is None: break
            j,i,v=p; pc=cs.pop(j); units+=1; live.remove(i)
            for c in cs:
                a=c.pop(i,0)*v
                if a:
                    for k,b in pc.items():
                        if k==i: continue
                        z=c.get(k,0)-a*b
                        if z: c[k]=z
                        else: c.pop(k,None)
            cs=[c for c in cs if c]
        ds=[]
        if cs and live:
            D=smith_normal_form(Matrix([[c.get(i,0) for c in cs] for i in sorted(live)]),domain=ZZ)
            ds=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
        assert all(d==1 or d==3 for d in ds),(n,edges,thresholds,g,ds)
        f[g]=len(basis)-units-len(ds); tau[g]=sum(d==3 for d in ds)
    return +f,+tau


def predicted_local(n,caps):
    a=Counter(local_intervals(3,caps)) if min(caps)>0 else Counter()
    starts=Counter()
    for (k,s),v in a.items(): starts[s]+=v
    for s,c in block_generators(3,n).items():
        assert c>=starts[s]
        if c>starts[s]: a[0,s]=c-starts[s]
    return a


def group_of_j(a,b):
    f=Counter(); tau=Counter()
    for (k,s),v in a.items():
        k=min(k,b)
        for i in range(3): (f if i<k else tau)[s+i]+=v
    return +f,+tau


def test_local(n,caps):
    edges=((0,1),) if n==2 else tuple((i,(i+1)%n) for i in range(n))
    a=predicted_local(n,caps)
    for b in range(4):
        expect=group_of_j(a,b)
        assert smith(3,n,edges,(b,)+caps)==expect,(n,caps,b,expect)
    return 4


def test_tree(t):
    n,edges=literal_edges(t); a=Counter(module(3,t)); starts=Counter()
    for (k,s),v in a.items(): starts[s]+=v
    p=Counter({0:1})
    for k in block_lengths(t): p=poly_mul(p,block_generators(3,k))
    for s,c in p.items():
        assert c>=starts[s]
        if c>starts[s]: a[0,s]=c-starts[s]
    for b in range(4): assert smith(3,n,edges,(b,)+(3,)*(n-1))==group_of_j(a,b)
    return 4

if __name__=='__main__':
    rng=random.Random(78); ct=0
    for n in range(2,6):
        pats=list(product(range(4),repeat=n-1)) if n<=4 else list(product(range(1,4),repeat=n-1))+[(0,3,3,3)]
        for caps in pats: ct+=test_local(n,caps)
        print('local n',n,'patterns',len(pats),'cumulative comparisons',ct,flush=True)
    pats=[tuple(rng.randrange(1,4) for _ in range(5)) for _ in range(24)]
    for caps in pats: ct+=test_local(6,caps)
    V=(); tri=((V,V),); edge=((V,),)
    trees=[((V,V),(V,V)),((tri,V),),((V,V,V),(V,)),((V,V),(V,)),((edge,V),),((tri,edge),)]
    for t in trees: ct+=test_tree(t)
    print('PASS literal Smith/graded root J_a predictions',ct)
