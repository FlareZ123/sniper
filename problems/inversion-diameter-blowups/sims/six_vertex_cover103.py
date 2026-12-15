#!/usr/bin/env python3
"""Exact labelled six-vertex cone cover. No graph atlas dependency."""
from itertools import permutations, product, combinations
E=list(combinations(range(6),2)); FULL=(1<<15)-1
M2=[29448,21106,12857,28711,22232,32152]
M3=[23431,31545,31219,4095]
B2=[(28700,4116),(1768,104),(4653,4136),(8302,8232)]
B3=[(5871,106),(5885,720),(22142,568),(15165,6408),(7099,6161),(22387,4625)]
P=list(permutations(range(6)))
INDEX={e:i for i,e in enumerate(E)}
P_INDEX=[[INDEX[tuple(sorted((p[i],p[j])))] for i,j in E] for p in P]
def relabel(m,pidx):return sum(1<<pidx[i] for i in range(15) if (m>>i)&1)
def orbit(m):return {relabel(m,pidx) for pidx in P_INDEX}
def subsets(m):
    n=m
    while True:
        yield n
        if n==0:break
        n=(n-1)&m

def cover(M,B,d):
    good=set();bad=set()
    for m in M:
        for p in orbit(m): good.update(subsets(p))
    for m,l in B:
        assert l&m==l
        for p in orbit(m):bad.update(p|s for s in subsets(FULL^p))
    assert good.isdisjoint(bad)
    assert len(good|bad)==1<<15
    patterns={sum((((v[i]&v[j]).bit_count()&1)<<e) for e,(i,j) in enumerate(E))
              for v in product(range(1<<d),repeat=6)}
    for m,l in B: assert all((p&m)!=l for p in patterns),(d,m,l)
    for m in M: assert len({p&m for p in patterns})==1<<m.bit_count(),(d,m)
    print(f'd={d}: {len(patterns)} K6 scalar patterns, {len(good)} good, {len(bad)} bad; all {1<<15} masks disjointly covered; {len(M)} maxima, {len(B)} obstruction witnesses')
    return good,bad
if __name__=='__main__':
    g2,b2=cover(M2,B2,2);g3,b3=cover(M3,B3,3)
    assert g2<g3
