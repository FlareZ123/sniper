#!/usr/bin/env python3
"""Exact symmetric-matrix Gram check, including the complementary regime.

Characteristic polynomials use SymPy's Berkowitz implementation. Exterior
coefficient matrices and their inverse-series coefficients are independently
constructed with integer arithmetic and explicit minor expansion. A full
(s+1)-by-(s+1) t,u grid certifies the bivariate coefficient identity for each
tested matrix because each variable has degree at most s.
"""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import comb, factorial
import sympy as sp


def ident(d):
    return [[int(i == j) for j in range(d)] for i in range(d)]


def zero(d):
    return [[0]*d for _ in range(d)]


def add_scaled(out, a, scale=1):
    for i, row in enumerate(a):
        for j, v in enumerate(row):
            out[i][j] += scale*v


def mm(a, b):
    d = len(a)
    out = zero(d)
    for i in range(d):
        for k, v in enumerate(a[i]):
            if v:
                for j, w in enumerate(b[k]):
                    out[i][j] += v*w
    return out


def pmul(a, b):
    c = [0]*(len(a)+len(b)-1)
    for i, v in enumerate(a):
        for j, w in enumerate(b):
            c[i+j] += v*w
    return c


def exterior_coefficients(B, ell):
    n = len(B)
    subsets = list(combinations(range(n), ell))
    d = len(subsets)
    C = [zero(d) for _ in range(ell+1)]
    perms = list(permutations(range(ell)))
    signs = [(-1)**sum(p[i] > p[j] for i in range(ell) for j in range(i+1, ell))
             for p in perms]
    for a, I in enumerate(subsets):
        for b, J in enumerate(subsets):
            for p, sign in zip(perms, signs):
                v = [1]
                for i in range(ell):
                    row, col = I[i], J[p[i]]
                    v = pmul(v, [int(row == col), B[row][col]])
                for k, value in enumerate(v):
                    C[k][a][b] += sign*value
    assert C[0] == ident(d)
    return C


def operator(B, ell, s, e, direct):
    C = exterior_coefficients(B, ell)
    d = len(C[0])
    target = s-ell if direct else s
    inverse = [ident(d)]
    for k in range(1, target+1):
        q = zero(d)
        for a in range(1, min(k, ell)+1):
            add_scaled(q, mm(C[a], inverse[k-a]), -1)
        inverse.append(q)
    R = zero(d)
    for j in range(target+1):
        add_scaled(R, inverse[target-j], e[j])
    M = mm(C[ell], R) if direct else R
    assert M == list(map(list, zip(*M)))
    return M


def evaluate(c, t):
    out = F(0)
    for a in reversed(c):
        out = out*t+a
    return out


def derivative(c):
    return [i*c[i] for i in range(1, len(c))]


def one(A, r):
    n, s = len(A), r-1
    alpha = [int(x) for x in sp.Matrix(A).charpoly().all_coeffs()]
    eA = [(-1)**i*alpha[i] for i in range(n+1)]
    q = [F(alpha[n-i]*factorial(i), factorial(i-n+r))*F(factorial(r), factorial(n))
         for i in range(n-r, n+1)]
    qp, qpp = derivative(q), derivative(derivative(q))
    direct = n >= 2*s
    C, tau = comb(n, r), n-s
    weights = {}
    if direct:
        if n > 2*s:
            weights[0] = F(tau*(n-2*s), C*C*(s+1))
        for ell in range(1, s+1):
            weights[ell] = F(tau*(tau+1), C*C*(s+1)*comb(s, ell))
    else:
        for ell in range(1, tau+1):
            weights[ell] = F(tau, C*C*comb(tau, ell))
    values = {}
    for t in range(s+1):
        B = [[t*int(i == j)-A[i][j] for j in range(n)] for i in range(n)]
        e = [sum((-1)**k*comb(n-k, j-k)*eA[k]*t**(j-k) for k in range(j+1))
             for j in range(s+1)]
        for ell in weights:
            values[t, ell] = [[e[s]]] if ell == 0 else operator(B, ell, s, e, direct)
    points = 0
    for t in range(s+1):
        for u in range(s+1):
            lhs = (evaluate(qp, t)**2-evaluate(q, t)*evaluate(qpp, t)) if t == u else (
                evaluate(q, t)*evaluate(qp, u)-evaluate(q, u)*evaluate(qp, t))/(t-u)
            rhs = F(0)
            for ell, w in weights.items():
                X, Y = values[t, ell], values[u, ell]
                rhs += w*sum(x*y for a, b in zip(X, Y) for x, y in zip(a, b))
            assert lhs == rhs, (n, r, direct, t, u, lhs, rhs)
            points += 1
    return points, direct, sum(len(values[0, ell])*(len(values[0, ell])+1)//2 for ell in weights)


def main():
    cases = points = direct_cases = complement_cases = maximum_columns = 0
    for n in range(1, 8):
        A = [[((i+1)*(j+1)+i+j)%7-3 for j in range(n)] for i in range(n)]
        assert A == list(map(list, zip(*A)))
        for r in range(1, n+1):
            count, direct, columns = one(A, r)
            cases += 1
            points += count
            direct_cases += direct
            complement_cases += not direct
            maximum_columns = max(maximum_columns, columns)
    print(f"PASS: {cases} dense exact symmetric matrices/terminal-degree pairs")
    print(f"{direct_cases} direct-regime cases; {complement_cases} complementary-regime cases")
    print(f"{points} rational grid identities, each a complete degree-bounded bivariate check")
    print(f"Maximum weighted upper-triangular entry columns: {maximum_columns}")


if __name__ == '__main__':
    main()
