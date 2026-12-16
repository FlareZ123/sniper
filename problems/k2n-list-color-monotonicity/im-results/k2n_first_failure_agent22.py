#!/usr/bin/env python3
"""Exact first failure for K_{2,n}, k >= 101, using bounded templates.

Proof: first-failure-localization-agent22.md. Every mathematical decision
uses integers (including n0, pruning, discrete minimization and count).
The theorem depends on the independently reviewed n-monotonicity proof.
"""
from itertools import combinations, combinations_with_replacement, product
from functools import lru_cache
import argparse
import json

# Exclusive colors 0,1 (left), 2,3 (right); special common 4,5,6;
# generic always-present common 7 represents k-5 distinct colors.
PAIRS = (((0, 2), (1, 3)), ((0, 3), (1, 2)))
GOOD = frozenset(frozenset(p) for group in PAIRS for p in group)
BAD = tuple(frozenset(p) for p in combinations(range(7), 2)
            if frozenset(p) not in GOOD)
EXCLUSIVE = tuple(p for group in PAIRS for p in group)


def first_window(k):
    t = k - 1
    a, b = t*t - 1, t*t
    def safe(n):
        return 16 * pow(a, n) > pow(b, n)
    lo, hi = 0, 1
    while safe(hi):
        lo, hi = hi, 2*hi
    while lo + 1 < hi:
        m = (lo + hi)//2
        if safe(m):
            lo = m
        else:
            hi = m
    return lo


def residual_weight(k, pair, leaves):
    """Integer conditional count after the explicitly listed leaves."""
    colors = frozenset(pair)
    out = 1
    for leaf in leaves:
        out *= k - len(colors - leaf)
    return out


def templates():
    """All required residual configurations, including symmetric duplicates."""
    for L in range(4):
        for exc in combinations_with_replacement(BAD, L):
            U = sum(len(o.intersection((4,5,6))) for o in exc)
            if U > 3:
                continue
            for d1, d2 in product(range(-5, 6), repeat=2):
                ds = (d1,d2)
                residual = list(exc)
                for d, group in zip(ds, PAIRS):
                    if d:
                        residual.extend([frozenset(group[int(d<0)])]*abs(d))
                yield exc, ds, tuple(residual)


def search(k, n, stop_at_first=True):
    t, p = k-1, k-2
    a, b = t*t-1, t*t
    generic = k-5
    uniform = k * pow(t,n) + k*t*pow(p,n)
    bits = 128
    scale = 1 << bits
    counts = dict(templates=0, pruned=0, evaluated=0)

    @lru_cache(maxsize=None)
    def ap(j): return pow(a,j)
    @lru_cache(maxsize=None)
    def bp(j): return pow(b,j)
    @lru_cache(maxsize=None)
    def kp_lower(T): return (ap(T) << bits)//bp(T)

    @lru_cache(maxsize=None)
    def base(T):
        # For a block of two opposite good leaves:
        # diagonal t^2; mixed pt; common-common p^2.
        return bp(T), pow(p*t,T), pow(p,2*T)

    def min_j(A1,A2,T):
        """First j with X(j+1)-X(j) >= 0, or T."""
        lo, hi = 0, T
        while lo < hi:
            j = (lo+hi)//2
            if A2*ap(T-j-1)*bp(j+1) >= A1*ap(j)*bp(T-j):
                hi = j
            else:
                lo = j+1
        return lo

    def full_count(residual,A1,A2,T,j):
        diag, mixed, off = base(T)
        X = A1*ap(j)*bp(T-j) + A2*ap(T-j)*bp(j)
        ans = X
        for x in (0,1,4,5,6,7):
            for y in (2,3,4,5,6,7):
                if x < 2 and y in (2,3):
                    continue
                if x==y==7:
                    ans += generic * pow(t,len(residual))*diag
                    ans += generic*(generic-1)*pow(p,len(residual))*off
                else:
                    mult = generic if 7 in (x,y) else 1
                    B = diag if x==y else mixed if x<4 or y<4 else off
                    ans += mult*residual_weight(k,(x,y),residual)*B
        return ans

    best = None
    witness = None
    for exc, ds, residual in templates():
        H = len(residual)
        if n < H or (n-H)%2:
            continue
        T=(n-H)//2
        counts['templates']+=1
        A1,A2 = (sum(residual_weight(k,pair,residual) for pair in group)
                 for group in PAIRS)
        L=len(exc)
        # D = sum (sigma^u - 1) with denominator t^L.
        den = pow(t,L)
        D = sum(pow(k,u)*pow(t,L-u)-den
                for c in (4,5,6) for u in [sum(c in o for o in exc)])
        rem = 2*den-D
        if rem <= 0:
            counts['pruned']+=1
            continue
        # Lower bound for D+2sqrt(C1*C2*kappa^T). Truncation
        # is *downward*, and hence this is a rigorous one-sided prune.
        # The 128-bit scale is not a completeness assumption: if unsure,
        # keep the template and evaluate exactly below.
        if 4*A1*A2*kp_lower(T)*den*den >= rem*rem*pow(t,2*H)*scale:
            counts['pruned']+=1
            continue
        j=min_j(A1,A2,T)
        actual=full_count(residual,A1,A2,T,j)
        counts['evaluated']+=1
        diff=actual-uniform
        if best is None or diff < best:
            best=diff
            witness={'exceptional_omissions':[sorted(o) for o in exc],
                     'good_imbalances':list(ds),
                     'opposite_blocks':[j,T-j]}
        if diff<0 and stop_at_first:
            return True,witness,counts
    return bool(best is not None and best<0), witness, counts


def first_failure(k):
    if k<101:
        raise ValueError('the proof of completeness requires k>=101')
    n0=first_window(k)
    tests=[]
    for n in range(n0+1,n0+4):
        fails,witness,counts=search(k,n)
        tests.append(dict(n=n,fails=fails,**counts))
        if fails:
            return dict(k=k,n0=n0,first_failure=n,witness=witness,tests=tests)
    raise AssertionError('the proven upper witness must appear in this window')


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('k',nargs='+',type=int)
    args=parser.parse_args()
    for k in args.k:
        print(json.dumps(first_failure(k),sort_keys=True),flush=True)

if __name__=='__main__':
    main()
