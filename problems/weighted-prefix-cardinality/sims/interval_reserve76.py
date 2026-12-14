#!/usr/bin/env python3
"""One-b reserve frontier conditioned on the pure-a leaf depth.

Exhaustive all-stock replay (not a UD-code census). Standard library only.
"""
from itertools import product
from random import Random


def mass(f):
    return sum(c << r for r, c in enumerate(f))


def expand(f):
    return tuple((f[r] if r < len(f) else 0) + (f[r-1] if r else 0)
                 for r in range(len(f)+1))


def greedy(f, w):
    if w < 0 or min(f, default=0) < 0:
        return None
    f = list(f)
    for r in range(len(f)-1, -1, -1):
        q = min(f[r], w >> r)
        f[r] -= q
        w -= q << r
    return tuple(f) if w == 0 else None


def interval_feasible(W, t, m):
    """Can t be the pure-a leaf depth (K+1 means free) with >=m one-b frees?

    Return a full stock witness, or None. Reserve consecutive b positions
    min(t,K)-m+1,...,min(t,K) and the axis through its forced selection.
    """
    K = len(W); L = min(t, K)
    if not (1 <= t <= K+1 and 0 <= m <= L):
        return None
    exterior = (0,); protected = (1,); stocks = [(1,)]
    for j,w in enumerate(W, 1):
        # Protected at the start of the deletion at depth j.
        z = [0]*(j+1)
        z[j] = int(j <= t)
        z[j-1] = max(0, min(j,L)-(L-m))
        A = expand(exterior); B = expand(protected)
        if any(c > b for c,b in zip(z,B)):
            return None
        outside = tuple(a+b-c for a,b,c in zip(A,B,z))
        if j == t:
            w -= 1 << j
            z[j] -= 1
        exterior = greedy(outside,w)
        if exterior is None:
            return None
        protected = tuple(z)
        stocks.append(tuple(a+b for a,b in zip(exterior,protected)))
    return stocks


def interval_frontier(W):
    """Maximum one-b reserve h for each possible axis termination t."""
    K = len(W); ans = {}
    for t in range(1,K+2):
        if interval_feasible(W,t,0) is None:
            continue
        lo,hi = 0,min(t,K)
        while lo < hi:
            mid = (lo+hi+1)//2
            if interval_feasible(W,t,mid) is None:
                hi = mid-1
            else:
                lo = mid
        ans[t] = lo
    return ans


def all_profile_states(K):
    """Enumerate all profiles and all stocks tagged by axis leaf depth."""
    P = {():{((1,),0)}}
    for j in range(1,K+1):
        Q = {}
        for W,S in P.items():
            for f,t in S:
                E = expand(f); V = mass(E)
                for g in product(*(range(v+1) for v in E)):
                    w = V-mass(g)
                    u = j if (not t and not g[j]) else t
                    Q.setdefault(W+(w,),set()).add((g,u))
        P = Q
    return P


def brute_frontier(S,K):
    ans = {}
    for f,t in S:
        t = t or K+1
        ans[t] = max(ans.get(t,0), f[K-1])
    return ans


def check(W,S):
    K = len(W); want = brute_frontier(S,K)
    got = interval_frontier(W)
    assert got == want, (W,got,want)
    count = 0
    for t in range(1,K+2):
        for m in range(min(t,K)+1):
            path = interval_feasible(W,t,m)
            assert (path is not None) == (t in want and m <= want[t]), (W,t,m)
            if path is not None:
                for j,w in enumerate(W,1):
                    E=expand(path[j-1]); f=path[j]
                    assert all(a<=b for a,b in zip(f,E)) and mass(E)-mass(f)==w
                    assert bool(f[j]) == (j<t)
                assert path[-1][K-1]>=m
            count += 1
    return count


def replay():
    P=all_profile_states(4)
    n=sum(check(W,S) for W,S in P.items())
    print('depth 4 all profiles',len(P),'tagged final stocks',sum(map(len,P.values())), 'quota comparisons',n,flush=True)
    rng=Random(761215); n=tests=0
    for _ in range(700):
        f=(1,);W=[];S={(f,0)};K=rng.randint(1,8)
        for j in range(1,K+1):
            E=expand(f);g=tuple(rng.randrange(v+1) for v in E);w=mass(E)-mass(g)
            if any(sum(expand(x))>25 for x,t in S):break
            T=set()
            for x,t in S:
                A=expand(x);v=mass(A)-w
                for y in product(*(range(c+1) for c in A)):
                    if mass(y)==v:
                        T.add((y,j if not t and not y[j] else t))
            if len(T)>1500:break
            W.append(w);f=g;S=T
            tests+=check(tuple(W),S);n+=1
    print('random exact prefixes',n,'quota comparisons',tests,flush=True)
    W=(0,2,12,4); print('lex-first obstruction',W,interval_frontier(W))
    assert max(interval_frontier(W).values())>=2
    print('PASS',flush=True)


if __name__=='__main__':
    replay()
