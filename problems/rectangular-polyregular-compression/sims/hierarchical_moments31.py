"""Exact nested moment basis and orbit-coefficient conversion.
Python 3, standard library only. Types are nonzero exponent vectors at
height zero; at greater height they are sorted tuples of child types.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import prod


def canonical(ts):
    return tuple(sorted(ts))


def compositions(n, h):
    if h == 1:
        yield (n,)
    else:
        for j in range(n + 1):
            for tail in compositions(n-j, h-1):
                yield (j,) + tail


@lru_cache(None)
def weight(t, depth):
    return sum(t) if depth == 0 else sum(weight(v, depth-1) for v in t)


@lru_cache(None)
def types(depth, h, k):
    if k <= 0:
        return ()
    if depth == 0:
        return tuple(compositions(k, h))
    pool = sorted(v for j in range(1, k+1) for v in types(depth-1, h, j))
    ws = [weight(v, depth-1) for v in pool]
    result = []
    def go(start, rem, seq):
        if rem == 0:
            result.append(tuple(seq))
            return
        for i in range(start, len(pool)):
            if ws[i] <= rem:
                go(i, rem-ws[i], seq+[pool[i]])
    go(0, k, [])
    return tuple(result)


@lru_cache(None)
def occupancy(t, depth):
    """Node counts at successive levels, not counting the root."""
    if depth == 0:
        return ()
    tails = [occupancy(v, depth-1) for v in t]
    return (len(t),) + tuple(sum(v[j] for v in tails) for j in range(depth-1))


@lru_cache(None)
def orbit_coefficient(t, s, depth):
    """Coefficient of a single representative of orbit s in moment t."""
    if weight(t, depth) != weight(s, depth):
        return 0
    if depth == 0:
        return int(t == s)
    if len(s) > len(t):
        return 0
    ans = 0
    for assignment in product(range(len(s)), repeat=len(t)):
        if len(set(assignment)) != len(s):
            continue
        bins = [[t[j] for j, b in enumerate(assignment) if b == i] for i in range(len(s))]
        if depth == 1:
            merged = [tuple(sum(col) for col in zip(*vs)) for vs in bins]
        else:
            merged = [canonical(c for v in vs for c in v) for vs in bins]
        ans += prod(orbit_coefficient(v, u, depth-1) for v,u in zip(merged,s))
    return ans


def to_moment_coefficients(depth, h, k, orbit):
    """Convert coefficients in the orbit-sum basis to exact moment basis."""
    ts = sorted(types(depth,h,k), key=lambda t:(occupancy(t,depth),t), reverse=True)
    remain = {s:Fraction(orbit.get(s,0)) for s in ts}
    out = {}
    for t in ts:
        v = remain[t]/orbit_coefficient(t,t,depth)
        if v:
            out[t] = v
            for s in ts:
                remain[s] -= v*orbit_coefficient(t,s,depth)
    assert all(v==0 for v in remain.values())
    return out


def mul(A,B):
    C=defaultdict(int)
    for a,x in A.items():
        for b,y in B.items():
            C[tuple(sorted(a+b))]+=x*y
    return dict(C)


def expand(t,depth,r,prefix=()):
    """Direct polynomial expansion; monomials are multisets of leaf-color labels."""
    if depth==0:
        return {tuple((prefix,c) for c,e in enumerate(t) for _ in range(e)):1}
    A={():1}
    for v in t:
        B=defaultdict(int)
        for i in range(r):
            for mon,coef in expand(v,depth-1,r,prefix+(i,)).items():
                B[mon]+=coef
        A=mul(A,B)
    return A


def representative(s,depth,prefix=()):
    if depth==0:
        return tuple((prefix,c) for c,e in enumerate(s) for _ in range(e))
    return tuple(sorted(mon for i,v in enumerate(s) for mon in representative(v,depth-1,prefix+(i,))))


def classify_quadratic_depth2(a,b,c):
    """a on same leaf square, b on distinct leaves same group, c across groups."""
    leaf2=(2,); leaf1=(1,)
    q_leaf=((leaf2,),)
    q_group=((leaf1,leaf1),)
    q_root=((leaf1,),(leaf1,))
    out=to_moment_coefficients(2,1,2,{q_leaf:a,q_group:b,q_root:c})
    assert out.get(q_leaf,0)==Fraction(a)-Fraction(b,2)
    assert out.get(q_group,0)==Fraction(b-c,2)
    assert out.get(q_root,0)==Fraction(c,2)
    return all(v>=0 for v in out.values())


def selftest():
    tri=0; brute=0; inversions=0
    for depth,h,maxk in [(1,2,5),(2,1,6),(2,2,4),(3,1,5),(4,1,4)]:
        for k in range(1,maxk+1):
            ts=types(depth,h,k)
            for t in ts:
                assert orbit_coefficient(t,t,depth)>0
                for s in ts:
                    c=orbit_coefficient(t,s,depth)
                    assert c>=0
                    assert not c or s==t or occupancy(s,depth)<occupancy(t,depth)
                    tri+=1
            # Exact conversion of a deterministic mixture of all moments.
            weights={t:Fraction((i%7)-3,i%4+1) for i,t in enumerate(ts)}
            orbit={s:sum(weights[t]*orbit_coefficient(t,s,depth) for t in ts) for s in ts}
            assert to_moment_coefficients(depth,h,k,orbit)=={t:v for t,v in weights.items() if v}
            inversions+=1
    for depth,h,k in [(1,2,4),(2,1,4),(2,2,3),(3,1,3)]:
        ts=types(depth,h,k)
        for t in ts:
            poly=expand(t,depth,k)
            for s in ts:
                assert poly.get(representative(s,depth),0)==orbit_coefficient(t,s,depth)
                brute+=1
    q=0
    for a,b,c in product(range(8),repeat=3):
        assert classify_quadratic_depth2(a,b,c)==(c<=b<=2*a)
        q+=1
    print(f'PASS: {tri} triangular entries; {inversions} exact conversions; {brute} independent expansion coefficients; {q} quadratic thresholds')

if __name__=='__main__': selftest()
