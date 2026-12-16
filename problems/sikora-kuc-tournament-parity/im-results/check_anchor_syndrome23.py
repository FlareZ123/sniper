#!/usr/bin/env python3
"""Finite diagnostics: literal parity, uniform weights, matched profiles."""
from itertools import product
from fractions import Fraction
from random import Random
from math import comb


def parity_masks(adj, verts):
    return [sum(adj[j][i] for j in verts if j != i) % 2 for i in verts]


def run_literal(seed=23):
    rng = Random(seed)
    checked = 0
    for m in range(1, 10):
        for n in range(1, 8):
            for _ in range(12):
                k = m+2*n
                a = [[0]*k for _ in range(k)]
                def orient(i,j,b):
                    a[i][j],a[j][i] = b,1-b
                for i in range(m):
                    for j in range(i+1,m):
                        orient(i,j,rng.randrange(2))
                c = rng.randrange(2)
                t = sum((p^c)<<j for j,p in enumerate(parity_masks(a,list(range(m)))))
                vs = []
                for i in range(n):
                    x,y = m+2*i,m+2*i+1
                    # Choose arbitrary odd toggle v, then force the two
                    # candidate parities relative to fixed anchors.
                    v = rng.randrange(1<<m)
                    if v.bit_count()%2 == 0:
                        v ^= 1
                    vs.append(v)
                    bits = [rng.randrange(2) for _ in range(m)]
                    for j,b in enumerate(bits):
                        orient(j,x,b)
                        orient(j,y,b ^ ((v>>j)&1))
                    orient(y,x,c^(sum(bits)%2))
                    assert parity_masks(a,list(range(m))+[x,y])[-2:] == [c,c]
                    for h in range(i):
                        b = rng.randrange(2)
                        for u,w in product([x,y],[m+2*h,m+2*h+1]):
                            orient(u,w,b)
                feasible = []
                for z in range(1<<n):
                    verts = list(range(m))
                    syn = 0
                    for i,v in enumerate(vs):
                        if (z>>i)&1:
                            verts += [m+2*i,m+2*i+1]
                            syn ^= v
                    actual = all(q==c for q in parity_masks(a,verts))
                    assert actual == (syn==t)
                    if actual:
                        h = 2*z.bit_count()
                        weight = 2**h * Fraction(1,3)**h * Fraction(2,3)**(2*n-h)
                        assert weight == Fraction(2,3)**(2*n)
                        feasible.append(z)
                    checked += 1
                # If compatible switch XORs are exposed for identical
                # columns, all remaining assignments are still feasible.
                if feasible:
                    z = feasible[0]
                    for i in range(n):
                        for j in range(i+1,n):
                            if vs[i]==vs[j]:
                                w=z^(1<<i)^(1<<j)
                                assert w in feasible
                                gap=abs(z.bit_count()-w.bit_count())*2
                                assert gap==(0 if ((z>>i)^(z>>j))&1 else 4)
    print('literal switch assignments',checked)


def matchings(a):
    if not a:
        yield ()
    else:
        x=a[0]
        for j,y in enumerate(a[1:],1):
            for rest in matchings(a[1:j]+a[j+1:]):
                yield ((x,y),)+rest


def check_matching():
    checks=0
    for n in range(2,13):
        # For odd n use a dummy vertex: its partner is unmatched.
        mats=list(matchings(tuple(range(n+(n%2)))))
        for k in range(2,n+1,2):
            count=sum(sum(i<k and j<k for i,j in pairs) for pairs in mats)
            avg=Fraction(count,len(mats))
            assert avg==Fraction(comb(k,2),n-1+(n%2))
            assert avg>=Fraction(k*k,4*n)
            checks+=1
    print('matching group size checks',checks)


if __name__=='__main__':
    run_literal()
    check_matching()
    print('PASS')
