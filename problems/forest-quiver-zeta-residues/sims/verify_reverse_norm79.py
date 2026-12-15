from math import gcd

M = 1089

def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]

def phi(n):
    r, x, p = n, n, 2
    while p * p <= x:
        if x % p == 0:
            r -= r // p
            while x % p == 0:
                x //= p
        p += 1
    if x > 1:
        r -= r // x
    return r

def poly_div_exact(a, b):
    a = a[:]
    q = [0] * max(1, len(a) - len(b) + 1)
    while len(a) >= len(b):
        c = a[-1] // b[-1]
        k = len(a) - len(b)
        q[k] = c
        for j, x in enumerate(b):
            a[k + j] -= c * x
        while a and a[-1] == 0:
            a.pop()
    assert not a
    while len(q) > 1 and q[-1] == 0:
        q.pop()
    return q

_CYCLO = {}
def cyclo(n):
    if n in _CYCLO:
        return _CYCLO[n]
    p = [-1] + [0] * (n - 1) + [1]
    for d in divisors(n):
        if d < n:
            p = poly_div_exact(p, cyclo(d))
    _CYCLO[n] = p
    return p

def isprime(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, r = n - 1, 0
    while d % 2 == 0:
        d //= 2
        r += 1
    for a in (2, 325, 9375, 28178, 450775, 9780504, 1795265022):
        if a % n == 0:
            continue
        x = pow(a, d, n)
        if x in (1, n - 1):
            continue
        for _ in range(r - 1):
            x = x * x % n
            if x == n - 1:
                break
        else:
            return False
    return True

def prime_factors(n):
    out, p = [], 2
    while p * p <= n:
        if n % p == 0:
            out.append(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        out.append(n)
    return out

def primitive_prime(t, K):
    for k in range(1, 10_000_000):
        ell = k * t + 1
        if K % ell == 0 or not isprime(ell):
            continue
        if pow(2, t, ell) == 1 and all(pow(2, t // p, ell) != 1 for p in prime_factors(t)):
            return ell
    raise AssertionError(("primitive prime search exhausted", t, K))

def mulmod(a, b, modpoly, p):
    d = len(modpoly) - 1
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i + j] = (c[i + j] + x * y) % p
    for k in range(len(c) - 1, d - 1, -1):
        x = c[k] % p
        if x:
            for j in range(d):
                c[k - d + j] = (c[k - d + j] - x * modpoly[j]) % p
    return (c[:d] + [0] * max(0, d - len(c)))[:d]

def powx(e, modpoly, p):
    d = len(modpoly) - 1
    x = [0] * d
    if d == 1:
        x[0] = -modpoly[0] % p
    else:
        x[1] = 1
    r = [1] + [0] * (d - 1)
    while e:
        if e & 1:
            r = mulmod(r, x, modpoly, p)
        x = mulmod(x, x, modpoly, p)
        e //= 2
    return r

def det_mod(A, p):
    A = [row[:] for row in A]
    n, det = len(A), 1
    for col in range(n):
        piv = next((r for r in range(col, n) if A[r][col] % p), None)
        if piv is None:
            return 0
        if piv != col:
            A[piv], A[col] = A[col], A[piv]
            det = -det
        q = A[col][col] % p
        det = det * q % p
        qi = pow(q, -1, p)
        for r in range(col + 1, n):
            f = A[r][col] * qi % p
            if f:
                for j in range(col, n):
                    A[r][j] = (A[r][j] - f * A[col][j]) % p
    return det % p

def direct_norm(e, K, modpoly, p):
    xe = powx(e % K, modpoly, p)
    d = len(modpoly) - 1
    f = [(-x) % p for x in xe]
    f[0] = (f[0] + 1) % p
    mat = [[0] * d for _ in range(d)]
    for j in range(d):
        basis = [0] * d
        basis[j] = 1
        col = mulmod(f, basis, modpoly, p)
        for i in range(d):
            mat[i][j] = col[i]
    return det_mod(mat, p)

def formula_norm(e, hs, hc, c, p):
    g = gcd(hs, e)
    d = hc // gcd(hc, e)
    z = pow(c, e // g, p)
    F = (1 - z) % p if d == 1 else sum(a * pow(z, j, p) for j, a in enumerate(cyclo(d))) % p
    return pow(F, g * phi(hc) // phi(d), p)

def check_one(A):
    K = 3630 + A
    h = gcd(M, K)
    t, v = K // h, M // h
    hs = 1
    for pr in prime_factors(h):
        if t % pr == 0:
            while h % (hs * pr) == 0:
                hs *= pr
    hc = h // hs
    ell = primitive_prime(t, K)
    a = pow(2, pow(v, -1, t), ell)
    c = pow(a, pow(hc, -1, t), ell)
    ph, degree = cyclo(hc), phi(hc)
    psi = [0] * (hs * (len(ph) - 1) + 1)
    for j, coef in enumerate(ph):
        psi[j * hs] = (psi[j * hs] + coef * pow(c, degree - j, ell)) % ell
    assert psi[-1] == 1
    dim = len(psi) - 1
    def const(x):
        return [x % ell] + [0] * (dim - 1)
    assert powx(h, psi, ell) == const(a)
    assert powx(M, psi, ell) == const(2)
    assert powx(K, psi, ell) == const(1)
    exponents = [-1089, -363, -242, -121, -29, -11, -5, -3, -2, -1,
                 1, 2, 3, 5, 7, 11, 17, 29, 121, 242, 363, 726, 1089, K // 2, K - 1, K + 1]
    for e in exponents:
        assert direct_norm(e, K, psi, ell) == formula_norm(e, hs, hc, c, ell), (A, e)
    return A, h, t, hs, hc, ell, dim

def check_arbitrary_prefix_factorization():
    for m in range(10):
        xs = [2 + 3 * i for i in range(m)]
        es = [1] + [0] * m
        for x in xs:
            for k in range(m, 0, -1):
                es[k] += x * es[k - 1]
        for C in (-3, 1, 2, 7):
            for d in (-2, 0, 1, 3, 5):
                def q_rec(ys):
                    if not ys:
                        return C
                    tail = ys[1:]
                    prod_tail = 1
                    for y in tail:
                        prod_tail *= y - d
                    return (ys[0] - 1) * q_rec(tail) + (C - 1) * prod_tail
                q1 = q_rec(xs)
                q2 = 0
                for j in range(m + 1):
                    geom = sum(d ** r for r in range(j))
                    q2 += (-1) ** j * (C + (1 - C) * geom) * es[m - j]
                left, right = C * d - 1, C - 1
                for x in xs:
                    left *= x - 1
                    right *= x - d
                assert left - right == (d - 1) * q1
                assert q1 == q2

if __name__ == "__main__":
    cases = [6, 30, 33, 66, 99, 132, 165, 231, 264, 297, 330]
    results = [check_one(A) for A in cases]
    check_arbitrary_prefix_factorization()
    for row in results:
        print("ring", row)
    print("PASS: 11 primitive-lift reductions; 26 signed exponents each; X^h, X^1089, X^K identities; arbitrary-prefix formulas m=0..9")
