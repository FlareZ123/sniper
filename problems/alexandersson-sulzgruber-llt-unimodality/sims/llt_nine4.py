#!/usr/bin/env python3
"""Exact coefficient of a nine-vertex graph LLT polynomial (A4).

For a DAG, for fixed ordered block partition with unique source in each
selected internal subgraph, choose a nonempty set of incoming internal arcs
at every non-minimum vertex.  Forward cross-block arcs are independently
optional; backward arcs are absent.  See proof in manuscript.
"""
from collections import Counter
from itertools import combinations
from math import comb

PARENTS = [(), (), (1,), (1,), (0, 1, 2, 3), (0, 1, 2, 3),
           (0, 1, 2, 3), (2, 3, 6), (0, 1, 2, 3)]
N = len(PARENTS)
ARCS = [(u, v) for v, pp in enumerate(PARENTS) for u in pp]
assert N == 9 and len(ARCS) == len(set(ARCS)) == 21
assert all(0 <= u < v < N for u, v in ARCS)
assert [v for v, pp in enumerate(PARENTS) if not pp] == [0, 1]

def mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out

def polynomial(B):
    """B is the second block; roots must be in separate blocks."""
    if (0 in B) == (1 in B):
        return []
    d = [sum((u in B) == (v in B) for u in pp)
         for v, pp in enumerate(PARENTS)]
    if not all(d[2:]):
        return []
    cross = sum(u not in B and v in B for u, v in ARCS)
    f = [comb(cross, j) for j in range(cross+1)]
    for di in d[2:]:
        f = mul(f, [comb(di, j+1) for j in range(di)])
    return f

def main():
    # Coefficient by independent factorization, over ALL 84 size-six blocks.
    a = [0] * (len(ARCS)-N+3)
    valid = []
    group = Counter()
    for b in combinations(range(N), 6):
        B = set(b)
        f = polynomial(B)
        if f:
            valid.append(B)
            group[tuple(f)] += 1
        for i, x in enumerate(f):
            a[i] += x
    expected = [163,878,2125,3145,3437,3418,3547,3564,3021,2003,1001,364,91,14,1]
    assert a == expected
    print('Valid blocks:', len(valid), 'distinct polynomial profiles:', len(group))
    for f, m in sorted(group.items()):
        print(m, list(f))
    print('Factorized normalized polynomial:', a)
    assert a[4] > a[5] < a[6]

    # Second, literally enumerate every selected arc set and count each pair
    # (selected subset, block partition), with no polynomial factorization.
    # For each of 84 possible B, enumerate all subsets of the allowed arcs.
    # This includes invalid partitions, whose subsets never satisfy unique
    # minimum in both blocks.  A selected DAG is automatically acyclic.
    literal = [0]*(len(ARCS)+1)
    cases = 0
    for b in combinations(range(N), 6):
        B = set(b)
        if (0 in B) == (1 in B):
            # Both global sources would be minima of the same block.
            continue
        allowed = [(u,v) for u,v in ARCS if not (u in B and v not in B)]
        internal = [(1<<v) if (u in B)==(v in B) else 0 for u,v in allowed]
        # An admissible set must cover the seven nonroot vertices by internal arcs.
        cover = sum(1<<v for v in range(2,N))
        def go(j, used, mask):
            nonlocal cases
            if j == len(internal):
                cases += 1
                if mask == cover:
                    literal[used] += 1
                return
            go(j+1, used, mask)
            go(j+1, used+1, mask|internal[j])
        go(0,0,0)
    assert literal == [0]*(N-2)+expected
    print('Literal subset/block pairs tested:', cases)
    print('Literal coefficient:', literal)

if __name__ == '__main__':
    main()
