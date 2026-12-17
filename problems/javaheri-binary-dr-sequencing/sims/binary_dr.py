"""Verify the binary semidirect sequencing and its explicit doubling."""
from collections import Counter

def construct(n, h, inv_h):
    m = len(h)
    w = [(r + 1) // 2 if r % 2 else -r // 2 for r in range(n)]
    w = [t % n for t in w]
    g = []
    for p in range(m):
        for r in range(n):
            t = h[(p + (r >= n // 2)) % m]
            beta = inv_h(t) if r % 2 else t
            g.append((beta, w[n - 1 - r if p % 2 else r]))
    return g

def test(n, h, op_h, inv_h, automorphism, one=0):
    m = len(h)
    assert h[0] == one and len(set(h)) == m
    assert all(inv_h(h[p]) == h[-p % m] for p in range(m))
    assert len({op_h(h[p], h[(p + 1) % m]) for p in range(m)}) == m
    assert all(automorphism(n // 2, t) == t for t in h)
    def mul(g, k):
        a, j = g
        b, l = k
        return op_h(a, automorphism(j, b)), (j + l) % n
    def inv(g):
        a, j = g
        return automorphism(-j % n, inv_h(a)), -j % n
    vertices = {(t, j) for t in h for j in range(n)}
    g = construct(n, h, inv_h)
    assert len(g) == n * m and set(g) == vertices
    assert g[:2] == [(one, 0), (one, 1)] and g[-1] == (one, n // 2)
    q = [g[0]] + [mul(inv(g[i - 1]), g[i]) for i in range(1, len(g))]
    assert len(q) == n * m and set(q) == vertices
    def phi(g):
        a, j = g
        return a, (j + (j % 2) * (n // 2)) % n
    double = g[1:] + [phi(t) for t in g[1:]]
    target = Counter({t: 2 for t in vertices if t != (one, 0)})
    assert Counter(double) == target
    assert Counter(mul(inv(double[i - 1]), t) for i, t in enumerate(double)) == target

def cyclic(n, m, a):
    powers = [pow(a, j, m) for j in range(n)]
    assert powers[n // 2] == 1 % m
    test(n, list(range(m)), lambda x, y: (x + y) % m,
         lambda x: -x % m, lambda j, x: powers[j] * x % m)

def h21_mul(x, y):
    return (x % 7 + (1, 2, 4)[x // 7] * (y % 7)) % 7 + 7 * ((x // 7 + y // 7) % 3)

def h27_mul(x, y):
    a, b, c = x % 3, x // 3 % 3, x // 9
    d, e, f = y % 3, y // 3 % 3, y // 9
    return (a + d) % 3 + 3 * ((b + e) % 3) + 9 * ((c + f + a * e) % 3)

def nonabelian():
    h21 = [0,1,2,3,7,10,8,12,13,11,9,20,19,18,15,17,16,14,4,5,6]
    h27 = [0,1,3,4,5,7,9,8,19,16,20,21,26,12,24,22,15,10,14,11,13,18,23,25,17,6,2]
    inv21 = [next(y for y in range(21) if h21_mul(x,y) == 0) for x in range(21)]
    inv27 = [next(y for y in range(27) if h27_mul(x,y) == 0) for x in range(27)]
    for n in (4, 8, 16, 32):
        test(n, h21, h21_mul, inv21.__getitem__,
             lambda j,x: ((-1 if j % 2 else 1) * (x % 7)) % 7 + 7 * (x // 7))
        test(n, h27, h27_mul, inv27.__getitem__,
             lambda j,x: (-(x % 3)) % 3 + 3 * (x // 3 % 3) + 9 * (-(x // 9) % 3) if j % 2 else x)
    return 8

if __name__ == "__main__":
    count = 0
    for m in range(1,202,2):
        for n in (4,8,16,32,64):
            for a in (1, m - 1):
                cyclic(n,m,a)
                count += 1
    for n,m,a in ((8,5,2),(16,17,2),(32,17,3),(8,13,5),(16,41,3)):
        if pow(a,n//2,m) == 1:
            cyclic(n,m,a)
            count += 1
    count += nonabelian()
    print(f"PASS: {count} semidirect sequencing, endpoint and DR checks")
