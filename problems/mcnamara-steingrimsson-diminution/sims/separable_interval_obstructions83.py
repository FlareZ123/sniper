#!/usr/bin/env python3
"""Finite obstruction patterns for a fixed separable lower permutation.

The theorem assumes the duplicated-block characterization of disconnected
separable intervals (McNamara--Steingrimsson Lemma 9.3 and its converse).
Zero-based permutation values; () denotes the empty permutation.
"""
from functools import lru_cache
from itertools import combinations
import argparse


def standardize(word):
    ranks = {v: i for i, v in enumerate(sorted(word))}
    return tuple(ranks[v] for v in word)


def combine(a, b, sign):
    if sign == '+':
        return a + tuple(v + len(a) for v in b)
    if sign == '-':
        return tuple(v + len(b) for v in a) + b
    raise ValueError(sign)


def indecomp(p, sign):
    """Indecomposability for the indicated signed sum."""
    n = len(p)
    return not any((max(p[:k]) == k - 1 if sign == '+' else
                    min(p[:k]) == n - k) for k in range(1, n))


@lru_cache(None)
def separating_cut(p):
    n = len(p)
    return next(((k, sg) for k in range(1, n) for sg in ('+', '-')
                 if (max(p[:k]) == k-1 if sg == '+' else min(p[:k]) == n-k)), None)


@lru_cache(None)
def is_separable(p):
    if len(p) <= 1:
        return True
    cut = separating_cut(p)
    if cut is None:
        return False
    k, _ = cut
    return is_separable(standardize(p[:k])) and is_separable(standardize(p[k:]))


def inflate(s, i, j, a, p):
    """Replace s[i:j], whose values are [a,a+j-i), by p.

    Also permits i=j and any 0<=a<=len(s): insert at position/value gaps.
    """
    d = len(p) - (j - i)
    def move(v):
        return v if v < a else v + d
    return (tuple(move(v) for v in s[:i]) + tuple(a + v for v in p)
            + tuple(move(v) for v in s[j:]))


@lru_cache(None)
def downset(p):
    out = {p}
    for i in range(len(p)):
        out.update(downset(standardize(p[:i] + p[i+1:])))
    return frozenset(out)


@lru_cache(None)
def short_extensions(rho, sign):
    """Complete small set of possible compressed indecomposable copies."""
    if len(rho) < 3:
        # The three direct-indecomposable triples, or their complements.
        triples = ((1, 2, 0), (2, 0, 1), (2, 1, 0))
        if sign == '-':
            triples = tuple(tuple(2-v for v in p) for p in triples)
        return tuple(p for p in triples if rho in downset(p))
    if indecomp(rho, sign):
        return (rho,)
    opp = '-' if sign == '+' else '+'
    return (combine((0,), rho, opp), combine(rho, (0,), opp))


@lru_cache(None)
def obstructions(s):
    """All upper witnesses; value maps to a disconnected lower endpoint.

    There are O(m^2) generated candidates for m=len(s). This deliberately
    does not minimize the basis or enumerate the downset of the actual top.
    """
    m = len(s)
    out = {}
    def add(i, j, a, rho):
        for sign in ('+', '-'):
            for g in short_extensions(rho, sign):
                low = inflate(s, i, j, a, g)
                high = inflate(s, i, j, a, combine(g, g, sign))
                if is_separable(high):
                    out[high] = low
    for i in range(m + 1):
        for a in range(m + 1):
            add(i, i, a, ())
        for j in range(i + 1, m + 1):
            seg = s[i:j]
            a = min(seg)
            if max(seg) - a == j-i-1:
                add(i, j, a, tuple(v-a for v in seg))
    return out


def occurs_separable(p, t):
    """Polynomial rectangle DP for separable p; t may be any permutation.

    A single chosen binary separating tree suffices. Memoized states use
    standardized rectangle subwords rather than explicit rectangle bounds.
    """
    @lru_cache(None)
    def f(p, t):
        if len(p) > len(t):
            return False
        if len(p) <= 1:
            return True
        n = len(p)
        cut = separating_cut(p)
        if cut is None:
            raise ValueError('Pattern is not separable')
        k, sg = cut
        p1, p2 = standardize(p[:k]), standardize(p[k:])
        for i in range(k, len(t) - (n-k) + 1):
            for a in range(1, len(t)):
                x = tuple(v for v in t[:i] if (v < a) == (sg == '+'))
                y = tuple(v for v in t[i:] if (v >= a) == (sg == '+'))
                if len(x) >= k and len(y) >= n-k and f(p1, standardize(x)) and f(p2, standardize(y)):
                    return True
        return False
    return f(p, t)


def find_obstruction(s, t):
    """Return (a,b) with s<=a<b<=t and (a,b) disconnected, or None."""
    if not occurs_separable(s, t):
        raise ValueError('Not an interval')
    for b, a in sorted(obstructions(s).items(), key=lambda ab: (len(ab[0]), ab[0])):
        if occurs_separable(b, t):
            return a, b
    return None


@lru_cache(None)
def sep(n):
    if n == 0:
        return ((),)
    if n == 1:
        return ((0,),)
    return tuple(sorted({combine(a,b,sg) for k in range(1,n)
                         for a in sep(k) for b in sep(n-k) for sg in ('+','-')}))


@lru_cache(None)
def direct_dup_lowers(t):
    """Independent scan of every contiguous position/value double block."""
    out = set()
    n = len(t)
    for i in range(n):
        for r in range(3, (n-i)//2+1):
            j = i+2*r
            p = t[i:j]
            if max(p)-min(p) != 2*r-1:
                continue
            x,y = standardize(p[:r]),standardize(p[r:])
            if x != y:
                continue
            for sg in ('+','-'):
                if indecomp(x,sg) and standardize(p) == combine(x,x,sg):
                    out.add(standardize(t[:i]+t[i+r:]))
    return frozenset(out)


@lru_cache(None)
def actual_disconnected(s,t):
    """Independent exact open-interval comparability graph, no duplication lemma."""
    vs = {u for u in downset(t) if len(s)<len(u)<len(t) and s in downset(u)}
    if not vs:
        raise ValueError('Expected rank at least three')
    adj = {u: set() for u in vs}
    for u in vs:
        for v in downset(u) & vs:
            adj[u].add(v)
            adj[v].add(u)
    seen = {next(iter(vs))}
    stack = list(seen)
    while stack:
        for v in adj[stack.pop()]-seen:
            seen.add(v)
            stack.append(v)
    return seen != vs


@lru_cache(None)
def bad_lowers(t, exact):
    """Lower patterns whose whole interval has a disconnected subinterval."""
    direct = ({s for s in downset(t) if len(t)-len(s)>=3 and actual_disconnected(s,t)}
              if exact else direct_dup_lowers(t))
    bad = set()
    for a in direct:
        bad.update(downset(a))
    for i in range(len(t)):
        bad.update(bad_lowers(standardize(t[:i]+t[i+1:]),exact))
    return frozenset(bad)


def census(maxn=8, exactn=7, ppmn=5):
    # Comparability-graph ground truth to exactn; independent double-block
    # scan thereafter. PPM is separately checked against mask/deletion closure.
    total = 0
    for n in range(1,maxn+1):
        intervals = bad_count = witnesses = 0
        for t in sep(n):
            d = downset(t)
            truth = bad_lowers(t,n<=exactn)
            for s in d:
                if not s:
                    continue
                if n<=exactn:
                    if n-len(s)>=3:
                        assert actual_disconnected(s,t) == (s in direct_dup_lowers(t))
                if n-len(s)<3:
                    continue
                B=obstructions(s)
                hit = set(B)&d
                assert bool(hit)==(s in truth), (s,t,truth,hit)
                for b in hit:
                    a=B[b]
                    assert s in downset(a) and a in direct_dup_lowers(b)
                    witnesses += 1
                if n<=ppmn:
                    assert bool(find_obstruction(s,t))==bool(hit)
                intervals += 1
                bad_count += bool(hit)
        total += intervals
        print(f'n={n} tops={len(sep(n))} intervals={intervals} obstructed={bad_count} witnesses={witnesses}',flush=True)
    print(f'PASS total={total}',flush=True)


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--maxn',type=int,default=8)
    parser.add_argument('--exactn',type=int,default=7)
    parser.add_argument('--ppmn',type=int,default=5)
    args=parser.parse_args()
    census(args.maxn,args.exactn,args.ppmn)
