#!/usr/bin/env python3
"""Exact all-power minimal-variable certificate for Q3.10.
Standard library only. No numerical hull, LP solver or sampled cutoffs.
Masks index old variables 0..n-1; the new variable is n.
"""
from collections import Counter, deque
from functools import lru_cache
from itertools import permutations, product
from math import gcd


def antichains(n):
    m = 1 << n
    comparable = [sum(1 << j for j in range(m) if (g & j) in (g, j))
                  for g in range(m)]
    def go(candidates, chosen):
        yield chosen
        while candidates:
            bit = candidates & -candidates
            candidates -= bit
            g = bit.bit_length() - 1
            yield from go(candidates & ~comparable[g], chosen + (g,))
    yield from go((1 << m) - 1, ())


def maskmaps(n, k):
    return [tuple(sum(1 << p[j] for j in range(n) if (g >> j) & 1)
                  for g in range(1 << n))
            for p in (a + b for a in permutations(range(k))
                      for b in permutations(range(k, n)))]


def minimal(gs):
    gs = sorted(set(gs))
    return tuple(g for g in gs if not any(h != g and h & g == h for h in gs))


def meetq(I, q):
    return minimal(g if g & q else g | (1 << j)
                   for g in I for j in range(q.bit_length()) if (q >> j) & 1)


def pairs(n):
    allI = list(antichains(n))
    assert len(allI) == (3, 6, 20, 168, 7581)[n-1]
    for k in range(2, n):
        q = (1 << k) - 1
        maps = maskmaps(n, k)
        for I in allI:
            # trivial ideals, redundant new prime, and transversal case
            if not I or I[0] == 0 or all(g & q for g in I):
                continue
            if not any((g & q).bit_count() >= 2 for g in I):
                continue
            if any(tuple(sorted(M[g] for g in I)) < I for M in maps):
                continue
            yield I, q, meetq(I, q)


def det(A):
    """Integer Bareiss determinant, with exact-division assertions."""
    n = len(A)
    if n == 0:
        return 1
    M = [list(r) for r in A]
    sign, prev = 1, 1
    for k in range(n-1):
        if not M[k][k]:
            j = next((i for i in range(k+1, n) if M[i][k]), None)
            if j is None:
                return 0
            M[k], M[j] = M[j], M[k]
            sign = -sign
        piv = M[k][k]
        for i in range(k+1, n):
            for j in range(k+1, n):
                z = piv*M[i][j] - M[i][k]*M[k][j]
                assert z % prev == 0
                M[i][j] = z // prev
        for i in range(k+1, n):
            M[i][k] = 0
        prev = piv
    return sign*M[-1][-1]


def dot(a, b):
    return sum(x*y for x,y in zip(a,b))


def normal(rows):
    d = len(rows)+1
    v = tuple((-1)**i * det([r[:i]+r[i+1:] for r in rows]) for i in range(d))
    g = gcd(*v)
    assert g
    v = tuple(x//g for x in v)
    assert all(dot(v, r) == 0 for r in rows)
    return v


def triangulate(rays, d):
    """Exact placing triangulation of the cone, and all boundary supports."""
    @lru_cache(None)
    def rawface(F):
        return normal(tuple(rays[i] for i in F))
    def orient(F, i):
        v = rawface(F)
        side = dot(v, rays[i])
        assert side != 0
        return v if side > 0 else tuple(-x for x in v)
    first = tuple(range(d))
    assert abs(det([rays[j] for j in first])) == 1
    cones = [first]
    faces = {tuple(j for j in first if j != i):
             orient(tuple(j for j in first if j != i), i) for i in first}
    for i in range(d, len(rays)):
        visible = [F for F, v in faces.items() if dot(v, rays[i]) < 0]
        for F in visible:
            C = F + (i,)
            cones.append(C)
            for j in C:
                G = tuple(k for k in C if k != j)
                if G in faces:
                    del faces[G]
                else:
                    faces[G] = orient(G, j)
        assert all(dot(v, r) >= 0 for v in faces.values() for r in rays[:i+1])
    return cones, sorted(set(faces.values()))


def cellpoints(rows):
    """All nonzero lattice points in the half-open fundamental cell."""
    d = len(rows)
    determinant = det(rows)
    assert determinant != 0
    D = abs(determinant)
    if D == 1:
        return [], D
    # Rows of D * inverse(rows), modulo D, generate coefficient residues.
    inv = [tuple(((-1)**(i+j) * det([r[:i]+r[i+1:] for k,r in enumerate(rows)
                                     if k != j]) * (1 if determinant > 0 else -1)) % D
                 for j in range(d)) for i in range(d)]
    for v in inv:
        assert all(sum(v[i]*rows[i][j] for i in range(d)) % D == 0 for j in range(d))
    zero = (0,)*d
    seen, queue = {zero}, deque([zero])
    while queue:
        a = queue.popleft()
        for b in inv:
            c = tuple((x+y)%D for x,y in zip(a,b))
            if c not in seen:
                seen.add(c)
                queue.append(c)
    assert len(seen) == D
    ans = []
    for a in seen:
        if a == zero:
            continue
        p = tuple(sum(a[i]*rows[i][j] for i in range(d)) for j in range(d))
        assert all(x % D == 0 for x in p)
        ans.append(tuple(x//D for x in p))
    assert len(set(ans)) == D-1
    return ans, D


@lru_cache(None)
def mem(G, a, s):
    if s == 0:
        return True
    if sum(a) < s * min(g.bit_count() for g in G):
        return False
    mask = sum(1 << j for j,x in enumerate(a) if x > 0)
    return any(g & mask == g and
               mem(G, tuple(x-((g>>j)&1) for j,x in enumerate(a)), s-1)
               for g in G)


@lru_cache(None)
def analyze(n, G):
    d = n+1
    rays = [tuple(int(i==j) for j in range(d)) for i in range(n)]
    rays.extend(tuple((g>>i)&1 for i in range(n))+(1,) for g in G)
    cones, facets = triangulate(rays, d)
    cells = [cellpoints([rays[j] for j in C]) for C in cones]
    points = set(p for ps,D in cells for p in ps)
    for p in points:
        assert mem(G,p[:-1],p[-1]), ('hole', n, G, p)
    compact = tuple(v for v in facets if all(x>0 for x in v[:-1]) and v[-1]<0)
    return compact, len(cones), sum(len(ps) for ps,D in cells), max(D for ps,D in cells), len(points)


@lru_cache(None)
def firstsocle(n, G):
    if not analyze(n,G)[0]:
        return None
    for s in range(1,5):
        for a in product(range(s), repeat=n):
            if not mem(G,a,s) and all(mem(G, tuple(x+int(i==j) for i,x in enumerate(a)),s)
                                     for j in range(n)):
                return s,a
    raise AssertionError(('positive facet but no witness through four', n, G))


def check(n):
    stat, types = Counter(), Counter()
    count, conecount, cellcount, maxdet = 0,0,0,0
    unique = set()
    for I,q,B in pairs(n):
        count += 1
        L = tuple(sorted(set(B)|{g|(1<<n) for g in I if not g&q}))
        ci,cb,cl = (analyze(n,I), analyze(n,B), analyze(n+1,L))
        for N,G,C in ((n,I,ci),(n,B,cb),(n+1,L,cl)):
            unique.add((N,G))
            conecount += C[1]
            cellcount += C[2]
            maxdet = max(maxdet,C[3])
        types[(bool(ci[0]),bool(cb[0]),bool(cl[0]))] += 1
        if not ci[0] and not cb[0]:
            assert not cl[0]
            stat[0] += 1
            continue
        si,sb = firstsocle(n,I),firstsocle(n,B)
        s = min(x[0] for x in (si,sb) if x is not None)
        stat[s] += 1
        if s == 4:
            # The sole exceptional endpoint threshold. At s=3 every generator
            # uses >=3 of old variables indexed 1,2,3,4, but their socle
            # capacities are <=2 each. Even increasing the NEW variable
            # cannot achieve the necessary total 9.
            assert n == 5 and (I,q,B,L) == ((15,23,27,28),3,(15,23,27,29,30),(15,23,27,29,30,60))
            assert min((g&30).bit_count() for g in L) >= 3
    expected = {1:(0,{}),2:(0,{}),3:(1,{2:1}),4:(21,{0:7,2:13,3:1}),5:(785,{0:299,2:345,3:140,4:1})}
    assert (count,dict(stat)) == expected[n]
    print('n',n,'orbits',count,'thresholds',sorted(stat.items()),'facet types',sorted(types.items()),
          'distinct ideals',len(unique),'cones including repetitions',conecount,
          'nonzero cell residues including repetitions',cellcount,'max determinant',maxdet,flush=True)


if __name__ == '__main__':
    for n in range(1,6):
        check(n)
    print('PASS: all-power seven-total-variable minimality certificate')
