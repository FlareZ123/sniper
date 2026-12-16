#!/usr/bin/env python3
"""Independent finite regressions of the sparse-cocycle proof.
No external packages; all support masks and orientation signs exact.
"""
from collections import Counter
from itertools import combinations
from math import comb


def xor_support(n, family):
    stars = [set(q for q in combinations(range(n), 4) if set(t) <= set(q))
             for t in family]
    result = set()
    for star in stars:
        result ^= star
    return result


def classify_second(F):
    """Necessary equality pattern for s>=3 and no common pair."""
    s = len(F)
    pairs = Counter(p for t in F for p in combinations(t, 2))
    for pair, l in pairs.items():
        if l == s-1:
            core = [set(t) for t in F if set(pair) <= set(t)]
            last, = [set(t) for t in F if not set(pair) <= set(t)]
            if sum(len(t & last) == 2 for t in core) == 1:
                return True
    if s == 4:
        common = set.intersection(*(set(t) for t in F))
        if len(common) == 1:
            a, = common
            degree = Counter(v for t in F for v in t if v != a)
            if len(degree) == 4 and set(degree.values()) == {2}:
                return True
    return False


def exhaustive():
    total = ties = 0
    for n, cap in [(5, 5), (6, 5), (7, 5), (8, 4)]:
        tris = list(combinations(range(n), 3))
        quads = list(combinations(range(n), 4))
        masks = [sum(1 << i for i, q in enumerate(quads) if set(t) <= set(q))
                 for t in tris]
        for s in range(1, cap+1):
            for I in combinations(range(len(tris)), s):
                mask = 0
                F = [tris[i] for i in I]
                for i in I:
                    mask ^= masks[i]
                weight = mask.bit_count()
                bound = s*(n-s-2)
                common = len(set.intersection(*(set(t) for t in F))) >= 2
                assert weight >= bound
                assert (weight == bound) == common
                if s >= 3 and not common:
                    assert weight >= bound+2*(s-2)
                    if weight == bound+2*(s-2):
                        assert classify_second(F)
                        ties += 1
                if not mask:
                    assert s >= n-2
                    if s == n-2:
                        assert common
                total += 1
    print('exhaustive families:', total, 'second-weight equality families:', ties)


def literal(n, initial, moved):
    # Every unchanged row uses one global circular order.  Row 0 only is edited.
    full = [0]+initial
    rows = {v: ([x for x in full if x != v] if v else moved)
            for v in range(n)}
    pos = {v: {x:i for i,x in enumerate(row)} for v,row in rows.items()}
    odd = set()
    for q in combinations(range(n), 4):
        parity = 0
        for i,v in enumerate(q):
            a,b,c = q[:i]+q[i+1:]
            pa,pb,pc = pos[v][a],pos[v][b],pos[v][c]
            parity ^= ((pb-pa)%(n-1) > (pc-pa)%(n-1))
        if parity:
            odd.add(q)
    return odd


def witnesses():
    count = 0
    for n in range(6,25):
        for s in range(2,(n-2)//2+1):
            # a=0, b=1, x_i=2..s+1; move b after all x_i.
            xs = list(range(2,s+2)); rest = list(range(s+2,n))
            F = [(0,1,x) for x in xs]
            O = literal(n,[1]+xs+rest,xs+[1]+rest)
            assert O == xor_support(n,F)
            assert len(O) == s*(n-s-2)
            count += 1
            if s >= 3:
                # a=0, b=1, extras x1,...,x_{s-1}=2..s; z=s+1.
                xs = list(range(2,s+1)); z = s+1
                rest = list(range(s+2,n))
                F = [(0,1,x) for x in xs]+[(0,xs[0],z)]
                ini = [1]+xs[1:]+[z,xs[0]]+rest
                end = xs[1:]+[xs[0],1,z]+rest
                O = literal(n,ini,end)
                assert O == xor_support(n,F)
                assert len(O) == s*(n-s-2)+2*(s-2)
                count += 1
    # Rectangle equality, rank 4; swap two adjacent blocks.
    F = [(0,b,x) for b in (1,2) for x in (3,4)]
    for n in range(10,25):
        rest = list(range(5,n))
        O = literal(n,[1,2,3,4]+rest,[3,4,1,2]+rest)
        assert O == xor_support(n,F)
        assert len(O)==4*(n-6)+4
        count += 1
    # Exact critical order witnesses, beyond tiny exhaustive tests.
    for k in range(2,7):
        n = k*k+k+3; s = k+1
        xs = list(range(2,s+2)); rest = list(range(s+2,n))
        F = [(0,1,x) for x in xs]
        O = literal(n,[1]+xs+rest,xs+[1]+rest)
        assert O == xor_support(n,F)
        assert len(O) == k*(n-3)
        count += 1
    print('literal rotation witnesses:',count)


def cutoffs():
    checks = 0
    for k in range(2,101):
        critical = k*k+k+3
        for n in range(critical,critical+101):
            upper = 4*k*(n-3)//n
            for s in range(k+1,upper+1):
                w = s*(n-s-2)
                if w <= k*(n-3):
                    assert n == critical
                    assert w+2*(s-2) > k*(n-3)
                    assert min(s,n-2-s) == k+1 or min(s,n-2-s) <= k
                checks += 1
    print('integer cutoff checks:',checks)


if __name__ == '__main__':
    exhaustive()
    witnesses()
    cutoffs()
