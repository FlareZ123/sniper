#!/usr/bin/env python3
"""Exact regression checks for the two q-Vandermonde/minor identities.
The manuscript proves the identities and nonnegativity in all degrees;
these finite checks are not part of the proof.
"""
from functools import lru_cache


def add(a, b, scale=1, shift=0):
    out = list(a) + [0] * max(0, len(b) + shift - len(a))
    for i, x in enumerate(b):
        out[i+shift] += scale*x
    while out and out[-1] == 0:
        out.pop()
    return tuple(out)


def mul(a, b):
    if not a or not b:
        return ()
    c = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                c[i+j] += x*y
    while c and c[-1] == 0:
        c.pop()
    return tuple(c)


@lru_cache(None)
def Q(n, k):
    if k < 0 or k > n or n < 0:
        return ()
    if k == 0 or k == n:
        return (1,)
    return add(Q(n-1, k), Q(n-1, k-1), shift=n-k)


@lru_cache(None)
def minor(a, b, s, t):
    return add(mul(Q(a,s),Q(b,t)), mul(Q(b,s),Q(a,t)), -1)


@lru_cache(None)
def triple(a, b, k, i):
    t=k+i
    return add(mul(mul(Q(a,k),Q(a,i)),Q(b,t)),
               mul(mul(Q(b,k),Q(b,i)),Q(a,t)), -1)


def test(bound=22):
    mcount=tcount=ccount=gcount=0
    for a in range(bound+1):
        for b in range(a+1,bound+1):
            for s in range(b+1):
                for t in range(s,b+2):
                    assert all(c>=0 for c in minor(a,b,s,t)), (a,b,s,t)
                    mcount+=1
            for k in range(a+1):
                for i in range(a+1):
                    rhs=()
                    t=k+i
                    for j in range(min(k,i)+1):
                        term=mul(mul(Q(t-j,k),Q(k,j)),minor(a,b,t-j,t))
                        rhs=add(rhs,term,shift=(k-j)*(i-j))
                    lhs=triple(a,b,k,i)
                    assert lhs==rhs and all(c>=0 for c in lhs), (a,b,k,i)
                    tcount+=1
                lhs=add(mul(Q(a,k),Q(a+b,b-k)),
                        mul(Q(b,k),Q(a+b,a-k)), -1)
                rhs=()
                for i in range(a+1):
                    rhs=add(rhs,triple(a,b,k,i),shift=i*(k+i))
                assert lhs==rhs and all(c>=0 for c in lhs), (a,b,k)
                if k:
                    assert all(c==0 for c in lhs[:a+1]) and lhs[a+1]==1
                    assert len(lhs)-1 == a*b+b*k-2*k*k
                else:
                    assert not lhs
                ccount+=1
                for ell in range(a+1):
                    gen=add(mul(Q(a,k),Q(a+b,b-ell)),
                            mul(Q(b,k),Q(a+b,a-ell)), -1)
                    if ell<k:
                        v=a-k+1
                        assert all(c==0 for c in gen[:v]) and gen[v]==-1
                    else:
                        assert all(c>=0 for c in gen)
                        if ell>k:
                            v=a-ell+1
                            assert all(c==0 for c in gen[:v]) and gen[v]==1
                        elif k==0:
                            assert not gen
                    gcount+=1
    print(f'PASS: {mcount} minors, {tcount} triple differences, {ccount} conjecture instances, {gcount} generalized threshold cases (b <= {bound})')


if __name__ == '__main__':
    import sys
    test(int(sys.argv[1]) if len(sys.argv)>1 else 22)
