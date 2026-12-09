"""Independent exact finite-quotient and compression regression for WNT 024:15."""
from collections import deque
from math import gcd


def stable_part(x, m):
    while (g := gcd(x, m)) > 1:
        x //= g
    return x


def orbit(b, m, d):
    out = []
    while d not in out:
        out.append(d)
        d = m * d % b
    assert d == out[0]
    return out


def power_states(b, d, first):
    r, cap = pow(b, first, d), min(d, b ** first)
    seen = set()
    while (r, cap) not in seen:
        seen.add((r, cap))
        yield r, cap
        r, cap = r * b % d, min(d, cap * b)


def multiplication_graph(b, m, d, domain_mod, h):
    vertices = {r for r in range(d) if r % domain_mod in h}
    edges = {r: set() for r in vertices}
    for u, tcap in power_states(b, d, 0):
        for v, lcap in power_states(b, d, 1):
            g = gcd(u*v, d)
            for c in range(tcap):
                for x in range(lcap):
                    for p in range(0, d, g):
                        r = (p + x*u + c) % d
                        if r in vertices:
                            s = (r + (m-1)*x*u) % d
                            assert s in vertices
                            edges[r].add(s)
    return edges


def reach(g, start):
    seen = {start}; q = deque([start])
    while q:
        for v in g[q.popleft()] - seen:
            seen.add(v); q.append(v)
    return seen


def quotient(b, m):
    b0 = stable_part(b, m)
    if b0 == 1:
        return None
    bs = b // b0
    h = orbit(b0, m, 1)
    o = [x for x in range(b) if x % bs == 0 and x % b0 in h]
    d = (m-1)*sum(o)
    assert d % b == 0
    d0 = stable_part(d, m)
    assert d0 % b0 == 0
    return d, d0, multiplication_graph(b, m, d0, b0, h)


def compression(n, b, m):
    # Under the explicitly checked threshold hypothesis, return path endpoint.
    p = b
    while p % m:
        p *= b
    k = p // m
    a = 1
    while a < k:
        a *= m
    assert k <= a < p and a % k == 0
    assert n % (m-1) == 1 % (m-1)
    n *= a
    while n >= p:
        q, x = divmod(n, p)
        n = q*k + x
    assert n == a
    return n // a


def decimal_classes():
    classes = [
        {1, 3, 9, 27}, {2, 6, 14, 18, 22, 26, 34, 38},
        {4, 8, 12, 16, 24, 28, 32, 36}, {5, 15, 25, 35},
        {7, 21, 23, 29}, {11, 13, 17, 19, 31, 33, 37, 39},
    ]
    for o in ({1,3,7,9}, {2,4,6,8}, {5}):
        d = 2*sum(o)
        g = multiplication_graph(10, 3, d, 10, o)
        for r in g:
            want = next(c for c in classes if r in c)
            assert reach(g, r) == {s % d for s in want}
    # Direct actual-integer check, including overflow and internal zero blocks.
    classid = {r: i for i,c in enumerate(classes) for r in c}
    def sig(n):
        z = 0
        while n % 10 == 0:
            n //= 10; z += 1
        return z, classid[n % 40]
    checks = 0
    for n in range(1,10001):
        p = 1
        while p <= n:
            q = 10
            while p*q//10 <= n:
                x = n//p % q
                assert sig(n+2*x*p) == sig(n)
                checks += 1
                if x % 3 == 0:
                    assert sig(n-2*(x//3)*p) == sig(n)
                    checks += 1
                q *= 10
            p *= 10
    return checks


if __name__ == '__main__':
    print('decimal actual move checks:', decimal_classes())
    pairs = vertices = edges = shrink = 0
    for b in range(2,13):
        for m in range(2,13):
            b0 = stable_part(b,m)
            if b0 == 1: continue
            bs=b//b0; h=orbit(b0,m,1)
            o=[x for x in range(b) if x%bs==0 and x%b0 in h]
            d=(m-1)*sum(o); d0=stable_part(d,m)
            if d0>70: continue
            g=multiplication_graph(b,m,d0,b0,h)
            reachable = {r:reach(g,r) for r in g}
            assert all(r in reachable[s] for r in g for s in g[r])
            pairs += 1; vertices += len(g); edges += sum(map(len,g.values()))
            shrink += (d0 < d)
    print('stable quotient:',pairs,'pairs,',vertices,'vertices,',edges,'edges,',shrink,'strict modulus shrinkages')
    checks = pairs = 0
    for c in range(2,5):
        for a in range(1,6):
            for b in range(1,6):
                B, M = c**b, c**a
                for i in range(1,201):
                    assert compression(1+i*(M-1),B,M) == 1
                    checks += 1
                pairs += 1
    print('common-power compression:', pairs, 'pairs,', checks, 'inputs PASS')
