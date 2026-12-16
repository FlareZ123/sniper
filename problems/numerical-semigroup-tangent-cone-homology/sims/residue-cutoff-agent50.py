"""Independent exact regression of deficit-ray stabilization and Koszul support.
Run Python 3; no dependencies. The finite tests are diagnostics, not the proof.
"""
from heapq import heappop, heappush
from itertools import combinations
from math import gcd
from functools import reduce


def order_table(g, limit):
    a = [-1] * (limit + 1)
    a[0] = 0
    for n in range(1, limit + 1):
        a[n] = max((a[n-x]+1 for x in g if x <= n and a[n-x] >= 0), default=-1)
    return a


def minimal(g):
    return reduce(gcd, g) == 1 and all(order_table(g[:i], x)[x] < 0 for i, x in enumerate(g))


def rays(g):
    m = g[0]
    best = [None] * m
    best[0] = (0, 0)
    q = [(0, 0, 0)]
    while q:
        d, h, r = heappop(q)
        if best[r] != (d, h):
            continue
        for x in g[1:]:
            v = (r+x-m) % m
            cand = (d+x-m, h+1)
            if best[v] is None or cand < best[v]:
                best[v] = cand
                heappush(q, (*cand, v))
    assert all(t is not None for t in best)
    return best


def rank(mat, p):
    if not mat:
        return 0
    j = 0
    for c in range(len(mat[0])):
        k = next((k for k in range(j, len(mat)) if mat[k][c] % p), None)
        if k is None:
            continue
        mat[k], mat[j] = mat[j], mat[k]
        mat[j] = [(v * pow(mat[j][c] % p, -1, p)) % p for v in mat[j]]
        for k in range(j+1, len(mat)):
            a = mat[k][c] % p
            if a:
                mat[k] = [(v-a*w) % p for v, w in zip(mat[k], mat[j])]
        j += 1
    return j


def subsets(g):
    return [(f, f.bit_count(), sum(x for i, x in enumerate(g) if f >> i & 1))
            for f in range(1 << len(g))]


def koszul_support(g, a, end, p):
    e = len(g)
    ss = subsets(g)
    for s in range(end + 1):
        levels = {}
        for f, i, v in ss:
            if s >= v and a[s-v] >= 0:
                levels.setdefault(a[s-v]+i, [[] for _ in range(e+1)])[i].append(f)
        for j, b in levels.items():
            ranks = [0] * (e+2)
            for i in range(1, e+1):
                rows = {f:k for k,f in enumerate(b[i-1])}
                mat = [[0] * len(b[i]) for _ in rows]
                for c, f in enumerate(b[i]):
                    for k, v in enumerate(l for l in range(e) if f >> l & 1):
                        h = f ^ (1 << v)
                        if h in rows:
                            mat[rows[h]][c] = (-1) ** k
                ranks[i] = rank(mat, p)
            for i in range(e+1):
                dim = len(b[i])-ranks[i]-ranks[i+1]
                assert dim >= 0
                if dim:
                    yield i, j, s, dim


def check(g, homology):
    m, M = g[0], g[-1]
    best = rays(g)
    n = [d+m*h for d,h in best]
    old = (m-1)*M
    assert max(n) <= old and all(h < m for d,h in best)
    L = old + sum(g[1:])
    a = order_table(g, L+3*m)
    exc = [s for s in range(len(a)) if a[s]>=0 and (s<m or a[s-m]<0 or a[s]!=a[s-m]+1)]
    assert [max(s for s in exc if s%m==r) for r in range(m)] == n
    assert all(a[s] == best[s%m][1]+(s-n[s%m])//m for s in range(len(a)) if s>=n[s%m])
    R = max(h for d,h in best)
    assert max(a[s] for s in exc) == R and R < m
    assert all(a[s-m] <= R-2 for s in exc if s>=m and a[s-m]>=0)
    ss = subsets(g[1:])
    cutoff = [max(v+n[(r-v)%m] for _,_,v in ss) for r in range(m)]
    assert max(cutoff) == max(n)+sum(g[1:])
    support = {(i,a[s]+i,s+v) for s in exc for _,i,v in ss}
    support.update((i+1,a[s-m]+i+1,s+v) for s in exc if s>=m and a[s-m]>=0 for _,i,v in ss)
    num = 0
    if homology:
        for p in (2,3):
            top = {}
            for i,j,s,dim in koszul_support(g,a,L+m,p):
                assert (i,j,s) in support
                assert s <= cutoff[s%m] and j-i <= R
                if i == len(g)-1 and j-i == R:
                    top[s] = dim
                num += 1
            assert top == {n[r]+sum(g[1:]):1 for r in range(m) if best[r][1]==R}
    return int(max(n)<old), num


def main():
    checked = improved = nonzero = 0
    for size in range(1,6):
        for g in combinations(range(1,19),size):
            if not minimal(g):
                continue
            d, k = check(g, max(g)<=11 and size<=4)
            checked += 1
            improved += d
            nonzero += k
    for m in (4,5,10,20,50):
        g = (m,m+1,m*m-m-1)
        r = rays(g)
        assert [d+m*h for d,h in r] == [i*(m+1) for i in range(m)]
    print(f'{checked} semigroups; {improved} strict residue-cutoff improvements; {nonzero} nonzero Koszul strands checked in characteristics 2/3; five cubic-vs-quadratic examples.')

if __name__ == '__main__':
    main()
