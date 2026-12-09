#!/usr/bin/env python3
"""Exact seed checks for the binary three-height-two mixed profile.

Uses only GF(2)[X] arithmetic and finite binary row-space enumeration.
The offset-3 seed in degree 35 follows from the quotient padding lemma
and the exact degree-7 point and global-rank certificates verified here.
"""
from itertools import combinations
from mixed_multi_verify_agent53 import (
    T4, certificate, mul, rem, gcd, quo, irreducible, relations,
)


def basis(v):
    piv={}
    for x in v:
        while x:
            j=x.bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
    return tuple(piv[j] for j in sorted(piv))


def all_cofactor_spans(D, times):
    """Enumerate all strict relation spaces on singleton, pair, triple supports."""
    assert all(len(basis(v))==2 for v in D)
    F=[(0,a,b,a^b) for a,b in D]
    for v in D:yield 2, tuple(v)
    for i,j in combinations(range(3),2):
        for a in range(1,4):
            for b in range(1,4):
                yield 3, tuple(times(F[j][b],x) for x in D[i])+tuple(times(F[i][a],x) for x in D[j])
    for x,y in relations():
        u=[F[i][(x>>(2*i))&3] for i in range(3)]
        v=[F[i][(y>>(2*i))&3] for i in range(3)]
        c=[times(u[(i+1)%3],v[(i+2)%3])^times(v[(i+1)%3],u[(i+2)%3]) for i in range(3)]
        assert all(c), (x,y)
        yield 4, tuple(times(c[i],z) for i in range(3) for z in D[i])


def check_point():
    p=0x83
    assert irreducible(p) and rem(certificate(T4,0x13),p)
    def times(a,b):return rem(mul(a,b),p)
    z=22
    D=[tuple(rem(a,p)^times(rem(b,p),z) for a,b in t) for t in T4]
    assert D==[(22,23),(20,53),(21,115)]
    counts={2:0,3:0,4:0}
    for d,w in all_cofactor_spans(D,times):
        assert len(basis(w))==d
        counts[d]+=1
    assert counts=={2:3,3:27,4:387}
    print('PASS degree-7 point and degree-35 padding seed: 3 + 27 + 387 strict relations')


def check_polynomial_seeds():
    def convert(z):
        return sum(1<<(4*i) for i in range(z.bit_length()) if z>>i&1)
    D=[tuple(convert(a)^(convert(b)<<1) for a,b in t) for t in T4]
    assert D==[(2,3),(18,8464),(19,817)]
    counts={2:0,3:0,4:0}
    W=[]
    for d,w in all_cofactor_spans(D,mul):
        g=0
        for x in w:g=gcd(g,x)
        assert g
        v=basis(quo(x,g) for x in w)
        assert len(v)==d
        W.append((d,v,g))
        counts[d]+=1
    assert counts=={2:3,3:27,4:387}
    for s,p in [(5,0x30247),(6,0x47d39),(7,0xfa4dd)]:
        assert irreducible(p) and p.bit_length()-1==12+s
        for d,v,g in W:
            assert gcd(p,g)==1
            prod=[rem(x<<(4*j),p) for j in range(3) for x in v]
            assert len(basis(prod))==3*d
        print('PASS b=3 offset',s,'degree',12+s,'all 417 strict relation spaces')


if __name__=='__main__':
    check_point()
    check_polynomial_seeds()
