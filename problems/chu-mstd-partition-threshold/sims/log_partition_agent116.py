#!/usr/bin/env python3
"""Logarithmic-deficit packing and whole-tile MSTD absorption certificate.
See results/agent116-log-threshold.md. The final asymptotic constant is huge;
small test instances verify the modular packing and product identities,
not the enormous 18-fold product itself by enumeration.
"""
from itertools import product
import argparse
H = (0,2,3,4,7,11,12,14)
G = (1,2,4,8,16,32,37,55,64)
P = 73

def lifted_tile(g):
    d = g if g <= P//2 else g-P
    raw = sorted(g*32%P+d*h for h in H)
    q = raw[0]//P
    return tuple(x-P*q for x in raw)

TILES = tuple(lifted_tile(g) for g in G)
LAYER_LOSS = 16*sum((t[-1]-t[0]+P-1)//P for t in TILES)


def ceil_log_p(n):
    q,j = 1,0
    while q<n:
        q*=P
        j+=1
    return j


def packing(n):
    """All tiles of the p-adic packing of Z except 0 wholly in [0,n)."""
    scale=1
    while scale<n:
        for t in TILES:
            top = ((n-1)//scale-t[-1])//P
            for z in range(top+1):
                yield tuple(scale*(x+P*z) for x in t)
        scale*=P


def sidon(m):
    return tuple(2*m*m*i+i*i for i in range(m))


def strong_span(r):
    return 14+P*(29**(r-1)-1)//2


def strong_tiles(m,r=18):
    """Union is a separated r-fold product of H, multiplied by a Sidon set.
    Every constituent is a complete first-level tile of packing(n), if it fits.
    The generator is lazy; r=18 is for asymptotic existence, not small instances.
    """
    L=P*(2*strong_span(r)+1)
    for x in sidon(m):
        for digits in product(H,repeat=r-1):
            high=sum(h*29**j for j,h in enumerate(digits))
            yield tuple(32+h+P*high+L*x for h in H)


def counts(r,m):
    return 8**r*m, 26**r*m*(m+1)//2, 25**r*(m*(m-1)+1)


def threshold(k):
    M=1+LAYER_LOSS*ceil_log_p(10*k)
    m=M+3
    s=8**18*m
    return 8*(k-1)+s+M, M, s


def direct_partition(n,k):
    """Proof-level construction on the four lengths N_k,...,N_k+3.
    For other lengths the theorem uses the known two-color tail construction.
    """
    N,M,s=threshold(k)
    m=M+3
    if not N<=n<=N+3 or n>10*k:
        raise ValueError('not in the direct asymptotic window')
    D=strong_span(18)
    L=P*(2*D+1)
    if 32+D+L*sidon(m)[-1]>=n:
        raise ValueError('strong class does not yet fit')
    C0=set(strong_tiles(m))
    out=[]
    used=set()
    for t in packing(n):
        if t not in C0:
            out.append(t)
            used.update(t)
            if len(out)==k-1:
                break
    assert len(out)==k-1
    out.append(tuple(x for x in range(n) if x not in used))
    return out


def test():
    r=[x%P for t in TILES for x in t]
    assert sorted(r)==list(range(1,P))
    assert LAYER_LOSS==464
    for n in list(range(1,1000))+[P**j+d for j in (2,3) for d in (-1,0,1)]:
        ts=list(packing(n))
        pts=[x for t in ts for x in t]
        assert len(pts)==len(set(pts))
        assert all(0<=x<n for x in pts)
        assert n-len(pts)<=1+LAYER_LOSS*ceil_log_p(n)
    for m in range(1,101):
        X=sidon(m)
        assert len({a+b for a in X for b in X})==m*(m+1)//2
        assert len({a-b for a in X for b in X})==m*(m-1)+1
    for r,m in ((1,4),(2,3),(3,2)):
        ts=list(strong_tiles(m,r));C=[x for t in ts for x in t]
        s,ss,dd=counts(r,m)
        assert len(C)==len(set(C))==s
        assert len({x+y for x in C for y in C})==ss
        assert len({x-y for x in C for y in C})==dd
        for t in ts:
            assert (t[0]-32)%P==0 and tuple(t[0]+h for h in H)==t
    assert 26**18>2*25**18+4*8**18+2
    for m in (1,10,1000,10**9):
        s,ss,dd=counts(18,m)
        assert ss-dd>2*s*m+m*m
    print('PASS: 72 nonzero residues, 464 boundary bound, exact p-adic packing, Sidon products, absorption inequality')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--test',action='store_true')
    p.add_argument('--threshold',type=int)
    a=p.parse_args()
    if a.test:test()
    elif a.threshold is not None:print(threshold(a.threshold))
    else:p.error('use --test or --threshold K')
