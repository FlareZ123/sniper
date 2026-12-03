#!/usr/bin/env python3
"""Exact diagnostic of the C5 signed-component averaging identity."""
from fractions import Fraction
from itertools import product

def partitions(n):
    if n==0:
        yield ()
    else:
        for p in partitions(n-1):
            for k in range(max(p,default=-1)+2):
                yield p+(k,)

def alpha(mask):
    return max(a.bit_count() for a in range(32) if a&~mask==0 and not any((a>>i)&1 and (a>>((i+1)%5))&1 for i in range(5)))

cases=independent=0
for p in partitions(5):
    r=max(p)+1
    for offsets in product(range(2),repeat=5):
        if any(offsets[p.index(k)] for k in range(r)):
            continue
        total=mono=alt=0
        for signs in product(range(2),repeat=r):
            colors=[offsets[i]^signs[p[i]] for i in range(5)]
            m=sum(c<<i for i,c in enumerate(colors))
            cut=sum(colors[i]!=colors[(i+1)%5] for i in range(5))
            val=alpha(m)+alpha(31^m)
            assert val==2+cut//2
            total+=val; mono+=cut==0; alt+=cut==4
        delta=Fraction(alt-mono,2**r)
        assert Fraction(total,2**r)==3+delta
        if len(set(offsets))==1 and all(p[i]!=p[(i+1)%5] for i in range(5)):
            assert delta==Fraction(1,4)
            independent+=1
        if any(p[i]==p[j] and offsets[i]!=offsets[j] for i in range(5) for j in range(i)):
            assert delta>=0
        cases+=1
print(f'Signed component partitions checked: {cases}; independent-block cases: {independent}; all PASS')
