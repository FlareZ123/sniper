#!/usr/bin/env python3
"""Exact threshold certificate for pinwheel covering, 3 <= k <= 6 (or higher if PASS).
Standard library only. Each accepted leaf is a constructive schedule or a
proved tail cutoff; no sampling or numerical optimizer is used.
"""
from fractions import Fraction as Q
from math import ceil, gcd
from functools import lru_cache
import sys


@lru_cache(None)
def threshold(k):
    if k <= 2:
        return Q(1)
    return sum((Q(1, 2**j + 1) for j in range(k-1)), Q(0)) + Q(1, 2**(k-1))


def merge(teams):
    m = {}
    for p, x in teams:
        m[p] = m.get(p, 0) + x
    return tuple(sorted(m.items()))


def density(teams):
    return sum((Q(x, p) for p, x in teams), Q(0))


def dyadic_kernel(j):
    # Position zero is the hole, position i has letter of its 2-adic valuation.
    return tuple((2**i+1, 1) for i in range(j)), 'R' + ''.join(
        chr(65 + (i & -i).bit_length()-1) for i in range(1, 2**j))


HOLES = [(((2,1),(3,1)), 'RABA'), (((3,2),(4,1)), 'RAABAA'),
         (((3,1),(5,3)), 'RBABBAB'), (((4,1),(7,5)), 'RBABBBABB'),
         (((5,2),(7,4)), 'RBABABBAB')]
FULL = [(((3,1),(4,1),(5,2),(7,1)), 'BDCABCAC')]


def validate_word(teams, word, holes):
    assert word.count('R') == holes
    assert set(word) <= set('R'+''.join(chr(65+i) for i in range(len(teams))))
    for i, (p, x) in enumerate(teams):
        c = chr(65+i)
        assert all(sum(word[(a+b) % len(word)] == c for b in range(p)) <= x
                   for a in range(len(word)))


def fits(teams, pattern):
    m = dict(teams)
    return all(m.get(p, 0) >= x for p, x in pattern)


@lru_cache(None)
def kernels(k):
    return HOLES + [dyadic_kernel(j) for j in range(3, k)]


def kernel_folds(teams, k):
    for pattern, word in kernels(k):
        if fits(teams, pattern):
            h = len(word)
            rest = merge(((p+h-1)//h, x) for p,x in teams if p not in dict(pattern))
            yield rest, Q(1,h), Q(h-1,h)


def sufficient(teams, k):
    if any(fits(teams, pattern) for pattern, word in FULL):
        return True
    ds = sorted((Q(x,p) for p,x in teams), reverse=True)
    S = Q(0)
    for j,d in enumerate(ds[:k-1], 1):
        S += d
        if S >= threshold(j):
            return True
    return False


def single_fold(teams, a, x):
    assert 0 < x < a
    return merge(((p*(a-x)+a-1)//a, y) for p,y in teams if p != a)


@lru_cache(maxsize=500000)
def solved(teams, k):
    if sufficient(teams, k):
        return True
    for a,x in teams:
        if x >= a:
            return True
        rest = single_fold(teams, a, x)
        if rest and solved(rest, k):
            return True
    return any(rest and solved(rest, k) for rest, _, _ in kernel_folds(teams,k))


def bound(prefix, k, stop):
    """Search fold trees for an exact valid cutoff, or None if no cutoff found.
    Unknown periods p become at most R*p+E.  Folds never add teams.
    Any cutoff <= stop is sufficient, so the search may terminate early.
    """
    S = density(prefix)
    best = None
    def rec(teams, R, E):
        nonlocal best
        if sufficient(teams,k):
            best = Q(0)
            return True
        n = len(teams) + k-len(prefix)
        if n < k:
            q = threshold(n)-density(teams)
            if q <= 0:
                best = Q(0)
                return True
            D = threshold(k)-S-q*R
            if D > 0:
                C = q*E/D
                if best is None or C < best:
                    best = C
                if C <= stop:
                    return True
        for a,x in teams:
            if x >= a:
                best = Q(0)
                return True
            u = Q(a-x,a)
            e = Q(a-gcd(a,x),a)
            if rec(single_fold(teams,a,x), R*u, E*u+e):
                return True
        for rest,u,e in kernel_folds(teams,k):
            if rec(rest, R*u, E*u+e):
                return True
        return False
    rec(prefix,Q(1),Q(0))
    return best


def verify(k):
    assert 3 <= k <= 26
    for pattern,word in kernels(k):
        validate_word(pattern,word,1)
    for pattern,word in FULL:
        validate_word(pattern,word,0)
    print('k', k, 'T', threshold(k), flush=True)
    # Each row: visited, prefix/subset solved, cutoff/terminal solved,
    # exact periodic one-hole terminal, expanded.
    stats = [[0]*5 for _ in range(k+1)]
    bounds = [Q(0)]*(k+1)
    bmax = ceil(threshold(k-1)/(threshold(k)-threshold(k-1)))-1
    print('bmax', bmax, flush=True)
    def go(prefix):
        j=len(prefix)
        p=prefix[-1][0]
        stats[j][0]+=1
        if sufficient(prefix,k):
            stats[j][1]+=1
            return
        if j==k:
            assert density(prefix)>=threshold(k)
            assert solved(prefix,k), ('FINITE FAILURE',prefix)
            stats[j][2]+=1
            return
        C=bound(prefix,k,p+1)
        if C==0:
            stats[j][1]+=1
            return
        if C is None:
            assert j==k-1, ('UNBOUNDED PREFIX',prefix)
            assert any(fits(prefix,pattern) and density(prefix)+Q(1,len(word)) <= threshold(k)
                       for pattern,word in kernels(k)), ('UNBOUNDED PREFIX',prefix)
            stats[j][3]+=1
            return
        bounds[j]=max(bounds[j],C)
        if C<=p+1:
            stats[j][2]+=1
            return
        stats[j][4]+=1
        S=density(prefix)
        for q in range(p+1,ceil(C)):
            if j==k-1:
                x=max(1,ceil(q*(threshold(k)-S)))
                if x<q:
                    go(prefix+((q,x),))
            else:
                for x in range(1,q):
                    go(prefix+((q,x),))
    H=threshold(k-1)
    for a in range(2,bmax):
        for x in range(1,a):
            R=Q(a-x,a); E=Q(a-gcd(a,x),a)
            C=H*E/(threshold(k)-Q(x,a)-H*R)
            for b in range(a+1,ceil(C)):
                for y in range(1,b):
                    go(((a,x),(b,y)))
        if a%20==0:
            print('through a',a,'visited',[s[0] for s in stats[2:]],flush=True)
    for j in range(2,k+1):
        assert stats[j][0]==sum(stats[j][1:])
        print('depth',j,'stats',stats[j],'max cutoff',bounds[j],flush=True)
    print('PASS k',k,flush=True)

if __name__=='__main__':
    kmax=int(sys.argv[1]) if len(sys.argv)>1 else 6
    for k in range(3,kmax+1):
        verify(k)
