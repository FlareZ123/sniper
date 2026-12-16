#!/usr/bin/env python3
"""Exact scalar obstructions for F17 mass 221, direction excess 13--15.
No external packages, numerical arithmetic, random sampling, or search cutoff.
"""
from itertools import combinations, product
from functools import lru_cache

Q = 17


def canonical(S):
    return min(tuple(sorted((x-a)*pow((b-a) % Q, -1, Q) % Q for x in S))
               for a in S for b in S if a != b)


def orbits(n):
    return sorted({canonical((0, 1)+s)
                   for s in combinations(range(2, Q), n-2)})


def cover(A, B, k):
    """Can <= k nonvertical, nonhorizontal affine graphs cover A x B?"""
    r, s = len(A), len(B)
    pos = {v: i for i, v in enumerate(B)}
    masks = set()
    for a in range(1, Q):
        for b in range(Q):
            v = [(a*x+b) % Q for x in A]
            mask = sum(1 << (i*s+pos[y]) for i, y in enumerate(v) if y in pos)
            if mask and mask.bit_count() >= r*s-(k-1)*min(r,s):
                masks.add(mask)
    rows = sorted(masks)
    inc = [[m for m in rows if (m >> i) & 1] for i in range(r*s)]

    @lru_cache(None)
    def dfs(rem, kleft):
        if rem == 0:
            return True
        if kleft == 0 or rem.bit_count() > kleft*min(r,s):
            return False
        mx = max(((m & rem).bit_count() for m in rows), default=0)
        if rem.bit_count() > kleft*mx:
            return False
        best = None
        todo = rem
        while todo:
            lsb = todo & -todo
            todo ^= lsb
            c = [m for m in inc[lsb.bit_length()-1]
                 if (rem & ~m).bit_count() <= (kleft-1)*mx]
            if not c:
                return False
            if best is None or len(c) < len(best):
                best = c
        return any(dfs(rem & ~m, kleft-1) for m in best)

    return dfs((1 << (r*s))-1, k)


def heavy(degree, neg_budget):
    # Any c(s) is in [-neg_budget,16]. Each residue r has only the
    # possible lifts r or r-17. For a fixed number of negative lifts,
    # the least negative mass is obtained from the largest residues.
    powers = [[pow(t,j,Q) for j in range(degree+1)] for t in range(Q)]
    hits = []
    for a in product(range(Q), repeat=degree+1):
        v = [sum(x*y for x,y in zip(a,p)) % Q for p in powers]
        excess = sum(v)-34
        if excess < 0 or excess % Q:
            continue
        j = excess // Q
        neg = sorted(Q-r for r in v if r >= Q-neg_budget)
        if len(neg) >= j and sum(neg[:j]) <= neg_budget:
            hits.append(a)
    return hits


if __name__ == '__main__':
    O = {n: orbits(n) for n in range(4,8)}
    print('AFFINE ORBITS', {n:len(v) for n,v in O.items()})
    assert [len(O[n]) for n in range(4,8)] == [11,25,49,75]
    for s, expected in [(4,1),(5,0),(6,1),(7,0)]:
        hits = [(A,B) for A in O[4] for B in O[s] if cover(A,B,s)]
        print('GRID',4,s,'graphs',s,'pairs',len(O[4])*len(O[s]),'hits',hits)
        assert len(hits) == expected
        if s == 4:
            assert hits == [((0,1,4,5),(0,1,4,5))]
        if s == 6:
            assert hits == [((0,1,3,15),(0,1,2,3,5,15))]
    # With six graphs, any cover of a 5x5 grid has a graph with five
    # cells; otherwise six graphs cover at most 24. Hence A and B
    # are affine equivalent and only the diagonal orbit pairs matter.
    hits = [S for S in O[5] if cover(S,S,6)]
    print('GRID 5 5 graphs 6 diagonal orbit pairs',len(O[5]),'hits',hits)
    assert not hits
    for d,b in [(3,5),(2,7)]:
        hits = heavy(d,b)
        print('HEAVY',d,b,'polynomials',Q**(d+1),'hits',hits)
        assert hits == [(2,)+(0,)*d]
    print('PASS')
