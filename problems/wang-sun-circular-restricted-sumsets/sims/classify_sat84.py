#!/usr/bin/env python3
"""Independent literal all-saturated check in prime fields 3, 5, 7."""
from itertools import combinations
from collections import Counter

def check(p):
    groups={k:list(combinations(range(p),k)) for k in range(2,p+1)}
    failures=[];total=0
    for b in range(2,p+1):
        for d in range(b,p+1):
            if b+d<p+2: continue
            for B in groups[b]:
                for D in groups[d]:
                    for C in groups[3]:
                        total+=1
                        image={(a+y+z+w)%p for a in (0,1) for y in B if y!=a
                               for z in C if z!=y for w in D if w!=z and w!=a}
                        if len(image)<p:
                            failures.append((B,C,D,tuple(x for x in range(p) if x not in image)))
    print(p,total,failures,flush=True)
    return failures

if __name__=='__main__':
    assert check(3)==[]
    assert check(5)==[]
    assert sorted(check(7))==sorted([
        ((0,1,3,4),(3,4,6),(0,1,3,4,6),(2,)),
        ((0,1,4,5),(2,4,5),(0,1,2,4,5),(2,)),
    ])
