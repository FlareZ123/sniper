#!/usr/bin/env python3
"""Exact same-lane decision and reproducible rewrite witnesses (Python 3)."""
from functools import lru_cache
from itertools import product
import random


def neighbors(w, K):
    for i in range(len(w)-1):
        c, d = divmod(w[i]+w[i+1], K)
        yield w[:i] + ((d,) if d else ()) + ((1,) if c else ()) + w[i+2:]


@lru_cache(None)
def descendants(w, K):
    out = {w}
    for z in neighbors(w, K):
        out.update(descendants(z, K))
    return frozenset(out)


def all_certificates(w, K):
    """Independent unoptimized enumeration of the prefix certificate's outputs."""
    L = len(w)
    S = [0]
    for d in w:
        S.append(S[-1]+d)
    states = {(0, 0, ())}
    out = set()
    while states:
        nxt = set()
        for j, p, v in states:
            if (j, p) == (L, 0):
                out.add(v)
                continue
            for k, u in [(j, x) for x in range(p)] + [(k, p) for k in range(j, L+1)]:
                A = u+S[k]-S[j]
                if A == 0:
                    continue
                for f in range((A-1)//K+1):
                    t = (A-K*f-1) % (K-1)+1
                    nxt.add((k, p-u+f, v+(t,)))
        states = nxt
    return out


def decision(w, v, K, witness=False):
    """O(len(w)*len(v)) arithmetic operations, linear space without witness.

    Return bool, or a list of (j,p,k,q,u,f,h) certificate steps (None on failure).
    Words are tuples of nonzero base-K digits, low place first.
    """
    assert K >= 2 and all(0 < d < K for d in w+v)
    L = len(w)
    if len(v)>L:
        return None if witness else False
    S = [0]
    for d in w:
        S.append(S[-1]+d)
    P = [None]*(L+1)
    P[0] = 0
    rows = [P] if witness else None
    parents = [] if witness else None
    T = 0
    for t in v:
        T += t
        Q = [None]*(L+1)
        parent = [None]*(L+1) if witness else None
        max_offset = best_j = None
        for k in range(L+1):
            if P[k] is not None:
                z = P[k]-S[k]
                if max_offset is None or z>max_offset:
                    max_offset, best_j = z, k
                if P[k]>=t:
                    Q[k] = P[k]-t
                    if witness:
                        parent[k] = ('partial', k)
            if max_offset is not None:
                A = max_offset+S[k]
                if A>=t:
                    U = (A-t)//K
                    r = (S[k]-T)%(K-1)
                    if U>=r:
                        f = U-(U-r)%(K-1)
                        if Q[k] is None or f>Q[k]:
                            Q[k] = f
                            if witness:
                                parent[k] = ('full', best_j)
        P = Q
        if witness:
            rows.append(P)
            parents.append(parent)
    ok = P[L] is not None and (S[L]-T)%(K-1)==0
    if not witness:
        return ok
    if not ok:
        return None
    k, q = L, 0
    steps = []
    for i in range(len(v)-1, -1, -1):
        t = v[i]
        kind, j = parents[i][k]
        p = rows[i][j]
        assert q<=rows[i+1][k]
        if kind == 'partial':
            assert j==k and p>=q+t
            u, f = p-q, 0
        else:
            u, f = p, q
        A = u+S[k]-S[j]
        h, rem = divmod(A-t-K*f, K-1)
        assert h>=0 and rem==0 and q==p-u+f
        steps.append((j,p,k,q,u,f,h))
        k, q = j, p
    assert (k,q)==(0,0)
    return steps[::-1]


def replay(w, v, K, cert):
    """Construct the concrete sequence of adjacent rewrite indices and check it."""
    assert cert is not None and len(cert)==len(v)
    a = list(w)
    moves = []
    j0, p0 = 0, 0
    def fire(i):
        assert 0<=i<len(a)-1
        c,d = divmod(a[i]+a[i+1],K)
        a[i:i+2] = ([d] if d else [])+([1] if c else [])
        moves.append(i)
    for i,(j,p,k,q,u,f,h) in enumerate(cert):
        t = v[i]
        assert (j,p)==(j0,p0) and j<=k<=len(w) and u<=p
        assert k==j or u==p
        assert a==list(v[:i]) + [1]*p + list(w[j:])
        size = u+k-j
        assert size>0 and sum(a[i:i+size])==t+K*f+(K-1)*h
        while size>1:
            z = i+size-2
            s = a[z]+a[z+1]
            fire(z)
            if s<K:
                size-=1
            elif f>0:
                size-=1 if s>K else 2
                f-=1
            else:
                assert h>0
                h-=1
                if s>K:
                    fire(z)
                size-=1
        assert size==1 and f==0 and h==0 and a[i]==t
        assert a==list(v[:i+1])+[1]*q+list(w[k:])
        j0,p0=k,q
    assert tuple(a)==v
    assert len(moves)<=max(0,2*len(w)-2)
    return moves


def digits(n,K):
    assert n>0 and K>=2
    out=[]
    while n:
        n,d=divmod(n,K)
        if d:
            out.append(d)
    return tuple(out)


def selftest():
    rng=random.Random(8)
    totals=[0,0,0,0]
    for K,maxL in [(2,12),(3,10),(4,7),(5,6),(6,5),(7,5),(8,4)]:
        words=yes=no=nmoves=0
        for l in range(1,maxL+1):
            for w in product(range(1,K),repeat=l):
                ds=descendants(w,K)
                assert ds==all_certificates(w,K),(K,w,'certificate mismatch')
                for v in ds:
                    assert decision(w,v,K),(K,w,v,'false negative')
                    c=decision(w,v,K,True)
                    nmoves+=len(replay(w,v,K,c))
                    yes+=1
                for _ in range(20):
                    v=tuple(rng.randint(1,K-1) for i in range(rng.randint(1,l)))
                    assert decision(w,v,K)==(v in ds),(K,w,v,'mismatch')
                    no+=v not in ds
                words+=1
        print(K,words,yes,no,nmoves,flush=True)
        totals=[a+b for a,b in zip(totals,[words,yes,no,nmoves])]
        descendants.cache_clear()
    print('TOTAL',*totals,flush=True)


if __name__=='__main__':
    selftest()
