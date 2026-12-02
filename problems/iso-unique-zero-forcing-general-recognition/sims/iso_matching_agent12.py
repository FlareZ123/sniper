#!/usr/bin/env python3
"""Exact small-matrix replay: compatibility and ordinary-matching saturation."""
from random import Random


def transpose(rows, n):
    return [sum(((r >> j) & 1) << i for i, r in enumerate(rows))
            for j in range(n)]


def peelable(mask, witnesses):
    while mask:
        x = next((mask & w for w in witnesses
                  if (mask & w).bit_count() == 1), 0)
        if not x:
            return False
        mask ^= x
    return True


def bases(witnesses, n):
    # DP is intentionally exhaustive and distinct from the greedy implementation.
    p = bytearray(1 << n)
    p[0] = 1
    best = [0]
    k = 0
    for w in range(1, 1 << n):
        if any((x := w & a).bit_count() == 1 and p[w ^ x]
               for a in witnesses):
            p[w] = 1
            z = w.bit_count()
            if z > k:
                k, best = z, [w]
            elif z == k:
                best.append(w)
    return k, best


def maxmatch(rows, n):
    # Ordinary augmenting-path maximum matching, independent of peeling.
    partner = [-1] * n
    def aug(i, seen):
        for j in range(n):
            if not ((rows[i] >> j) & 1) or j in seen:
                continue
            seen.add(j)
            if partner[j] == -1 or aug(partner[j], seen):
                partner[j] = i
                return True
        return False
    return sum(aug(i, set()) for i in range(len(rows)))


def connected(bases):
    left = set(bases)
    stack = [left.pop()]
    while stack:
        x = stack.pop()
        near = [y for y in left if (x ^ y).bit_count() == 2]
        left.difference_update(near)
        stack.extend(near)
    return not left


def allowed_components(rows, n, nu):
    m = len(rows)
    ar = [0] * m
    for i, r in enumerate(rows):
        for j in range(n):
            if r >> j & 1:
                if 1 + maxmatch([x & ~(1 << j) for k, x in enumerate(rows)
                                 if k != i], n) == nu:
                    ar[i] |= 1 << j
    ac = transpose(ar, n)
    left = set(range(m+n))
    result = []
    while left:
        q = [left.pop()]
        comp = set(q)
        while q:
            v = q.pop()
            nbrs = ([m+j for j in range(n) if ar[v] >> j & 1]
                    if v < m else
                    [i for i in range(m) if ac[v-m] >> i & 1])
            for w in nbrs:
                if w in left:
                    left.remove(w)
                    q.append(w)
                    comp.add(w)
        l = [i for i in comp if i < m]
        c = [j-m for j in comp if j >= m]
        lm = sum(1 << i for i in l)
        cm = sum(1 << j for j in c)
        result.append((l,c,lm,cm,ar,ac))
    return result


def saturation_test(rows, n, nu):
    comps = allowed_components(rows, n, nu)
    assert sum(min(len(l),len(c)) for l,c,*_ in comps) == nu
    return all(peelable(lm, [ac[j] for j in c]) if len(l) <= len(c)
               else peelable(cm, [ar[i] for i in l])
               for l,c,lm,cm,ar,ac in comps)


def check(rows, n):
    m = len(rows)
    cols = transpose(rows,n)
    u, lb = bases(cols,m)
    v, cb = bases(rows,n)
    assert u == v
    nu = maxmatch(rows,n)
    assert saturation_test(rows,n,nu) == (u == nu)
    bad = False
    for l in lb:
        for c in cb:
            if not peelable(l, [cols[j] for j in range(n) if c >> j & 1]):
                bad = True
                break
        if bad:
            break
    if u == nu:
        assert not bad
    if not bad:
        assert connected(lb) and connected(cb)
    return int(u == nu), int(not bad)


def selector_graph(p,q,edges):
    # A_i has five rows (a,b,c,d,e), four columns (0,1,2,3).
    # B_j is its transpose. Cross edges only join a,b to a,b.
    a = [0b0111, 0b1011, 0b1110, 0b0100, 0b1000]
    b = transpose(a,4)
    rows = [r << (4*i) for i in range(p) for r in a]
    rows.extend(r << (4*p+5*j) for j in range(q) for r in b)
    for i,j in edges:
        for k in (0,1):
            rows[5*i+k] |= 3 << (4*p+5*j)
    return rows,4*p+5*q


def check_selector(p,q,edges):
    rows,n = selector_graph(p,q,edges)
    m = len(rows)
    cols = transpose(rows,n)
    assert len(set(rows)) == m and len(set(cols)) == n
    u,lb = bases(cols,m)
    v,cb = bases(rows,n)
    assert u == v == 4*(p+q)
    h = [sum(1 << j for i0,j in edges if i0 == i) for i in range(p)]
    assert maxmatch(rows,n) == u+maxmatch(h,q)
    assert len(lb)==2**p and len(cb)==2**q
    all_l = (1<<m)-1
    all_c = (1<<n)-1
    for w in lb:
        omitted = all_l ^ w
        assert all((omitted >> (5*i) & 31) in (1,2) for i in range(p))
        assert omitted >> (5*p) == 0
    for w in cb:
        omitted = all_c ^ w
        assert omitted & ((1<<(4*p))-1) == 0
        assert all((omitted >> (4*p+5*j) & 31) in (1,2) for j in range(q))
    for l in lb:
        for c in cb:
            assert peelable(l,[cols[j] for j in range(n) if c >> j & 1])


def main():
    count=sat=compat=0
    # Include repeated and zero rows: theorem does not require connectedness.
    for m,n in ((1,4),(2,4),(3,4),(4,3),(4,4)):
        from itertools import combinations_with_replacement
        for rows in combinations_with_replacement(range(1<<n),m):
            a,b=check(rows,n); count+=1; sat+=a; compat+=b
    print('exhaustive matrices',count,'matching-saturated',sat,'compatible',compat,flush=True)
    rng=Random(20261202)
    for t in range(1500):
        m,n=rng.randint(3,8),rng.randint(3,8)
        rows=[rng.randrange(1<<n) for _ in range(m)]
        check(rows,n)
    print('seeded matrices 1500 PASS',flush=True)
    cases=[(1,1,[(0,0)]),(1,2,[(0,0),(0,1)]),
           (2,1,[(0,0),(1,0)]),(2,2,[(0,0),(0,1),(1,0),(1,1)])]
    for p,q,e in cases:
        check_selector(p,q,e)
        print('selector',p,q,'PASS',flush=True)
    print('ALL PASS',flush=True)


if __name__=='__main__':
    main()
