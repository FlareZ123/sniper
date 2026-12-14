#!/usr/bin/env python3
"""Exact certificates for delta_m/(1), at the original (N-1)! normalization."""
from collections import Counter, defaultdict
from fractions import Fraction
from math import comb, factorial, prod


def mul(p, q):
    r = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            r[i+j] += x*y
    return r


def word(shifts, slope=1):
    p = [1]
    for a in shifts:
        p = mul(p, [a, slope])
    return p


def data(m):
    N, K = m*(m-1)//2, m-3
    c = Counter(i+j-3 for i in range(1, m+1) for j in range(i+1, m+1))
    C = [j for j in range(2*K+1) for _ in range(min(c[j], c[j+2]))]
    assert c == Counter(C + list(range(m-2, 2*m-3)))
    assert Counter({j-2: z for j, z in c.items()}) == Counter(C + list(range(-2, m-3)))
    a = [j//2 for j in C if j%2 == 0]
    b = [j for j in C if j%2 == 1]
    d = len(b)+m-2
    assert d == m*m//4-1
    den = prod(i+j-1 for i in range(1, m+1) for j in range(i+1, m+1))
    e, rem = divmod(factorial(N)*2**N, den)
    assert rem == 0
    return N, K, a, b, d, e


def residual(m):
    N, K, a, b, d, e = data(m)
    U, V = word(range(m-2, 2*m-3), 2), word(range(-2, m-3), 2)
    B = [u-v for u, v in zip(U, V)]
    assert B[-1] == 0
    B = mul(word(b, 2), B[:-1])
    assert len(B) == d+1
    f = []
    for z in B:
        x, rem = divmod(e*z, N*2**(d+1))
        assert rem == 0
        f.append(x)
    return K, a, f


def endpoints(f, K):
    d = len(f)-1
    return [sum(Fraction((-1)**(j-i)*comb(d-i,j-i)*f[i], K**(d-i))
                for i in range(j+1)) for j in range(d+1)]


def carry(f, K):
    d = len(f)-1
    g = {(u,v): word([0]*u+[1]*v+[K]*(d-u-v))
         for u in range(d+1) for v in range(d-u+1)}
    q = defaultdict(int)
    cur = f[:]
    for u in range(d+1):
        v = d-u
        q[u,v] = cur[u]
        cur = [a-q[u,v]*b for a,b in zip(cur,g[u,v])]
    assert not any(cur)
    for v in range(d,0,-1):
        for u in range(d-v+1):
            a,r = divmod(q[u,v],K)
            q[u,v] = r
            q[u+1,v-1] += (K-1)*a
            q[u,v-1] += a
    assert all(x >= 0 for x in q.values())
    reconstruction = [sum(x*g[u,v][i] for (u,v),x in q.items()) for i in range(d+1)]
    assert reconstruction == f
    return q


def independent_count(m,t):
    """Literal weak order-preserving fillings, separate from the product formula."""
    cells = [(i,j) for i in range(m-1) for j in range(m-1-i) if (i,j)!=(0,0)]
    val = {}
    def go(k):
        if k == len(cells):
            return 1
        i,j = cells[k]
        lo = max(val.get((i-1,j),1),val.get((i,j-1),1))
        n = 0
        for x in range(lo,t+1):
            val[i,j] = x
            n += go(k+1)
        del val[i,j]
        return n
    return go(0)


def main():
    assert residual(3) == (0, [0], [0,2])
    for m in range(4,15):
        K,a,f = residual(m)
        d = len(f)-1
        assert min(endpoints(f,K)) >= d*(K-1)
        carry(f,K)
    for m in range(15,37):
        N,K,a,b,d,e = data(m)
        assert e >= (m-1)*(K-1)*d*(2*K)**d
    for m in range(3,7):
        K,a,f = residual(m)
        F = mul(word(a),f)
        for t in range(1,5):
            assert sum(x*t**i for i,x in enumerate(F)) == factorial(m*(m-1)//2-1)*independent_count(m,t)
    print('PASS: 11 explicit integer carries, 22 exact threshold checks, 16 literal filling counts.')


if __name__ == '__main__':
    main()
