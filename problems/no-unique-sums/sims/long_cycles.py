"""Construct weakly ternary-balanced seeds with log_3(p)+O(sqrt(log p)) points.
All arithmetic exact; p prime (>3) assumed by caller. Standalone standard library.
"""
from collections import Counter
from itertools import combinations_with_replacement
from math import isqrt


def construct(p, k=None):
    n = 0
    t = p
    while t >= 3:
        t //= 3
        n += 1
    if k is None:
        k = max(2, isqrt(n))
    M = 3**k
    assert k >= 2 and p >= 100*M*M
    B = 5
    # alpha=(M-3)/(M-1); a = nearest integer to alpha*p/3.
    a = (2*(M-3)*p + 3*(M-1)) // (6*(M-1))
    u, v = a-B, a+B
    C = set(range(u, v+1)) | {0}
    cert = {x:(x-1,x,x+1) for x in range(u+1,v)}

    def add(x, triple):
        assert 0 <= x < p
        assert (sum(triple)-3*x) % p == 0
        assert any(z % p != x for z in triple)
        C.add(x)
        cert[x] = tuple(z % p for z in triple)

    # Initialization: shrink from the lift p, whose residue is 0.
    q = p
    for j in range(1,k+1):
        delta = (-(q+2*a)+1)%3-1
        nq = (q+2*a+delta)//3
        assert nq > v
        if j == k-1:
            delta0 = p-nq-2*a
            assert abs(delta0) <= 2
            add(0,(nq,a,a+delta0))
        add(nq,(q,a,a+delta))
        q=nq
    L,R=0,q
    assert L<u<=v<R
    cycles=0

    def check_invariant(L,R):
        assert L<u<=v<R
        assert abs(2*L+(M-3)*R-(M-1)*a)<=2*(M-1)

    check_invariant(L,R)
    while R-L >= 100*M*M:
        D=R-L
        for j in range(k):
            if j<k-1:
                delta=(-(L+2*a)+1)%3-1
            else:
                delta=(3*R-L-2*a+4)%9-4
            newL=(L+2*a+delta)//3
            assert L<newL<u
            add(newL,(L,a,a+delta))
            L=newL
        assert (R-L)%3==0
        newR=(2*L+R)//3
        assert v<newR<R
        add(newR,(L,L,R))
        R=newR
        assert abs(M*(R-L)-D)*3<=4*M
        check_invariant(L,R)
        cycles+=1

    # Complete the two core extremes with short rounding chains and fill.
    while u-L>=3:
        delta=(u-L)%3
        newL=(L+2*u+delta)//3
        assert L<newL<u
        add(newL,(L,u,u+delta))
        L=newL
    for x in range(L+1,u+1):
        add(x,(x-1,x,x+1))
    while R-v>=3:
        delta=(R-v)%3
        newR=(R+2*v-delta)//3
        assert v<newR<R
        add(newR,(R,v,v-delta))
        R=newR
    for x in range(v,R):
        add(x,(x-1,x,x+1))
    assert C==set(cert)
    for x,t in cert.items():
        assert set(t)<=C and (sum(t)-3*x)%p==0 and any(y!=x for y in t)
    # Finite bound: J<=floor(log_M p)+1, final chains cost <=4k+16.
    jm=0;t=p
    while t>=M:
        t//=M;jm+=1
    bound=12+k+(k+1)*(jm+1)+4*k+16
    assert len(C)<=bound
    return C,cert,cycles,bound


def is_nus(A,p):
    counts=Counter((x+y)%p for x,y in combinations_with_replacement(A,2))
    return len(A)>=2 and min(counts.values())>=2


if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser()
    ap.add_argument('p',type=int,nargs='+')
    ap.add_argument('--k',type=int)
    ap.add_argument('--check-nus',action='store_true')
    args=ap.parse_args()
    for p in args.p:
        C,cert,j,bound=construct(p,args.k)
        A={(a+b)%p for a in C for b in C}
        ok=is_nus(A,p) if args.check_nus else 'not checked'
        if args.check_nus: assert ok
        print(f'p={p} seed={len(C)} cycles={j} bound={bound} sumset={len(A)} nus={ok}')
