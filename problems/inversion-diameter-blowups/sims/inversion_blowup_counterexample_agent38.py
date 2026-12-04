#!/usr/bin/env python3
"""Independent exact enumeration of the 7-vertex counterexample.

Vertices a,b,c,d,e,p,q are 0,...,6. Matrix columns are integer bit vectors.
The two leaf labels are I_2, equivalent to rank(U_b)=rank(U_c)=2.
The other six edge labels are checked directly. No SAT dependency.
"""
from itertools import product

EDGES=((0,1),(0,2),(1,2),(0,3),(0,4),(3,4),(1,5),(2,6))
ZERO=(0,0,0,0)
I=(1,0,0,1)
P=(1,0,0,0)
Q=(0,0,0,1)
R=(0,0,1,0)

def dot(x,y): return (x&y).bit_count()&1

def gram(u,v): return tuple(dot(x,y) for x in u for y in v)

def rank2(u): return all(u) and u[0]!=u[1]

def scalar_all():
    seen={sum(dot(w[u],w[v])<<i for i,(u,v) in enumerate(EDGES)) for w in product(range(4),repeat=7)}
    assert len(seen)==1<<len(EDGES)
    seen1={sum(dot(w[u],w[v])<<i for i,(u,v) in enumerate(EDGES)) for w in product(range(2),repeat=7)}
    assert len(seen1)<1<<len(EDGES)
    return len(seen),len(seen1)

def witness(d):
    vecs=range(1<<d)
    mats=list(product(vecs,repeat=2))
    full=[u for u in mats if rank2(u)]
    eligible=0
    tested=0
    # The two root edge blocks P,Q jointly force rank(U_a)=2.
    for a in full:
        kb=[u for u in full if gram(a,u)==ZERO]
        bc=next(((b,c) for b in kb for c in kb if gram(b,c)==ZERO),None)
        if bc is None:continue
        eligible+=1
        ds=[u for u in mats if gram(a,u)==P]
        es=[u for u in mats if gram(a,u)==Q]
        for x,y in product(ds,es):
            tested+=1
            if gram(x,y)==R:
                b,c=bc
                p=next(u for u in mats if gram(b,u)==I)
                q=next(u for u in mats if gram(c,u)==I)
                ans=(a,b,c,x,y,p,q)
                assert tuple(gram(ans[u],ans[v]) for u,v in EDGES)==(ZERO,ZERO,ZERO,P,Q,R,I,I)
                return ans,eligible,tested
    return None,eligible,tested

if __name__=='__main__':
    print('scalar labelings in dimension 2 and 1:',scalar_all())
    ans,eligible,tested=witness(4)
    assert ans is None
    print('dimension-4 witness impossible; eligible root matrices:',eligible,'tested neighbor pairs:',tested)
    ans,eligible,tested=witness(5)
    assert ans is not None
    print('same witness realizable in dimension 5:',ans)
    print('PASS: d1=2, d2>=5')
