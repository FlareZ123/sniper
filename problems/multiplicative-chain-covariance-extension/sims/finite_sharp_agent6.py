#!/usr/bin/env python3
"""Exact finite checks for Agent 6's integral covariance filter certificate.

Standard library only. All computations use integers or fractions.
The mathematical all-size proof is finite-sharp-agent6.md.
"""

from fractions import Fraction
import json

ZERO = (0, 0)
A = {(2, 0): 2, (1, 1): 4, (0, 2): -1}
B = {(2, 0): 1, (1, 1): -1, (0, 2): 1}


def clean(p):
    return {e: c for e, c in p.items() if c}


def padd(*polys):
    out = {}
    for p in polys:
        for e, c in p.items():
            out[e] = out.get(e, 0) + c
    return clean(out)


def pscale(p, c):
    return clean({e: c * x for e, x in p.items()})


def pmul(p, q):
    out = {}
    for (i, j), c in p.items():
        for (k, l), d in q.items():
            e = (i + k, j + l)
            out[e] = out.get(e, 0) + c * d
    return clean(out)


def pstar(p):
    return {(-i, -j): c for (i, j), c in p.items()}


def ppowers(p, n):
    ans = [{ZERO: 1}]
    for _ in range(n):
        ans.append(pmul(ans[-1], p))
    return ans


def ppartial(a, b, j, powers):
    return padd(*(pscale(powers[k], a ** (j-k) * (-b) ** k)
                  for k in range(j+1)))


def zero_matrix(n):
    return [[0] * n for _ in range(n)]


def identity(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def transpose(m):
    return [list(row) for row in zip(*m)]


def madd(*matrices):
    n = len(matrices[0])
    return [[sum(m[i][j] for m in matrices) for j in range(n)]
            for i in range(n)]


def mscale(m, c):
    return [[c*x for x in row] for row in m]


def mmul(a, b):
    n = len(a)
    out = zero_matrix(n)
    for i, row in enumerate(a):
        for k, x in enumerate(row):
            if x:
                for j, y in enumerate(b[k]):
                    if y:
                        out[i][j] += x*y
    return out


def matvec(m, v):
    return [sum(x*y for x, y in zip(row, v)) for row in m]


def add_outer(out, v, weight=1):
    assert weight >= 0
    nz = [(i, x) for i, x in enumerate(v) if x]
    for i, x in nz:
        for j, y in nz:
            out[i][j] += weight*x*y


def rectangular(m):
    return [(i, j) for i in range(m+1) for j in range(m+1)]


def parallelogram(m):
    return [(2*r+s, s) for r in range(m+1) for s in range(m+1)]


def actual_indices(domain):
    ans = [2**i * 3**j for i, j in domain]
    assert len(set(ans)) == len(domain)
    return ans


def pair_trace(q, domain):
    """Return constant + tau*coefficient; check every unknown entry."""
    indices = actual_indices(domain)
    constant = 0
    coefficient = 0
    incomparable = 0
    for i, ni in enumerate(indices):
        for j, nj in enumerate(indices):
            if nj % ni == 0:
                ratio = nj // ni
            elif ni % nj == 0:
                ratio = ni // nj
            else:
                assert q[i][j] == 0, (i, j, q[i][j])
                incomparable += 1
                continue
            if ratio == 1:
                constant += q[i][j]
            elif ratio in (4, 6):
                coefficient += q[i][j]
    return constant, coefficient, incomparable


def edge_counts(domain):
    d = set(domain)
    e4 = sum((x+2, y) in d for x, y in d)
    e6 = sum((x+1, y+1) in d for x, y in d)
    return e4, e6


def fejer_check(a, b, n, domain):
    delta = a*a - 27*b*b
    assert a > 0 and b > 0 and delta >= 0 and n >= 1
    powers = ppowers(A, n)
    partials = [ppartial(a, b, j, powers) for j in range(n+1)]
    factors = [(1, partials[n])]
    for j in range(n):
        scale = a ** (2*(n-1-j))
        if delta:
            factors.append((delta*scale, partials[j]))
        factors.append((2*b*b*scale, pmul(B, partials[j])))
    lhs = padd(*(pscale(pmul(p, pstar(p)), weight)
                 for weight, p in factors))
    rhs = {ZERO: (n+1)*a**(2*n)}
    for k in range(1, n+1):
        rhs = padd(rhs, pscale(padd(powers[k], pstar(powers[k])),
                              (n+1-k)*(-b)**k*a**(2*n-k)))
    assert lhs == rhs
    assert all((i >= 0 and j >= 0) or (i <= 0 and j <= 0)
               for i, j in lhs)

    q = zero_matrix(len(domain))
    vectors = 0
    for weight, p in factors:
        shifts = {(u-x, v-y) for u, v in p for x, y in domain}
        for gx, gy in shifts:
            vector = [p.get((gx+x, gy+y), 0) for x, y in domain]
            add_outer(q, vector, weight)
            vectors += 1
    for i, alpha in enumerate(domain):
        for j, beta in enumerate(domain):
            assert q[i][j] == lhs.get((alpha[0]-beta[0],
                                     alpha[1]-beta[1]), 0)
    const, coeff, unknown = pair_trace(q, domain)
    e4, e6 = edge_counts(domain)
    assert const == (n+1)*a**(2*n)*len(domain)
    assert coeff == -4*n*b*a**(2*n-1)*(e4+2*e6)
    return {"kind": "Fejer", "a": a, "b": b, "order": n,
            "indices": len(domain), "gram_vectors": vectors,
            "incomparable_ordered_pairs": unknown,
            "laurent_coefficients": len(lhs)}


def resolvent_check(a, b, domain):
    delta = a*a - 27*b*b
    assert a > 0 and b > 0 and delta >= 0
    size = len(domain)
    c = [[A.get((x-u, y-v), 0) for u, v in domain]
         for x, y in domain]
    k = max(x+y for x, y in domain) // 2
    powers = [identity(size)]
    for _ in range(k+1):
        powers.append(mmul(powers[-1], c))
    assert powers[k+1] == zero_matrix(size)
    u = madd(*(mscale(powers[j], a**(k-j)*(-b)**j)
               for j in range(k+1)))
    middle = madd(mscale(identity(size), a*a),
                  mscale(mmul(c, transpose(c)), -b*b))

    gamma = {(x-i, y-j) for x, y in domain for i, j in A}
    domain_set = set(domain)
    factors = []
    for i in range(size):
        v = [int(i == j) for j in range(size)]
        if delta:
            factors.append((delta, v))
    for gx, gy in gamma:
        vb = [B.get((x-gx, y-gy), 0) for x, y in domain]
        factors.append((2*b*b, vb))
        if (gx, gy) not in domain_set:
            va = [A.get((x-gx, y-gy), 0) for x, y in domain]
            factors.append((b*b, va))
    gram_middle = zero_matrix(size)
    for weight, vector in factors:
        add_outer(gram_middle, vector, weight)
    assert middle == gram_middle

    q = mmul(mmul(u, middle), transpose(u))
    series = mscale(identity(size), a**(2*k+2))
    for j in range(1, k+1):
        series = madd(series, mscale(madd(powers[j], transpose(powers[j])),
                                     a**(2*k+2-j)*(-b)**j))
    assert q == series
    gram_q = zero_matrix(size)
    for weight, vector in factors:
        add_outer(gram_q, matvec(u, vector), weight)
    assert q == gram_q
    const, coeff, unknown = pair_trace(q, domain)
    e4, e6 = edge_counts(domain)
    assert const == a**(2*k+2)*size
    assert coeff == -4*b*a**(2*k+1)*(e4+2*e6)
    return {"kind": "resolvent", "a": a, "b": b, "nilpotence_power": k+1,
            "indices": size, "weighted_gram_vectors": len(factors),
            "incomparable_ordered_pairs": unknown,
            "twice_trace_at_tau_half": str(2*const+coeff),
            "tau_bound": str(Fraction(a*size, 4*b*(e4+2*e6)))}


def pell_checks():
    a, b = 1, 0
    samples = []
    for j in range(1, 9):
        an, bn = 26*a+135*b, 5*a+26*b
        assert an*an - 27*bn*bn == 1
        assert a*bn - an*b == 5
        if b:
            assert Fraction(an, bn) < Fraction(a, b)
        a, b = an, bn
        samples.append({"r": j, "a_digits": len(str(a)),
                        "b_digits": len(str(b))})
    assert Fraction(26*8, 12*5*7) == Fraction(52, 105)
    assert Fraction(52, 105) < Fraction(1, 2)
    assert 26*64 - 4*5*Fraction(1, 2)*(56+2*56) == -16
    assert 26*225 - 4*5*Fraction(1, 2)*(195+2*196) == -20
    return samples


def main():
    assert padd(pmul(A, pstar(A)), pscale(pmul(B, pstar(B)), 2)) == {ZERO: 27}
    results = []
    for m in (2, 3):
        rect, para = rectangular(m), parallelogram(m)
        assert edge_counts(rect) == ((m-1)*(m+1), m*m)
        assert edge_counts(para) == (m*(m+1), m*(m+1))
        results.append(resolvent_check(26, 5, rect))
        results.append(resolvent_check(26, 5, para))
    example = resolvent_check(26, 5, parallelogram(7))
    assert Fraction(example["tau_bound"]) == Fraction(52, 105)
    assert int(example["twice_trace_at_tau_half"]) == -32*26**29
    results.append(example)
    for n in (1, 2, 3):
        results.append(fejer_check(26, 5, n, rectangular(2)))
        results.append(fejer_check(6, 1, n, parallelogram(2)))
    print(json.dumps({"status": "PASS", "filter_identity": "exact integer PASS",
                      "cases": results, "pell": pell_checks(),
                      "scope": "Exact finite arithmetic; universal proof is analytic/algebraic prose."},
                     indent=2))


if __name__ == "__main__":
    main()

