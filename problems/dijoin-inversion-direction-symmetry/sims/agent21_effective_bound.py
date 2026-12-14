#!/usr/bin/env python3
"""Integer certificate for sharp dijoin asymmetry, using signed cyclic matchings.

The base Gaussian-subspace and Lagrangian counts are imported from the pinned
A18 effective-bound implementation; all new bounds are derived in
../im-results/finite-bound-agent21.md. No sampling or floating-point arithmetic.
"""
from functools import lru_cache
from math import factorial
import sys
from agent18_effective_bound import ordered, gauss, isotropic, lagrange, count_by_rank


@lru_cache(None)
def cycle_coeffs(N):
    """a[j] counts matchings with N-j alternating cycles vs a fixed matching."""
    a = [1]
    for i in range(1, N):
        a = [a[0]] + [a[j] + 2*i*a[j-1] for j in range(1, len(a))] + [2*i*a[-1]]
    assert sum(a) == factorial(2*N)//(2**N*factorial(N))
    return a


def cycle_counts(N):
    a = cycle_coeffs(N)
    def at(j):
        return a[j] if 0 <= j < N else 0
    return [(d+1)*at(d) + d*at(d-1) + 2*N*at(d-2) for d in range(N+1)]


def good_count(n):
    """Lower bound: exact nonsingular symmetric count minus ALL alternating."""
    counts = [1]
    for m in range(n):
        nxt = [0]*(m+2)
        for r,v in enumerate(counts):
            c = 1 << (m-r)
            if r:
                nxt[r-1] += v*2*((1 << m)-c)
            nxt[r] += v*c
            nxt[r+1] += v*c
        counts = nxt
        assert sum(counts) == 1 << ((m+1)*(m+2)//2)
    return counts[0] - (1 << (n*(n-1)//2))


@lru_cache(None)
def high_table(m):
    """Upper count of isotropic (S,HS) prefixes, retaining quadratic zeros."""
    L = lagrange(m)
    C = {0:1}
    T = [L[m]]
    for i in range(m):
        E = {}
        for w,c in C.items():
            cap = (1 << (2*m-w-1)) + (1 << (m-1)) - (1 << i)
            b0 = (1 << w) - (1 << i)
            b1 = min(cap, (1 << (m+1)) - (1 << (w+1))) if w < m else 0
            b2 = cap
            for g,b in enumerate((b0,b1,b2)):
                if b and i+1 <= w+g <= min(m,2*(i+1)):
                    E[w+g] = E.get(w+g,0) + c*b
        C = E
        T.append(sum(c*L[m-w] for w,c in C.items()))
    return L,T


@lru_cache(None)
def high(m,r):
    L,T = high_table(m)
    if r >= m:
        return L[m]
    return min(T[j]//ordered(m-r,j) for j in range(1,m-r+1))


@lru_cache(None)
def zcount(d,r,t):
    m = (d-r)//2
    return sum(gauss(r,a)*isotropic(m,t-a) << ((t-a)*(r-a))
               for a in range(max(0,t-m),min(t,r)+1))


def low_mid(n,d,L,gap=2):
    """Exact number with intersection dim >= floor(d/2), maximized over radical."""
    t = (d-gap+2)//2
    cmax = 0
    for r in range(d%2,min(d,2*n-d)+1,2):
        top = min(n,(d+r)//2)
        A = {}
        B = 0
        for i in range(top,t-1,-1):
            A[i] = zcount(d,r,i)*L[n-i] - sum(gauss(j,i)*A[j] for j in range(i+1,top+1))
            assert A[i] >= 0,(n,d,r,i)
            B += A[i]
        cmax = max(cmax,B)
    return cmax


def bound(n, gap=2, verbose=True):
    assert n >= 3 and gap in (1,2)
    L,T = high_table(n)
    N = 2*n
    den = good_count(n)
    total = factorial(N)*(1 << N)
    B = 0
    mx = []
    cc = cycle_counts(N)
    for d in range(2,N+1):
        s = N-d
        r = s+gap-1
        z = (s-gap+2)//2
        lo = low_mid(n,d,L,gap)
        hi = high(n,r)
        joint = gauss(s,z)*high(n-z,r) if d > n else L[n]
        b = min(L[n],lo,hi,joint)
        c = min(count_by_rank(N,d,total),cc[d])
        B += c*b
        mx.append(((c*b).bit_length()-den.bit_length(),d,('lo','hi','joint','trivial')[(lo,hi,joint,L[n]).index(b)]))
    if verbose:
        print((n,gap), 'bad upper bits', B.bit_length(), 'good lower bits', den.bit_length(),
              'strict comparison', B < den, 'largest terms', sorted(mx,reverse=True)[:8], flush=True)
    return B,den


if __name__ == '__main__':
    for spec in sys.argv[1:] or ['72:2','71:1']:
        parts = spec.split(':')
        n = int(parts[0])
        gap = int(parts[1]) if len(parts) == 2 else 2
        B,den = bound(n,gap)
        if (n,gap) in ((72,2),(71,1)):
            assert B < den
        ordered.cache_clear()
        gauss.cache_clear()
        isotropic.cache_clear()
        high.cache_clear()
        high_table.cache_clear()
        cycle_coeffs.cache_clear()
        zcount.cache_clear()
