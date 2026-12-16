"""Independent exact finite checks for the two planar double-cover families."""
from collections import Counter


def flow(n, edges):
    m = len(edges)
    f = [0] * (m-n+2)
    for mask in range(1 << m):
        p = list(range(n)); c = n; k = mask.bit_count()
        def root(v):
            while p[v] != v:
                v = p[v]
            return v
        for i, (u, v) in enumerate(edges):
            if mask >> i & 1:
                u, v = root(u), root(v)
                if u != v:
                    p[u] = v; c -= 1
        f[k-n+c] += (-1)**(m-k)
    return f


def check_cover(n, edges, h):
    norm = lambda u, v: tuple(sorted((u, v)))
    assert all(h[h[v]] == v and h[v] != v for v in range(n))
    assert all(norm(u,v) != norm(h[u],h[v]) for u,v in edges)
    assert Counter(norm(u,v) for u,v in edges) == Counter(norm(h[u],h[v]) for u,v in edges)
    reps = sorted({min(v,h[v]) for v in range(n)})
    q = {v: reps.index(min(v,h[v])) for v in range(n)}
    counts = Counter(norm(q[u],q[v]) for u,v in edges)
    assert all(c % 2 == 0 for c in counts.values())
    return [e for e,c in counts.items() for _ in range(c//2)]


def val(f, x):
    return sum(c*x**i for i,c in enumerate(f))


# Two-copy cross-switch of a theta along one selected edge.
E = [(0,1)]*2+[(2,3)]*2+[(0,3),(1,2)]
Q = check_cover(4,E,[2,3,0,1])
assert Q == [(0,1)]*3
fx,fq = flow(4,E),flow(2,Q)
assert fx == [-4,8,-5,1] and fq == [2,-3,1]
# Prism of length six with reflection and rail swap, quotient ladder.
n = 6
E = [(2*i+r,2*((i+1)%n)+r) for i in range(n) for r in (0,1)] + [(2*i,2*i+1) for i in range(n)]
h = [2*((-1-v//2)%n)+(1-v%2) for v in range(2*n)]
Q = check_cover(2*n,E,h)
fx, fq = flow(2*n,E), flow(n,Q)
# More distinct evaluation points than the degree; exact polynomial identity.
for x in range(-2,9):
    assert val(fx,x)==(x-2)**6+(x-1)*(x-3)**6+x*x-3*x+1
    assert val(fq,x)==(x-1)*(x-2)**3
print('PASS: cross-switched theta and quotient',[-4,8,-5,1],[2,-3,1])
print('PASS: six-prism and quotient',fx,fq)
