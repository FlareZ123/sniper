"""Independent exact certificate for the mixed starlike forest (Agent 42).
Run with Python 3 and SymPy. No finite sampling of unbounded matrix orders.
Each ordinary factor is eliminated by an explicit integral Bezout identity.
"""
from math import gcd, lcm
from functools import reduce
import sympy as sp

a = sp.Symbol('a')
pairs = [(1, 2), (1, 3), (2, 3), (3, 4), (2, 5), (4, 5)]
obstructions = [
    [(3, 1), (5, 2)], [(3, 0), (5, 4), (7, 2)],
    [(3, 0), (5, 3), (7, 6)], [(3, 0), (7, 0)],
    [(5, 4), (6, 5), (11, 8)], [(3, 1), (5, 4), (11, 9)],
]
periods = {a: 4, a+1: 3, a*a+a-1: 5, a**3+a*a-2*a-1: 7,
           a-1: 6, a*a-2: 8, a**3-3*a+1: 9,
           a**5+a**4-4*a**3-3*a*a+3*a+1: 11, a*a-a-1: 10}


def state(j, parameter=a, modulus=None):
    p, q, f, g = 0, 1, 0, 0
    for _ in range(j):
        p, q, f, g = q, parameter*q-p, g, g+q
        if modulus is None:
            p, q, f, g = map(sp.expand, (p, q, f, g))
        elif isinstance(modulus, int):
            p, q, f, g = (v % modulus for v in (p, q, f, g))
        else:
            p, q, f, g = (sp.rem(v, modulus, a) for v in (p, q, f, g))
    return p, q, f, g


def four(u, v, w):
    S = [u, v, w]
    p = [x[0] for x in S]
    z = [x[0]+x[1] for x in S]
    b = [x[3]-S[(i+1)%3][2]-S[(i+2)%3][2] for i,x in enumerate(S)]
    d = z[0]*z[1]*z[2] - sum(p[i]*z[(i+1)%3]*z[(i+2)%3] for i in range(3))
    t = []
    for i in range(3):
        j, k = (i+1)%3, (i+2)%3
        t.append(b[i]*(z[j]*z[k]-p[j]*z[k]-p[k]*z[j])
                 + b[j]*p[j]*z[k]+b[k]*p[k]*z[j])
    return list(map(sp.expand, (d, *t)))


def obstruction(r, s):
    p, q, _, _ = state(r)
    u, v, _, _ = state(s)
    D = q*v-p*u
    L = p*(u+v)+u*(p+q)
    H = D+L-(p+q)-(u+v)
    return sp.expand(D*D-a*D*L+L*L-H*H)


def bad(i,n):
    return any(n%m == k for m,k in obstructions[i])


def scaled_special(a0, j):
    # (P_j,P_{j+1},2 F_{j-1},2 F_j), valid even for negative j.
    if a0 == 2:
        return j, j+1, j*(j-1), j*(j+1)
    assert a0 == -2
    return (-j, j+1, j, -j) if j%2 == 0 else (j, -j-1, 1-j, j+1)


units = special = binary = 0
for i, (r,s) in enumerate(pairs):
    Q = obstruction(r,s)
    scalar, fac = sp.factor_list(Q,a)
    assert scalar == -2 and sp.expand(scalar*sp.prod(f**e for f,e in fac)) == Q
    for f, exponent in fac:
        assert sp.Poly(f,a).LC() == 1 and exponent >= 1
        if f in (a-2,a+2):
            a0 = 2 if f == a-2 else -2
            n0 = a0+2
            # For an odd common divisor of a-a0 and the four outputs,
            # use the doubled sums and reduce L=2n-4-r-s to L0.
            L0 = 2*n0-4-r-s
            c = gcd(*map(int,four(*(scaled_special(a0,j) for j in (r,s,L0)))))
            # Any divisor of c is excluded by a forbidden residue of n.
            for p in sp.factorint(c):
                assert p == 2 or any(m == p and n0%m == k for m,k in obstructions[i])
            special += 1
            continue
        T = periods[f]
        assert state(T, modulus=f) == (0,1,0,0)
        M = lcm(T, *(m for m,k in obstructions[i]))
        for k in range(T):
            if all(bad(i,n) for n in range(k,M,T)):
                continue
            L = (2*k-4-r-s)%T
            ds = four(*(state(j,modulus=f) for j in (r,s,L)))
            found = False
            for g in ds:
                u,v,h = sp.gcdex(f,sp.rem(g,f,a),a)
                if h != 1:
                    continue
                if not all(c.is_Integer for x in (u,v) for c in sp.Poly(x,a).all_coeffs()):
                    continue
                assert sp.expand(u*f+v*sp.rem(g,f,a)) == 1
                found = True
                break
            assert found, (i,f,k)
            units += 1
    # Characteristic two: a = n-2 mod 2. Periods divide 12 for either value.
    for k in range(12):
        assert state(12,parameter=k%2,modulus=2) == (0,1,0,0)
        if bad(i,k) and any(m in (2,3,4,6,12) and k%m == t for m,t in obstructions[i]):
            continue
        ds = four(*(state(j,parameter=k%2,modulus=2) for j in (r,s,(2*k-4-r-s)%12)))
        assert any(int(x)%2 for x in ds), (i,k)
        binary += 1
M = lcm(*(m for obs in obstructions for m,k in obs))
assert M == 2310
assert all(any(not bad(i,n) for i in range(len(pairs))) for n in range(M))
print(f'PASS: {units} integral-unit quotient classes, {special} exceptional factors, {binary} binary classes, {M} covering residues.')
