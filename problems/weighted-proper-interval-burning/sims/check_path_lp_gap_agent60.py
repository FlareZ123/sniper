#!/usr/bin/env python3
"""Exact checks for the explicit interval-partition LP gap.
No external dependencies. DP is exact at horizons at most W because every
connector must be a source and no heavy vertex can transmit.
"""
from collections import Counter
from functools import lru_cache


def data(C):
    M, R = 4*C+3, 4*C+4
    T = M*R
    K, B, W, N = T+1, 2*T+1, 2*T+R//2+2, 4*T+1
    assert N == (8*C+7)**2 and W <= N
    ds = []
    for j in range(M):
        lo, hi = K+R*j, K+R*j+R//2
        ds.extend(([lo, hi] if j%2 == 0 else [hi, lo])*R)
    return M, R, T, K, B, W, N, ds


def check_fractional(C):
    M,R,T,K,B,W,N,ds=data(C)
    # Each alternating partition contains T disjoint connector triples,
    # T inactive connector singleton intervals, and one heavy singleton.
    left = Counter(ds[::2]); right = Counter(ds[1::2])
    for parity in [0,1]:
        triples = [set(range(2*i,2*i+3)) for i in range(parity,2*T,2)]
        covered = set().union(*triples)
        assert len(covered) == 3*T and sum(map(len,triples)) == 3*T
        assert N-len(covered) == T+1
    for r in range(B):
        d = 2*B if r==0 else sum(n for k,n in (left+right).items() if k>=r)
        assert d <= 2*(B-r), (C,r,d,B)


@lru_cache(None)
def local_patterns(R,parity):
    """(actives, high-actives, first,last, min internal 00 adjacencies)."""
    out = []
    for first in [0,1]:
        # high connector index within pair is 1 when low is first.
        dp={(first, first if parity==1 else 0, first):0}
        for i in range(1,2*R):
            high = (i%2 != parity)
            nxt={}
            for (a,h,last),p in dp.items():
                for bit in (0,1):
                    key=(a+bit,h+high*bit,bit)
                    val=p+(last==0 and bit==0)
                    nxt[key]=min(nxt.get(key,2*R),val)
            dp=nxt
        out.extend((a,h,first,last,p) for (a,h,last),p in dp.items())
    return tuple(out)


def exact_feasible(C,b):
    M,R,T,K,B,W,N,ds=data(C)
    assert b<=W
    if b<2*T: return False
    Pmax=b-2*T
    # Right-to-left DP: later active count and leftmost bit; minimum
    # unhit heavy count including the right endpoint and all processed gaps.
    dp={(0,0):0}
    for j in range(M-1,-1,-1):
        lo=K+R*j; hi=lo+R//2
        # When h_j >= b, no current high active is allowed; later active
        # count must also be zero. (All such thresholds have capacity zero.)
        clo=max(b-lo,0); chi=max(b-hi,0)
        nxt={}
        for (later,nextbit),p0 in dp.items():
            for a,h,first,last,p in local_patterns(R,j%2):
                if later+h>chi or later+a>clo: continue
                q=p0+p+(last==0 and nextbit==0)
                if q>Pmax: continue
                key=(later+a,first)
                nxt[key]=min(nxt.get(key,Pmax+1),q)
        dp=nxt
        if not dp: return False
    return any(p+(first==0)<=Pmax for (a,first),p in dp.items())


def check_matching_schedule(C):
    M,R,T,K,B,W,N,ds=data(C)
    bits=[]
    for j in range(M):
        bits.extend(([1,0] if j%2==0 else [0,1])*R)
    # Flip the last connector at C distinct even-to-odd boundaries.
    for j in range(0,2*C,2):
        assert bits[2*R*(j+1)-1:2*R*(j+1)+1]==[0,0]
        bits[2*R*(j+1)-1]=1
    p=sum(a==b==0 for a,b in zip([0]+bits,bits+[0]))
    assert p==C+2 and sum(bits)==T+C
    jobs=sorted([d for d,a in zip(ds,bits) if a]+[0]*(2*T-sum(bits)+p),reverse=True)
    b=B+C+1
    assert len(jobs)==b and all(d<=b-1-i for i,d in enumerate(jobs))


def main():
    import argparse
    ap=argparse.ArgumentParser(); ap.add_argument('--max-c',type=int,default=5)
    args=ap.parse_args()
    for C in range(args.max_c+1):
        M,R,T,K,B,W,N,ds=data(C)
        check_fractional(C)
        check_matching_schedule(C)
        assert not exact_feasible(C,B+C), C
        assert exact_feasible(C,B+C+1), C
        a=B+C+1
        print(f'C={C}: N={N}, LP={B}, integer={a}, gap={a-B}',flush=True)
    print('PASS: exact DP and half-integral suffix loads')

if __name__=='__main__': main()
