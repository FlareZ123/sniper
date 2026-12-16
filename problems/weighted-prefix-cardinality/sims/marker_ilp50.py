"""Exact long-marker rank inequalities and independent small-profile replays.
Run without arguments: standard-library exact integer checks only.
"""
from itertools import product
from math import comb
from random import Random


def marker(c):
    for d, h in enumerate(c):
        if h:
            return max(1 << d, (1 << (d + 1)) - h)
    return None


def epigraph(c):
    """The minimum integer m in the sharp linear epigraph."""
    if not any(c):
        return None
    return max((1 << j) - sum(((1 << j) - (1 << (i + 1)) + 1)*c[i]
                             for i in range(j))
               for j in range(len(c) + 1))


def descendants(c, q):
    K = len(c) - 1
    return tuple(sum(c[i]*comb(q, j-i) for i in range(max(0,j-q), min(j,K)+1))
                 for j in range(K+q+1))


def finite_marker(c, q):
    a = descendants(c, q)
    N = len(a)-1
    remaining, number = 1 << N, 0
    for j, t in enumerate(a):
        w = 1 << (N-j)
        n = min(t, remaining//w)
        remaining -= n*w
        number += n
        if not remaining:
            return number
    return None


def finite_epigraph(c, q):
    a = descendants(c, q)
    N = len(a)-1
    if sum(t*(1 << (N-j)) for j,t in enumerate(a)) < 1 << N:
        return None
    return max((1 << j) - sum(((1 << (j-i))-1)*a[i] for i in range(j))
               for j in range(N+1))


def expand(v):
    return tuple((v[j] if j < len(v) else 0)+(v[j-1] if j else 0)
                 for j in range(len(v)+1))


def canonical(k,w):
    """Capped binary digits; only rank zero can have multiplicity >1."""
    return (w >> k,) + tuple((w >> (k-j)) & 1 for j in range(1,k+1))


def residual(W, splits=()):
    """Given split positions (depth, rank), reconstruct a feasible tree by counts."""
    v = (1,)
    K = len(W)-1
    z = {p:splits.count(p) for p in set(splits)}
    n = 0
    for k in range(1,K+1):
        c = expand(v)
        a = canonical(k,W[k])
        x = tuple(a[j] + (2*z.get((k,j-1),0) if j else 0)-z.get((k,j),0)
                  for j in range(k+1))
        if any(t < 0 or t > u for t,u in zip(x,c)):
            return None
        assert sum(t*(1 << (k-j)) for j,t in enumerate(x)) == W[k]
        v = tuple(u-t for u,t in zip(c,x))
        n += sum(x)
    return n, v


def representations(c,w):
    """Enumerate all bounded dyadic representations; independent of split equations."""
    k = len(c)-1
    def rec(j,r,pre):
        if j==k:
            if 0<=r<=c[j]:
                yield pre+(r,)
            return
        coin=1 << (k-j)
        for a in range(min(c[j],r//coin)+1):
            yield from rec(j+1,r-coin*a,pre+(a,))
    return rec(0,w,())


def exact_dp(W):
    states={(1,):0}
    for k in range(1,len(W)):
        out={}
        for old,n in states.items():
            c=expand(old)
            for x in representations(c,W[k]):
                v=tuple(u-t for u,t in zip(c,x))
                s=n+sum(x)
                if v not in out or s<out[v]:
                    out[v]=s
        states=out
    return min((n+marker(v) for v,n in states.items() if any(v)),default=None)


def chain(K,r):
    return (0,) + tuple(sum(1 << (k-j) for j in range(1,min(r-1,k-1)+1))
                         for k in range(1,K)) + (2*sum(1 << (K-j) for j in range(1,r)),)


def canonical_theorem(W):
    cv=residual(W)
    if cv is None or not any(cv[1]): return None
    B,c=cv
    if c[0]: return B+1
    if c[1]>=2: return B+2
    if c[1]==1:
        ks=[k for k in range(1,len(W)) if W[k] >= 1 << k]
        if len(ks)==1:
            spl=residual(W,((ks[0],0),))
            if spl is not None and spl[1][0]: return B+2
            return B+3
    return None


def run():
    E=0
    for K in range(7):
        for c in product(range(4),repeat=K+1):
            assert marker(c)==epigraph(c),(c,marker(c),epigraph(c))
            E+=1
    G=0
    for K in range(5):
        for c in product(range(3),repeat=K+1):
            for q in range(7):
                assert finite_marker(c,q)==finite_epigraph(c,q),(c,q)
                G+=1
            if any(c):
                d=next(i for i,t in enumerate(c) if t)
                h=c[d]
                q0=max(0,(2*((1<<d)-h)-(c[d+1] if d<K else 0)+h-1)//h)
                assert finite_marker(c,q0)==marker(c),(c,q0)
                if q0:
                    assert finite_marker(c,q0-1)!=marker(c),(c,q0-1)
    C=0
    for K in range(3,41):
        for r in range(2,K):
            W=chain(K,r)
            B=sum(min(r-1,k-1) for k in range(1,K))+r-1
            assert residual(W)==(B,residual(W)[1])
            assert marker(residual(W)[1])==(2 if r==2 else 3)
            assert canonical_theorem(W)==B+(2 if r==2 else 3)
            C+=1
    D=0
    for K in range(3,7):
        for r in range(2,K):
            W=chain(K,r)
            assert exact_dp(W)==canonical_theorem(W)
            D+=1
    rng=Random(420350)
    R=0
    for _ in range(500):
        K=rng.randrange(1,7)
        v=(1,); W=[0]
        for k in range(1,K+1):
            c=expand(v)
            x=tuple(rng.randrange(min(1,t)+1) if t else 0 for t in c)
            W.append(sum(t*(1<<(k-j)) for j,t in enumerate(x)))
            v=tuple(u-t for u,t in zip(c,x))
        th=canonical_theorem(tuple(W))
        if th is not None:
            assert th==exact_dp(tuple(W)),(W,th,exact_dp(tuple(W)))
            R+=1
    print(f'sharp epigraph {E}; finite marker {G}; chain {C}; exact chain DP {D}; random exact canonical DP {R}: PASS')

if __name__=='__main__': run()
