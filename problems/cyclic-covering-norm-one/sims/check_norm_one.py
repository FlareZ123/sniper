"""Exact exceptional cases for the norm-one half-length theorem."""
from math import isqrt

CASES = (
    (3, (2,2,1,2,0,2), (0,1,1,1,1,0), (16,40,48), 727),
    (7, (5,1,2,6,4,6), (6,1,0,6,6,3), (), 32900),
    (11, (7,5,9,3,5,8), (6,3,10,6,0,9), (), 208264),
)

def prime_factors(n):
    ans = []
    d = 2
    while d*d <= n:
        if n % d == 0:
            ans.append(d)
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        ans.append(n)
    return ans

def check(q,c,expected_trace,expected_missing,expected_last):
    M = q**6-1
    one = (1,0,0,0,0,0)
    g = (0,1,0,0,0,0)
    def mul(a,b):
        z = [0]*11
        for i,v in enumerate(a):
            for j,w in enumerate(b):
                z[i+j] += v*w
        for i in range(10,5,-1):
            v = z[i] % q
            for j,w in enumerate(c):
                z[i-6+j] -= v*w
        return tuple(v % q for v in z[:6])
    def power(e):
        a,z = g,one
        while e:
            if e & 1:
                z = mul(z,a)
            a = mul(a,a)
            e >>= 1
        return z
    assert power(M) == one
    assert all(power(M//p) != one for p in prime_factors(M))
    traces = []
    for i in range(6):
        tr = tuple(sum(v) % q for v in zip(*(power(i*q**j) for j in range(6))))
        assert tr[1:] == (0,)*5
        traces.append(tr[0])
    assert tuple(traces) == expected_trace
    D = 2*(q**3-1)
    hits = set()
    a = one
    for j in range(M):
        if sum(v*w for v,w in zip(a,traces)) % q == 0:
            hits.add(j % D)
        if len(hits) == D:
            break
        a = tuple(((a[i-1] if i else 0)-a[5]*c[i]) % q for i in range(6))
    missing = tuple(sorted(set(range(D))-hits))
    assert missing == expected_missing and j == expected_last
    print(q, 'covered', len(hits), '/', D, 'last', j, 'missing', missing)

if __name__ == '__main__':
    for case in CASES:
        check(*case)
