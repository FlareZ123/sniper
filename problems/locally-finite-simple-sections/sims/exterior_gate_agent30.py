#!/usr/bin/env python3
"""Finite diagnostics for the mixed scalar gate; analytic proof is separate.
Run: python3 exterior_gate_agent30.py
Checks prime fields, both signs; arbitrary finite-field proof uses no enumeration.
"""
from itertools import product
from random import Random


def check(n, p, sign, coeff, restrict=False):
    m = 1 << n
    zero_u, zero_v = (0,) * m, (0,) * n
    one = (1,) + (0,) * (m-1)
    basis = [tuple(int(j == i) for j in range(n)) for i in range(n)]
    a = (one, basis[0])

    def c(v, u):
        out = [0] * m
        for S, x in enumerate(u):
            for i, t in enumerate(v):
                if (S >> i) & 1:
                    sg = (-1) ** ((S & ((1 << i)-1)).bit_count())
                    out[S ^ (1 << i)] = (out[S ^ (1 << i)] + sg*x*t) % p
        return tuple(out)

    def mul(x, y):
        u, v = x
        w, z = y
        return (tuple((r + sign*s) % p for r,s in zip(c(z,u),c(v,w))),
                tuple((w[0]*r + sign*u[0]*s) % p for r,s in zip(v,z)))

    def gate(y):
        return mul(a, mul(a,y))

    def scale(t, x):
        return tuple(tuple(t*b % p for b in y) for y in x)

    inputs = [a]
    for i, row in enumerate(coeff, 1):
        row = tuple(row)
        # Scalar contraction in increasing operator order: reverse application.
        u = tuple(x*((-1) ** (S.bit_count()*(S.bit_count()-1)//2)) % p
                  for S,x in enumerate(row))
        shift = sign*(c(basis[0],u)[0]+u[0]) % p
        if restrict:
            assert shift == 0
        z = tuple((b - shift*d) % p for b,d in zip(basis[i],basis[0]))
        inputs.append((u,z))
        assert gate(inputs[-1]) == (zero_u,basis[i])

    operators = [a] + [gate(x) for x in inputs[1:]]
    terms = []
    for i in range(1,n):
        for S in range(m):
            T = inputs[i]
            for j in reversed(range(n)):
                if S & (1 << j):
                    T = mul(operators[j],T)
            sg = sign ** S.bit_count()
            assert T[0][0] == sg*coeff[i-1][S] % p
            terms.append((sign*sg,T,coeff[i-1][S]))

    # Chain each coordinate multiplier twice, and with arbitrary repeated probe
    # contamination along v_1. It must remain pure dual and scale coordinate 2.
    probe = (zero_u, tuple((b+d) % p for b,d in zip(basis[1],basis[0])))
    expected = 1
    for sg,T,t in terms + terms[::-1]:
        next_probe = scale(sg, gate(mul(T,probe)))
        assert next_probe[0] == zero_u
        assert all(next_probe[1][j] == t*probe[1][j] % p for j in range(1,n))
        expected = expected*t % p
        assert next_probe[1][1] == expected
        # Reset on zero to keep later scalar checks informative.
        if expected == 0:
            next_probe, expected = (zero_u,basis[1]), 1
        probe = next_probe
    return len(terms)*2


def main():
    checks = cases = 0
    for p in (2,3,5):
        for sign in (-1,1):
            for row in product(range(p), repeat=4):
                checks += check(2,p,sign,[row]); cases += 1
    rng = Random(20261206)
    for n in (3,4,5):
        for p in (2,3,5,7):
            for sign in (-1,1):
                for _ in range(15):
                    coeff = [[rng.randrange(p) for _ in range(1<<n)] for _ in range(n-1)]
                    checks += check(n,p,sign,coeff); cases += 1
                    for row in coeff:
                        row[1] = -row[0] % p
                    checks += check(n,p,sign,coeff,True); cases += 1
    print(f'PASS {cases} tuples, {checks} exact scalar-gate steps (prime fields, both signs)')


if __name__ == '__main__':
    main()
