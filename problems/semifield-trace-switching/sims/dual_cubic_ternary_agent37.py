#!/usr/bin/env python3
"""Exhaustive ternary degree-three projective dual minimum support count."""
from itertools import product, combinations
from collections import Counter
from math import comb

def vec(x):
    return tuple(x // 3**i % 3 for i in range(3))

def mul(x,y):
    a,b=vec(x),vec(y)
    c=[0]*5
    for i,j in product(range(3),repeat=2):
        c[i+j]=(c[i+j]+a[i]*b[j])%3
    # X^3=X+1 in F_3[X]/(X^3-X-1).
    for k in (4,3):
        c[k-2]=(c[k-2]+c[k])%3
        c[k-3]=(c[k-3]+c[k])%3
    return sum(c[i]*3**i for i in range(3))

def det(a,b,c):
    return (a[0]*(b[1]*c[2]-b[2]*c[1])
            -a[1]*(b[0]*c[2]-b[2]*c[0])
            +a[2]*(b[0]*c[1]-b[1]*c[0]))%3

def main():
    xs=[x for x in range(1,27) if next(a for a in vec(x) if a)==1]
    assert len(xs)==13
    inv={x:next(y for y in range(1,27) if mul(x,y)==1) for x in xs}
    T=[tuple(a*b%3 for a in vec(x) for b in vec(inv[x])) for x in xs]
    h=Counter()
    for S in combinations(range(13),6):
        rels=0
        for tail in product((1,2),repeat=5):
            lam=(1,)+tail
            if all(sum(lam[i]*T[S[i]][j] for i in range(6))%3==0 for j in range(9)):
                rels+=1
        assert rels<=1
        if rels:
            h[sum(det(*(vec(xs[i]) for i in t))==0 for t in combinations(S,3))]+=1
    assert h=={3:39,4:13}
    print('supports tested',comb(13,6),'coefficient tuples',comb(13,6)*32,
          'support histogram',dict(sorted(h.items())),
          'minimum supports',sum(h.values()),'minimum words',2*sum(h.values()),'PASS')
if __name__=='__main__': main()
