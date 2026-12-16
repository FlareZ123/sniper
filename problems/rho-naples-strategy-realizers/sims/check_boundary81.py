#!/usr/bin/env python3
"""Independent literal census and forced-prefix inverse construction (zero based)."""
from itertools import product
from collections import defaultdict, Counter
from functools import lru_cache
from math import comb
import random


def step(H, a, r):
    # Ordered explicit search, deliberately not the max/min filter Lean definition.
    for p in range(a, max(-1, a-r-1), -1):
        if p in H:
            return H-{p}
    for p in range(a+1, max(H, default=-1)+1):
        if p in H:
            return H-{p}
    return None


def trace(a, r):
    H = frozenset(range(len(a)))
    for i, (x, v) in enumerate(zip(a, r)):
        G = step(H, x, v)
        if G is None:
            return False, i, H
        H = G
    return True, len(a), H


def le(r,s):
    return all(x<=y for x,y in zip(r,s))


def boundary(D, U):
    n=len(D[0]); M=[]; F=[]
    for r in D:
        if r in U:
            if all(r[:i]+(r[i]-1,)+r[i+1:] not in U for i in range(n) if r[i]):
                M.append(r)
        elif all(r[:i]+(r[i]+1,)+r[i+1:] in U for i in range(n) if r[i]<i):
            F.append(r)
    return tuple(M),tuple(F)


def reconstruct(n, M, F):
    """All preferences, using exactly the true min/max boundaries of an up-set."""
    if not M:
        return []
    cut = [max(i for i,v in enumerate(f) if v<i) for f in F]
    allH=frozenset(range(n))
    out=[]
    def go(a, sm, sf):
        i=len(a)
        if i==n:
            out.append(a); return
        cap=n-1
        for m,H in zip(M,sm):
            cap=min(cap,max(H)+m[i])
        forced=set()
        for f,H,k in zip(F,sf,cut):
            if k>i:
                cap=min(cap,max(H)+f[i])
            elif k==i:
                forced.add(max(H)+f[i]+1)
        if len(forced)>1:
            return
        if forced:
            x=next(iter(forced))
            xs=(x,) if 0<=x<=cap else ()
        else:
            xs=range(cap+1)
        for x in xs:
            mm=tuple(step(H,x,m[i]) for m,H in zip(M,sm))
            ff=tuple(step(H,x,f[i]) if k>i else None for f,H,k in zip(F,sf,cut))
            assert all(H is not None for H in mm)
            assert all(H is not None for H,k in zip(ff,cut) if k>i)
            assert all(step(H,x,f[i]) is None for f,H,k in zip(F,sf,cut) if k==i)
            go(a+(x,),mm,ff)
    go((),(allH,)*len(M),(allH,)*len(F))
    return out


def principal(a):
    n=len(a); G=H=frozenset(range(n)); out=[]
    for i,x in enumerate(a):
        r=max(0,x-max(G)); out.append(r)
        G=step(G,x,i); H=step(H,x,r)
        if H is None: return None
    return tuple(out)


def principal_words(n,r):
    H=frozenset(range(n)); out=[]
    def go(a,G,H):
        i=len(a)
        if i==n:
            out.append(a); return
        if r[i]:
            x=max(G)+r[i]
            if x<n and max(G)==max(H):
                go(a+(x,),G-{max(G)},H-{max(H)})
        else:
            for x in range(max(H)+1):
                go(a+(x,),step(G,x,i),step(H,x,0))
    go((),H,H)
    return out


def all_upsets(D):
    """Enumerate all up-sets via all antichains, not 2^|D| subsets."""
    above=[frozenset(s for s in D if le(r,s)) for r in D]
    def go(start,A,U):
        yield U
        for j in range(start,len(D)):
            if all(not le(r,D[j]) and not le(D[j],r) for r in A):
                yield from go(j+1,A+(D[j],),U|above[j])
    yield from go(0,(),frozenset())


def census(n,full_upsets):
    D=tuple(product(*(range(i+1) for i in range(n))))
    fibres=defaultdict(set); P=defaultdict(set); checks=0
    for a in product(range(n),repeat=n):
        U=frozenset(r for r in D if trace(a,r)[0]); fibres[U].add(a)
        M,F=boundary(D,U)
        for f in F:
            ok,i,H=trace(a,f)
            assert not ok and i==max(j for j,v in enumerate(f) if v<j)
            assert a[i]==max(H)+f[i]+1
            checks+=1
        p=principal(a)
        assert (p is not None)==(len(M)==1)
        if p is not None:
            assert p==M[0]
            P[p].add(a)
        for m in M:
            b=tuple(x-v for x,v in zip(a,m))
            assert min(b)>=0 and trace(b,(0,)*n)[0]
    allU=all_upsets(D) if full_upsets else iter(fibres)
    seen=0
    for U in allU:
        seen+=1; M,F=boundary(D,U)
        got=reconstruct(n,M,F)
        assert len(got)==len(set(got)) and set(got)==fibres.get(U,set()),(n,U,got,fibres.get(U))
        active={max(i for i,v in enumerate(f) if v<i) for f in F if any(v<i for i,v in enumerate(f))}
        projected={tuple(x for i,x in enumerate(a) if i not in active) for a in got}
        assert len(projected)==len(got)
        if len(active)==n-1 and got: assert len(got)==1 and len(M)==1
    assert len(P)==len(D)
    for r,A in P.items():
        B=principal_words(n,r)
        assert len(B)==len(set(B)) and set(B)==A
    print(f'n={n}: words={n**n}, strategies={len(D)}, realized={len(fibres)}, upsets checked={seen}, maximal-failure checks={checks}, principal words={sum(map(len,P.values()))}',flush=True)
    return seen,checks

if __name__=='__main__':
    C=Z=0
    for n in range(1,6):
        x,y=census(n,n<=4);C+=x;Z+=y
    print(f'PASS {C} exact inverse fibres, {Z} maximal-failure equations',flush=True)
