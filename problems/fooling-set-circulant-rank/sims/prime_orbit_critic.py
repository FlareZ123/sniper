"""Exact characteristic-zero diagnostics for prime-order circulants.
Requires SymPy 1.14; uses Q(zeta_p), never floating-point FFTs.
The analytic proof, not this finite replay, covers all primes and fields.
"""
from itertools import combinations, product
from math import gcd
from sympy import QQ, divisors, primitive_root


def solve_affine(A, b, K):
    """Return a particular solution and basis of the homogeneous kernel."""
    M = [list(row) + [v] for row, v in zip(A, b)]
    cols = len(A[0])
    pivots = []
    for c in range(cols):
        r = len(pivots)
        pivot = next((i for i in range(r, len(M)) if M[i][c]), None)
        if pivot is None:
            continue
        M[r], M[pivot] = M[pivot], M[r]
        v = M[r][c]
        M[r] = [x / v for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c]:
                v = M[i][c]
                M[i] = [x - v * y for x, y in zip(M[i], M[r])]
        pivots.append(c)
        if len(pivots) == len(M):
            break
    assert len(pivots) == len(A), "interpolation must be onto"
    x = [K.zero] * cols
    for i, c in enumerate(pivots):
        x[c] = M[i][-1]
    basis = []
    for c in range(cols):
        if c in pivots:
            continue
        v = [K.zero] * cols
        v[c] = K.one
        for i, j in enumerate(pivots):
            v[j] = -M[i][c]
        basis.append(v)
    return x, basis


def convolve(a, b, K):
    c = [K.zero] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def eval_poly(a, x, K):
    y = K.zero
    for c in reversed(a):
        y = y*x + c
    return y


def orbit_data(p, d):
    u = pow(int(primitive_root(p)), (p-1)//d, p)
    H = {pow(u, i, p) for i in range(d)}
    pending = set(range(1, p))
    orbits = []
    while pending:
        a = min(pending)
        orb = {a*b % p for b in H}
        assert len(orb) == d
        pending -= orb
        orbits.append(orb)
    return u, orbits


def sigma(x, u, z, K):
    # ANP stores rational coefficients in descending powers of zeta.
    y = K.zero
    for c in x.to_list():
        y = y*z[u] + K.convert(c)
    return y


def witness(p, S, Z, u, K, z):
    r = len(S)
    P = [K.one]
    for j in sorted(set(range(p))-S):
        P = convolve(P, [-z[j], K.one], K)
    assert all(sigma(c, u, z, K) == c for c in P)
    A = [[P[i-j] if 0 <= i-j < len(P) else K.zero
          for j in range(r)] for i in [0] + sorted(Z)]
    x, basis = solve_affine(A, [K.one]+[K.zero]*len(Z), K)
    # Generic rational parameter on an affine solution curve. Every unwanted
    # zero is a proper affine hyperplane, hence excludes finitely many t.
    for t in range(2*p*(len(basis)+1)+1):
        a = x[:]
        for i, v in enumerate(basis):
            a = [c + K.convert(t**(i+1))*w for c, w in zip(a, v)]
        f = convolve(P, a, K)
        actual = {j for j in range(p) if eval_poly(f, z[j], K)}
        if actual == S and all(f[i] for i in set(range(p))-Z):
            break
    else:
        raise AssertionError("generic witness not found")
    assert len(f) == p and f[0] == K.one
    assert {i for i in range(p) if not f[i]} == Z
    assert all(f[i]*f[-i % p] == K.zero for i in range(1, p))
    assert all(sigma(c, u, z, K) == c for c in f)


def main():
    total = 0
    for p in (3, 5, 7, 11, 13, 17):
        K = QQ.cyclotomic_field(p)
        z = [K.unit**i for i in range(p)]
        m = (p-1)//2
        for d in divisors(p-1):
            u, orbits = orbit_data(p, d)
            g = len(orbits)
            rmin = m+1 if g % 2 == 0 else (p-1+d)//2
            brute = min(k*d+e for k in range(g+1) for e in (0,1)
                        if k*d+e >= m+1)
            assert rmin == brute
            # Every admissible S for the small primes; both extreme and one
            # minimum spectrum per larger prime and Galois subgroup.
            spectra = []
            for k in range(g+1):
                for e in (0,1):
                    if k*d+e < m+1:
                        continue
                    if p <= 7:
                        choices = combinations(orbits, k)
                    elif k*d+e in (rmin, p):
                        choices = [tuple(orbits[:k])]
                    else:
                        continue
                    for choice in choices:
                        S = set().union(*choice) if choice else set()
                        if e:
                            S.add(0)
                        spectra.append(S)
            # Exhaust all opposite-pair orientations through order seven;
            # thereafter use two deterministic orientations.
            if p <= 7:
                orientations = [{i if bit else p-i for i, bit in
                                 enumerate(bits, 1)}
                                for bits in product((0,1), repeat=m)]
            else:
                orientations = [set(range(1,m+1)),
                                {i if i % 2 else p-i for i in range(1,m+1)}]
            for S in spectra:
                for Z in orientations:
                    witness(p, S, Z, u, K, z)
                    total += 1
    print(f"PASS: {total} exact cyclotomic witnesses, prime orders 3,5,7,11,13,17")


if __name__ == '__main__':
    main()
