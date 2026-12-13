#!/usr/bin/env python3
"""Independent exact regression for augmented-tree and signed-basis formulas."""
from itertools import combinations, product
from collections import Counter, defaultdict
from math import comb


def det(a):
    """Integer Bareiss determinant, no floating point."""
    a = [list(r) for r in a]
    n = len(a)
    if n == 0:
        return 1
    sign = d = 1
    for k in range(n - 1):
        i = next((i for i in range(k, n) if a[i][k]), None)
        if i is None:
            return 0
        if i != k:
            a[i], a[k] = a[k], a[i]
            sign = -sign
        p = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                z = p * a[i][j] - a[i][k] * a[k][j]
                assert z % d == 0
                a[i][j] = z // d
            a[i][k] = 0
        d = p
    return sign * a[-1][-1]


def signed_type(n, es):
    """Return number of odd unicyclic components, or None for singular."""
    adj = [set() for _ in range(n + 1)]
    for i, j in es:
        adj[i].add(j)
        adj[j].add(i)
    seen = set()
    odd = 0
    for v in range(n + 1):
        if v in seen:
            continue
        todo = [v]
        color = {v: 0}
        bip = True
        for i in todo:
            for j in adj[i]:
                if j not in color:
                    color[j] = 1 - color[i]
                    todo.append(j)
                elif color[j] == color[i]:
                    bip = False
        seen.update(todo)
        m = sum(len(adj[i]) for i in todo) // 2
        if n in color:
            if m != len(todo) - 1:
                return None
        elif m != len(todo) or bip:
            return None
        else:
            odd += 1
    return odd


def basis_regression():
    checks = 0
    for n in range(1, 7):
        for es in combinations(combinations(range(n + 1), 2), n):
            typ = signed_type(n, es)
            for sign in (-1, 1):
                a = [[(1 if i == u else sign if i == v else 0)
                      for u, v in es] for i in range(n)]
                want = (0 if typ is None else 2**typ) if sign == 1 else int(typ == 0)
                assert abs(det(a)) == want, (n, es, sign, typ)
                checks += 1
    print('signed maximal minors:', checks)


def tree_deficits(n, es):
    all_edges = list(es) + [(i, n) for i in range(n)]
    ans = set()
    for t in combinations(all_edges, n):
        if signed_type(n, t) == 0:
            deg = Counter(i for e in t for i in e)
            ans.add(tuple(2 - deg[i] for i in range(n)))
    return sorted(ans)


def vp(a, p, k):
    if not a:
        return k
    v = 0
    while a % p == 0:
        v += 1
        a //= p
    return v


def direct_images():
    checks = 0
    for n, p, k in [(3, 2, 2), (3, 3, 1), (3, 3, 2), (4, 2, 1)]:
        q = p**k
        vs = list(product(range(q), repeat=n))
        pairs = list(combinations(range(n), 2))
        for bits in product([0, 1], repeat=len(pairs)):
            es = [e for e, v in zip(pairs, bits) if v]
            ds = tree_deficits(n, es)
            for x in vs:
                b = tuple(k - vp(a, p, k) for a in x)
                r = sum(b) - min(sum(c*d for c, d in zip(row, b)) for row in ds)
                # Actual commutator images in the central coordinate module.
                im = {tuple((x[i]*y[j]-x[j]*y[i]) % q for i, j in es) for y in vs}
                assert len(im) == p**r, (n, p, k, es, x, r, len(im))
                checks += 1
    print('literal alternating image sizes:', checks)


def net_and_source():
    es = [(0,1),(0,2),(1,2),(0,3),(1,4),(2,5)]
    ds = tree_deficits(6, es)
    # Ex. 7.5 numerator, (T degree, X degree, coefficient).
    num = [(4,3,-1),(4,2,5),(3,2,-6),(2,2,4),(4,1,-6),(3,1,14),
           (2,1,-15),(1,1,4),(5,0,1),(4,0,-5),(3,0,5),(2,0,5),
           (1,0,-5),(0,0,1),(4,-1,4),(3,-1,-15),(2,-1,14),(1,-1,-6),
           (3,-2,4),(2,-2,-6),(1,-2,5),(1,-3,-1)]
    assert all(2*a <= 3*j for j,a,c in num)
    checked = 0
    for k in range(5):
        poly = defaultdict(int)
        mx = -10**9
        for b in product(range(k+1), repeat=6):
            l = min(sum(c*d for c,d in zip(row,b)) for row in ds)
            s = sum(x>0 for x in b)
            mx = max(mx,l)
            for j in range(s+1):
                poly[l-s+j] += (-1)**(s-j)*comb(s,j)
            checked += 1
        assert mx == 3*k//2
        # Expand the previously published denominator directly.
        old = defaultdict(int)
        for j,a,c in num:
            if j <= k:
                for h in range((k-j)//2+1):
                    for i in range(k-j-2*h+1):
                        old[a+3*h+i] += c*comb(i+2,2)
        assert max(a for a,c in old.items() if c) == 3*k//2
        assert {a:c for a,c in old.items() if c} == {a:c for a,c in poly.items() if c}, k
    print('net valuation profiles:', checked, '; Ex. 7.5 Laurent coefficients agree through k=4')


if __name__ == '__main__':
    basis_regression()
    direct_images()
    net_and_source()
