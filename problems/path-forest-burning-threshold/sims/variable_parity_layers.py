#!/usr/bin/env python3
"""Exact finite cores for variable-cardinality six-layer odd partitions."""
from functools import lru_cache
from itertools import combinations
PAIRS = tuple(combinations(range(4), 2))

def primitive(w):
    p = tuple(x for x in w if x > 0)
    q = tuple(-x for x in w if x < 0)
    if not p or not q or sum(p) != sum(q):
        return False
    P = Q = 1
    for x in p:
        P |= P << x
    for x in q:
        Q |= Q << x
    return (P & Q) == (1 | (1 << sum(p)))

def primitive_blocks(D):
    """Exhaustive reverse merging of opposite-sign terms."""
    level = {(-x, x) for x in range(1, D // 2 + 1)}
    for k in range(2, D + 1):
        yield from sorted(level)
        if k == D:
            break
        nextlevel = set()
        tested = set()
        for w in level:
            for x in set(w):
                rest = list(w)
                rest.remove(x)
                for y in range(1, D):
                    pair = (x+y, -y) if x > 0 else (x-y, y)
                    v = tuple(sorted(rest + list(pair)))
                    if v[-1] - v[0] > D:
                        break
                    if v not in tested:
                        tested.add(v)
                        if primitive(v):
                            nextlevel.add(v)
        level = nextlevel

@lru_cache(None)
def options(target):
    out = []
    if target < 0 or target % 2:
        return ()
    def visit(j, residual, counts):
        if j == 4:
            if residual == 0 and sum(counts) % 2 == 0:
                mask = sum(1 << k for k, (a, b) in enumerate(PAIRS)
                           if counts[a] and counts[b])
                out.append((tuple(counts), mask))
            return
        v = 2*j+1
        for x in range(residual // v + 1):
            visit(j+1, residual-x*v, counts+[x])
    visit(0, target, [])
    return tuple(out)

@lru_cache(None)
def allocates(w, A):
    k = len(w)
    O = sum(x % 2 for x in w)
    assert sum(w) == 0 and O % 2 == 0
    capacity = tuple(k-O if l == A else k for l in range(4))
    rows = [tuple((counts, mask) for counts, mask in
                  options(16-(x % 2)*(2*A+1)+x)
                  if all(a <= b for a, b in zip(counts, capacity)))
            for x in w]
    rows.sort(key=len)
    odd = k % 2
    @lru_cache(None)
    def search(i, cap, mask):
        if i == k:
            return not any(cap) and (not odd or any(
                (mask >> j & 1) and (mask >> (5-j) & 1)
                for j in range(3)))
        for counts, cooccur in rows[i]:
            if all(a <= b for a, b in zip(counts, cap)):
                rem = tuple(b-a for a, b in zip(counts, cap))
                if search(i+1, rem, (mask | cooccur) if odd else 0):
                    return True
        return False
    return search(0, capacity, 0)

def main():
    W = tuple(primitive_blocks(11))
    assert len(W) == len(set(W)) == 379
    expected = [10,44,92,138,154,154,138,92,44,10]
    expected_primary = [0,0,0,0,1,1,5,5,0,0]
    expected_pairs = [0,0,0,0,3,4,35,40,0,0]
    range_total = pair_total = 0
    for a in range(1,11):
        U = [w for w in W if w[0] >= -a and w[-1] <= 11-a]
        F = [w for w in U if not allocates(w,3)]
        assert len(F) == expected_primary[a-1]
        assert len(U) == expected[a-1]
        range_total += len(U)
        if F:
            G = [w for w in U if not allocates(w,2)]
            assert not set(F) & set(G)
            for f in F:
                for g in G:
                    w = tuple(sorted(f+g))
                    assert allocates(w,3) and allocates(w,2), (f,g)
            pairs = len(F)*len(G)
            assert pairs == expected_pairs[a-1]
            pair_total += pairs
        else:
            G = []
        print('range',-a,11-a,'blocks',len(U),'exceptions',len(F),len(G),'pairs',len(F)*len(G))
    assert (range_total,pair_total)==(876,82)
    print('PASS general spread 11:',range_total,'range/block cases;',pair_total,'paired exceptions')
    V = tuple(primitive_blocks(20))
    assert len(V) == len(set(V)) == 14688
    restricted = [w for w in V if w[0] >= -13 and
                  all(x % 2 == 0 or abs(x) <= 3 for x in w)]
    assert len(restricted)==933 and sum(len(w)%2 for w in restricted)==483
    for w in restricted:
        assert allocates(w,3),w
    print('PASS restricted spread 20:',len(restricted),'primitive blocks;',
          sum(len(w)%2 for w in restricted),'odd central matchings')
    assert allocates((0,),2) and allocates((0,),3)
if __name__ == '__main__':
    main()
