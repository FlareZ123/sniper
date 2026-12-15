#!/usr/bin/env python3
"""Exact scalar gates for the J=3 carry-one certificate.
All arithmetic is integer or Fraction; no parking histories are sampled.
"""
from fractions import Fraction as Q
from math import comb, factorial as f, prod


def parts(n, lo=1):
    if n == 0:
        yield ()
    for i in range(lo, n + 1):
        for p in parts(n-i, i):
            yield (i,) + p


def poly(k, special=False):
    if special:
        w = {1:[Q(1,2)], 2:[Q(1,6),Q(1)],
             3:[Q(1,24),Q(1,2),Q(1)]}[k]
    else:
        w = []
        for s in range(min(k-1,3)+1):
            q,r = divmod(k-s,s+1)
            w.append(Q(1,f(q)**(s+1-r)*f(q+1)**r))
    return [v/f(s) for s,v in enumerate(w)]


def coefficient(ks, special=None):
    v = [Q(1),Q(0),Q(0),Q(0)]
    for i,k in enumerate(ks):
        w = poly(k, i==special)
        v = [sum((v[a-b]*w[b] for b in range(min(a,len(w)-1)+1)),Q(0))
             for a in range(4)]
    return 6*v[3]


def shapes(n, lo=2):
    yield ()
    for k in range(lo,n+1):
        for ks in shapes(n-k,k):
            yield (k,*ks)


def main():
    residual = {}
    count=0
    for h in range(12,15):
        for ks in shapes(h+2):
            w = coefficient(ks)
            if w > h:
                residual.setdefault(h,[]).append((ks,w))
                # Any inherited odd singleton with a lower odd label pays.
                for i in range(len(ks)):
                    assert coefficient(ks,i) <= h
                if sum(ks) < h+2:
                    assert coefficient((*ks,1),len(ks)) <= h
            count += 1
    expected={12:5,13:3,14:2}
    assert {h:len(v) for h,v in residual.items()} == expected
    print('shape profiles',count,'residual',expected)
    # True token-specific eligibility at a length-three chain.
    for C in (3,4):
        vals=[]
        for r in range(4):
            for s in range(4-r):
                x=Q(C*(C-1)*(C-2),6*2**(C-3))
                x += (Q(r,2)+s)*Q(C*(C-1),2**(C-2))
                x += Q(r*s*C,2**(C-1))
                vals.append(x)
        assert max(vals)==(10 if C==3 else 11)
        print('one triple, pair count',C,'max',max(vals))
    # Marked-time orbit debit for a single mark length: divide by 3!.
    # The number of relaxed positive maps is integral; floor matters at m=2.
    partition_cells=0
    for h in range(12,15):
        for m in range(2,h-1):
            z=h+2-m
            assert z>=4
            best=0
            for c in parts(m):
                cap=min(f(m)*prod(i+1 for i in c),
                        comb(m+z-4,m)*prod(f(i+1) for i in c))
                assert f(z)*(cap//6)<=f(h),(h,m,c,cap)
                best=max(best,cap//6)
                partition_cells+=1
            print('identical marks h,m,z,orbit cap',h,m,z,best)
    print('PASS scalar partition cells',partition_cells)

if __name__=='__main__':
    main()
