#!/usr/bin/env python3
"""Exact rational replay of the one-gap folded-rectangle construction.
The theorem is universal via the ramp identities, not this finite sample.
"""
from fractions import Fraction as Q
from math import gcd
import argparse


def fold(t):
    t %= 2
    return min(t, 2-t)


def ramp(q, j):
    j %= q
    a = q//4
    return 2*j if j <= a else 2*j-q if j < q-a else 2*j-2*q


def complement(intervals):
    out = []
    pos = Q(0)
    for lo, hi in sorted(intervals):
        assert 0 <= pos <= lo < hi <= 1, (pos, lo, hi)
        if pos < lo:
            out.append((pos, lo))
        pos = hi
    if pos < 1:
        out.append((pos, Q(1)))
    return out


def one_gap(b, p, q):
    assert 0 < b < 1 and q >= 1 and gcd(p, q) == 1
    eps = b-Q(p,q)
    if eps < 0:
        good, bad = one_gap(1-b, q-p, q)
        return [(l,r,-s,1-a) for l,r,s,a in good], (None if bad is None else (bad[0],bad[1],-bad[2],1-bad[3]))
    assert eps*q < Q(1,q+1) or q == 1
    if q == 1:
        # p=0 if eps>0; b<1/2 for best denominator 1.
        assert p == 0 and b <= Q(1,2)
        return [(Q(0),1-b,1,b)], (1-b,Q(1),1,b-1)
    inv = pow(p,-1,q)
    kstar = next(k for k in range(q) if (2*k+p+1)%q == 0)
    z = []
    for k in range(q):
        z.append(Q(k,q)+eps*ramp(q,k*inv)/2)
        z.append(Q(2*k+1,2*q)+eps*(ramp(q,(k-kstar)*inv)-1)/2)
    assert z[0] == 0 and all(x<y for x,y in zip(z,z[1:]+[Q(1)]))
    good = []
    for l,r in zip(z[::2],z[1::2]):
        t0,t1 = 2*l,2*r
        for off in (Q(0),b):
            assert all(not(t0+off < k < t1+off) for k in range(4)), (b,p,q,l,r,off)
        x0,x1,y0,y1 = fold(t0),fold(t1),fold(t0+b),fold(t1+b)
        lo,hi = sorted((x0,x1))
        assert hi-lo == t1-t0 == abs(y1-y0)
        s = 1 if (x1-x0)*(y1-y0)>0 else -1
        a = y0-s*x0
        assert (s,a) in {(1,b),(1,-b),(-1,b),(-1,2-b)}
        good.append((lo,hi,s,a))
    xc = complement([(l,r) for l,r,_,_ in good])
    yc = complement([tuple(sorted((s*l+a,s*r+a))) for l,r,s,a in good])
    if eps == 0:
        assert xc == yc == []
        return good,None
    assert len(xc) == len(yc) == 1, (b,p,q,xc,yc)
    (l,r),(u,v) = xc[0],yc[0]
    assert r-l == v-u == q*eps
    return good,(l,r,1,u-l)


def verify(b,p,q):
    good,bad = one_gap(b,p,q)
    assert len(good) == q
    assert all((s,a) in {(1,b),(1,-b),(-1,b),(-1,2-b)} for _,_,s,a in good)
    pieces = good+([] if bad is None else [bad])
    assert complement([(l,r) for l,r,_,_ in pieces]) == []
    assert complement([tuple(sorted((s*l+a,s*r+a))) for l,r,s,a in pieces]) == []
    err = abs(q*b-p)
    assert 1-sum((r-l for l,r,_,_ in good),Q(0)) == err
    assert (bad is None) == (err == 0)
    if bad:
        assert bad[1]-bad[0] == err
        assert b == Q(1,2) and q == 1 or (bad[2],bad[3]) not in {(1,b),(1,-b),(-1,b),(-1,2-b)}
    return len(pieces)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-q',type=int,default=48);args=ap.parse_args()
    count=pieces=0
    for b in (Q(1,100),Q(1,3),Q(1,2),Q(2,3),Q(99,100)):
        q=1;p=0 if b<=Q(1,2) else 1
        pieces+=verify(b,p,q);count+=1
    for q in range(2,args.max_q+1):
        for p in range(1,q):
            if gcd(p,q)!=1: continue
            for u in (Q(0),Q(1,10),Q(1,2),Q(999,1000),Q(-1,10),Q(-1,2),Q(-999,1000)):
                b=Q(p,q)+u/(q*(q+1))
                pieces+=verify(b,p,q);count+=1
    print(f'PASS {count} exact rational witnesses, {pieces} full-map pieces (max q={args.max_q})')

if __name__=='__main__':main()
