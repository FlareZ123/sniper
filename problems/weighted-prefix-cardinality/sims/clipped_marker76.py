#!/usr/bin/env python3
"""Exact long-marker-only optimizer via rank-restricted clipped dyadic carries.

No dependency for replay. Counts are compressed by rank (not literal nodes).
The exact greedy formula, clipping and DP are proved in the companion note.
The algorithm does not optimize the cardinality of the preceding short code.
"""
from itertools import product
from functools import lru_cache
from random import Random
import argparse


def mass(f):
    return sum(c << r for r, c in enumerate(f))


def expand(f):
    return tuple((f[r] if r < len(f) else 0) + (f[r-1] if r else 0)
                 for r in range(len(f)+1))


def greedy(f, w):
    if w < 0:
        return None
    f = list(f)
    for r in range(len(f)-1, -1, -1):
        q = min(f[r], w >> r)
        f[r] -= q
        w -= q << r
    return tuple(f) if w == 0 else None


def exact_min_d(W):
    """A76 exact threshold-reserve theorem, standalone implementation."""
    K = len(W)
    def test(d):
        G = P = (1,)
        for j, w in enumerate(W, 1):
            G = greedy(expand(G), w)
            if G is None or not any(G):
                return False
            a = max(0, j-d)
            if any(G[a:]):
                P = G
            else:
                X = list(expand(P))
                if not X[a]:
                    return False
                X[a] -= 1
                Y = greedy(X, w)
                if Y is None:
                    return False
                P = list(Y)
                P[a] += 1
                P = tuple(P)
        return True
    if not test(K):
        return None
    lo, hi = 0, K
    while lo < hi:
        mid = (lo+hi)//2
        if test(mid):
            hi = mid
        else:
            lo = mid+1
    return lo


def cumulative(f):
    s = 0
    out = []
    for r, c in enumerate(f):
        s += c << r
        out.append(s)
    return tuple(out)


def carries(f):
    return tuple(s >> (r+1) for r, s in enumerate(cumulative(f)))


def greedy_formula(f, w):
    """Return exact cumulative low mass after greedy, even for gapped stock."""
    if w < 0 or w > mass(f):
        return None
    L = cumulative(f)
    vals = [v - (w % (1 << (r+1))) for r, v in enumerate(L)]
    # Full target, not its residue, at the maximal represented rank.
    if not vals:
        return () if w == 0 else None
    vals[-1] = L[-1]-w
    if min(vals) < 0:
        return None
    for r in range(len(vals)-2, -1, -1):
        vals[r] = min(vals[r], vals[r+1])
    return tuple(vals)


def residuals(R0, W):
    R = [R0]
    for w in W:
        R.append(3*R[-1]-w)
    return R


def high_expand(h, j, d):
    """High vector is in b-count order, at depths j-1 and j."""
    return tuple((h[b] if b < len(h) else 0) + (h[b-1] if b else 0)
                 for b in range(min(j,d)+1))


def high_mass(h, j):
    return sum(c << (j-b) for b, c in enumerate(h))


def low_step(C, j, d, Rprev, R, w, B, cap):
    """Exact low feasibility and clipped next low carry vector.

    Previous clipped carries use cap + (w>0). The top low carry is retained
    for simplicity, although determined by the high vector and total mass.
    The caller checks local high feasibility and nonnegative low spend/B.
    """
    a = max(0,j-d)
    if not a:
        return () if B == 0 else None
    assert B >= 0
    assert len(C) == a-1
    out = [0]*a
    out[-1] = min(cap, B >> a)
    # All lower ranks receive only previous low stock, not high arrivals.
    for r in range(a-2,-1,-1):
        modulus = 1 << (r+1)
        rho = R % modulus
        e = w % modulus
        rho_prev = Rprev % modulus
        rho_prev_low = Rprev % (modulus//2)
        n = rho_prev + 2*rho_prev_low - e - rho
        assert n % modulus == 0
        beta = n // modulus
        assert -int(w>0) <= beta <= 1
        A = C[r] + (C[r-1] if r else 0) + beta
        if A < 0:
            return None
        bit = (R >> (r+1)) & 1
        out[r] = min(cap, A, 2*out[r+1]+bit)
    return tuple(out)


def _pareto(S):
    """Componentwise maximal carries per high vector; optional, exact."""
    ans = []
    for c in sorted(S, reverse=True):
        if not any(all(x>=y for x,y in zip(t,c)) for t in ans):
            ans.append(c)
    return ans


def marker_dp(W,d=None,prune=True,trace=False):
    """Return d, maximal h, min long-marker cost, and diagnostics/witness.

    When d is supplied, h is the maximal number of free nodes of EXACT
    b-count d (higher ranks are not forbidden); cost only applies if d is
    the least feasible b-count. With no d, exact_min_d establishes that.
    Returns None if full profile infeasible or residual empty.
    """
    W = tuple(W); K = len(W)
    if any(w<0 for w in W):
        raise ValueError('negative demand')
    opt = d is None
    if opt:
        d = exact_min_d(W)
        if d is None:
            return None
    if not 0<=d<=K:
        raise ValueError('d out of range')
    R = residuals(1,W)
    if min(R)<=0:
        return None
    remaining = [0]*(K+1)
    for j in range(K-1,-1,-1):
        remaining[j] = remaining[j+1] + int(W[j]>0)
    states = {(1,): {()}}
    history = [{((1,),()): None}] if trace else None
    stats = {'states':[1], 'unpruned':[1], 'transitions':0}
    for j,w in enumerate(W,1):
        nexts = {}; predecessors = {}
        for h, carrs in states.items():
            E = high_expand(h,j,d)
            e = high_mass(E,j)
            # Enumerate high residuals. If no demand, no tokens can be spent.
            choices = (E,) if w==0 else product(*(range(v+1) for v in E))
            for g in choices:
                H = high_mass(g,j)
                u = w-e+H
                B = R[j]-H
                if u<0 or B<0 or (j<=d and (u or B)):
                    continue
                for C in carrs:
                    stats['transitions'] += 1
                    D = low_step(C,j,d,R[j-1],R[j],w,B,remaining[j])
                    if D is None:
                        continue
                    dest = nexts.setdefault(g,set())
                    if D not in dest:
                        dest.add(D)
                        if trace:
                            predecessors[(g,D)] = (h,C)
        stats['unpruned'].append(sum(map(len,nexts.values())))
        if prune:
            states = {h:set(_pareto(S)) for h,S in nexts.items()}
        else:
            states = nexts
        stats['states'].append(sum(map(len,states.values())))
        if trace:
            history.append({(h,C):predecessors[(h,C)] for h,S in states.items() for C in S})
        if not states:
            return None
    h = max(g[d] for g in states)
    cost = max(1<<d,(1<<(d+1))-h) if opt and h else None
    if opt:
        assert h>0 and all(not any(g[:d]) for g in states)
    result = {'d':d, 'h':h, 'cost':cost, 'stats':stats}
    if trace:
        s = next((g,C) for g,S in states.items() if g[d]==h for C in S)
        path = [s]
        for j in range(K,0,-1):
            path.append(history[j][path[-1]])
        path.reverse()
        # Lift the compressed state path to genuine complete histograms.
        f = (1,); stocks=[f]
        for j,w in enumerate(W,1):
            g,D = path[j]; E = expand(f); a=max(0,j-d)
            high = tuple(reversed(g)); U = w-mass(E[a:])*(1<<a)+high_mass(g,j)
            # mass(E[a:]) above uses local indices; multiplying restores ranks.
            low = greedy(E[:a],U)
            assert low is not None
            assert all(x<=y for x,y in zip(high,E[a:]))
            f = low+high
            assert mass(f)==R[j]
            assert tuple(min(remaining[j],v) for v in carries(low))==D
            stocks.append(f)
        result['stocks']=stocks
    return result


@lru_cache(maxsize=100000)
def all_residuals(E,w):
    """Independent exact enumeration of EVERY feasible count selection."""
    if w<0 or w>mass(E):
        return ()
    vals = []
    for f in product(*(range(v+1) for v in E)):
        if mass(f)==mass(E)-w:
            vals.append(f)
    return tuple(vals)


def brute(W):
    S={(1,)}
    for w in W:
        S={g for f in S for g in all_residuals(expand(f),w)}
    return S


def exhaustive_profiles(K):
    """All positive-residual feasible profiles by independent stock census."""
    level = {():{(1,)}}
    for j in range(K):
        nxt={}
        for W, S in level.items():
            out={}
            for f in S:
                E=expand(f); v=mass(E)
                for g in product(*(range(x+1) for x in E)):
                    r=mass(g)
                    if r:
                        out.setdefault(v-r,set()).add(g)
            for w,S1 in out.items():
                nxt[W+(w,)]=S1
        level=nxt
    return level


def replay():
    # Arbitrary gapped stocks: direct greedy, formula, and exact subsets.
    n=0
    for E in product(range(3),repeat=5):
        vals={mass(x) for x in product(*(range(c+1) for c in E))}
        for w in range(mass(E)+2):
            g=greedy(E,w); q=greedy_formula(E,w)
            assert (g is not None)==(w in vals)==(q is not None)
            if g is not None:
                assert cumulative(g)==q
            n+=1
    print('gapped stock exact comparisons',n,flush=True)
    n=tests=stocks=0
    for W,S in exhaustive_profiles(4).items():
        for d in range(5):
            q=marker_dp(W,d,trace=True)
            assert q is not None and q['h']==max(f[4-d] for f in S),(W,d,q,S)
            tests+=1
        q=marker_dp(W,trace=True)
        a=max(r for f in S for r,c in enumerate(f) if c)
        h=max(f[a] for f in S)
        assert (q['d'],q['h'])==(4-a,h)
        n+=1;stocks+=len(S)
    print('all depth-four profiles',n,'stocks',stocks,'rank tests',tests,flush=True)
    rng=Random(761214)
    n=0
    # Generate genuine profiles by literal histogram choices; limit expensive
    # exact brute states using small stocks, never claim a census at depth>4.
    for t in range(1000):
        K=rng.randint(1,7); f=(1,);W=[];S={(1,)}
        for j in range(1,K+1):
            E=expand(f)
            g=tuple(rng.randint(0,c) for c in E)
            if not any(g):
                z=next(r for r,c in enumerate(E) if c)
                g=g[:z]+(1,)+g[z+1:]
            w=mass(E)-mass(g)
            # avoid combinatorial explosion in this diagnostic only
            if sum(E)>25 or any(sum(expand(x))>30 for x in S):break
            S={q for x in S for q in all_residuals(expand(x),w)}
            if len(S)>1000:break
            W.append(w);f=g
            a=max(r for x in S for r,c in enumerate(x) if c)
            h=max(x[a] for x in S)
            A=marker_dp(W,trace=True)
            B=marker_dp(W,prune=False)
            assert (A['d'],A['h'])==(B['d'],B['h'])==(j-a,h)
            n+=1
    print('random exact prefixes',n,flush=True)
    # Test the clipping step independently on random complete inventories and
    # legal high choices. This includes gapped arbitrary low stocks.
    n=0
    for t in range(20000):
        j=rng.randint(2,35);d=rng.randrange(j);a=j-d
        f=tuple(rng.randrange(0,100) for _ in range(j))
        E=expand(f); h=tuple(rng.randrange(x+1) for x in E[a:]);
        U=rng.randrange(mass(E[:a])+1) if E[:a] else 0
        w=U+mass(E[a:])*(1<<a)-mass(h)*(1<<a)
        R0=mass(f);R=3*R0-w;B=R-mass(h)*(1<<a)
        cap=rng.randint(0,20);prev=cap+int(w>0)
        C=tuple(min(prev,c) for c in carries(f[:a-1]))
        g=greedy(E[:a],U);D=low_step(C,j,d,R0,R,w,B,cap)
        assert (g is not None)==(D is not None),(j,d,f,h,U,w,C,D)
        if g is not None:
            assert D==tuple(min(cap,c) for c in carries(g))
        n+=1
    print('arbitrary clipped low-step comparisons',n,flush=True)
    print('PASS',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--profile',nargs='*',type=int)
    ap.add_argument('--no-prune',action='store_true');ap.add_argument('--trace',action='store_true')
    args=ap.parse_args()
    if args.profile is not None:
        print(marker_dp(args.profile,prune=not args.no_prune,trace=args.trace))
    else:
        replay()
