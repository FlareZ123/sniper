#!/usr/bin/env python3
"""Exact replay of (4,2,1,1) alternating three-variable transfer."""
import collections as co, itertools as it
import numpy as np
from nonhook8_verify52 import character_rows, full_groups, localpart

def sign(g):return (-1)**sum(x>y for i,x in enumerate(g) for y in g[i+1:])
def act(v,g):return tuple(sorted((u[0],)+tuple(u[1+i] for i in g) for u in v))
def main():
    z=(0,0,0);G=list(it.permutations(range(3)))
    arcs=[(1,)+z]*4+[(1,0,0,1),(1,0,1,0),(1,1,0,0),(3,)+z]
    cert={1857:-105,29457:-92,6151:-49}
    target0=tuple(sorted([(3,)+z]+[(a,)+tuple(int(i==j) for j in range(3)) for i,a in enumerate((4,2,1))]))
    target=co.Counter()
    for g in G:target[act(target0,g)]+=sign(g)
    assert len(target)==6 and all(abs(c)==1 for c in target.values())
    assert len(arcs)==8 and all(a[0]>=1 and min(a)>=0 for a in arcs)
    assert tuple(map(sum,zip(*arcs)))==(10,1,1,1)
    rows=character_rows((4,2,1,1),cert);keys,ids=full_groups(arcs)
    out=co.Counter()
    for t,w in cert.items():
        r=np.zeros(len(keys),np.int64);np.add.at(r,ids,rows[t])
        for v,c in zip(keys,r):
            if not c:continue
            if len(v)<4 or len(v)==4 and (any((s,)+z in v for s in (1,2)) or v.count((3,)+z)>=2):continue
            for g in G:out[act(v,g)]+=int(c)*w*sign(g)
    assert {v:c for v,c in out.items() if c}=={v:336*c for v,c in target.items()}
    assert localpart(336)==1
    print('PASS 4211 prefix-3 alternating transfer: 3 base rows, 18 expanded, multiplier 336')
if __name__=='__main__':main()
