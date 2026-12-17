"""Exact rational regressions for the off-diagonal row-core flux assembly.

Supporting finite evidence, not the proof.  The proof is recorded in
im-results/row-core-offdiag-candidate-agent77.md and the algebraic kernel
lemmas are in RowCoreOffdiagAssembly.lean.
"""
from fractions import Fraction as Q
from math import comb


def D(c, s):
    return comb(c + s, c)


def weight(c, s, k):
    if k < 0 or k > c or k > s - 1:
        return Q(0)
    return Q(comb(c, k) * comb(s - 1, k), c * D(c, s))


def residue(c, s, k):
    return weight(c, s, k) * (c * s - (c + s + 1) * k)


def phi(c, s):
    return Q(s * (2 * c + s + 1), c * (c + s) * (c + 1))


def sigma(c, s):
    return Q(s * (c - s + 1), (c + s) * (c + s - 1))


def local_flux(c, s, t):
    d = min(c + 1, s)
    out = Q(s * (s - 1), c * (c + s) * (c + 1))
    for k in range(d):
        out += weight(c, s, k) * (c + 2 * t) / (t + k)
    for k in range(d - 1):
        A = (c - k) * (s - 1 - k)
        out += weight(c, s, k) * A / ((t + k) * (t + k + 1))
    return out


def allocation(c, s, K):
    d = min(c + 1, s)
    u = [Q(0) for _ in range(d)]
    v = [Q(0) for _ in range(d)]
    if K == c - 1 and s == c:
        u[0] = Q(1)
        v[1] = Q(1, c * K) + Q(2, (c * K) ** 2)
        M = lambda j: c * K + 2 * (K - c) * j
        for k in range(1, K - 1):
            A = (c - k) * (s - 1 - k)
            u[k] = Q(A, M(k + 1))
            v[k + 1] = Q((k + 1) ** 2, M(k))
        A = (c - (K - 1)) * (s - 1 - (K - 1))
        u[K - 1] = Q(A, M(K)) * (1 + Q(K - 2, K * K))
        v[K] = Q(1)
    elif K == c - 1 and s < c:
        M = lambda j: c * K + 2 * (K - c) * j
        for k in range(d - 1):
            A = (c - k) * (s - 1 - k)
            u[k] = Q(A, M(k + 1))
            v[k + 1] = Q((k + 1) ** 2, M(k))
    else:
        assert K >= max(c, s - 1), (c, s, K)
        for k in range(d - 1):
            A = (c - k) * (s - 1 - k)
            u[k] = Q(A, c * K)
            v[k + 1] = Q((k + 1) ** 2, c * K)
    return u, v


def endpoint_coefficients(c, s, K, k, u, v):
    A = (c - k) * (s - 1 - k)
    assert A > 0
    B = (c, 2 * K - c)
    e1 = (k + 1, K - k - 1)
    e0 = (k, K - k)
    mul = lambda x, y: (x[0] * y[0], x[0] * y[1] + x[1] * y[0], x[1] * y[1])
    p1, p0 = mul(B, e1), mul(B, e0)
    return tuple(
        base + u[k] / A * x + v[k + 1] / ((k + 1) ** 2) * y
        for base, x, y in zip((1, -2, 1), p1, p0)
    )


def allocated_flux(c, s, K, t):
    d = min(c + 1, s)
    u, v = allocation(c, s, K)
    out = Q(s * (s - 1), c * (c + s) * (c + 1))
    for k in range(d):
        out += weight(c, s, k) * (1 - u[k] - v[k]) * (c + 2 * t) / (t + k)
    for k in range(d - 1):
        A = (c - k) * (s - 1 - k)
        pair = 1 + u[k] / A * (c + 2 * t) * (t + k + 1)
        pair += v[k + 1] / ((k + 1) ** 2) * (c + 2 * t) * (t + k)
        out += weight(c, s, k) * A * pair / ((t + k) * (t + k + 1))
    return out


def check_local(c, s, K):
    d = min(c + 1, s)
    u, v = allocation(c, s, K)
    assert all(0 <= u[k] + v[k] <= 1 for k in range(d)), (c, s, K, u, v)
    for k in range(d - 1):
        A = (c - k) * (s - 1 - k)
        assert weight(c, s, k) * A == weight(c, s, k + 1) * (k + 1) ** 2
        assert min(endpoint_coefficients(c, s, K, k, u, v)) >= 0
    assert phi(c, s) == Q(s * (s - 1), c * (c + s) * (c + 1)) + 2 * sum(
        (weight(c, s, k) for k in range(d)), Q(0)
    )
    assert sigma(c, s) == sum((residue(c, s, k) for k in range(d)), Q(0))
    for t in (Q(1, 2), Q(2, 3), Q(1), Q(3, 2), Q(7, 3)):
        expected = phi(c, s) + sum((residue(c, s, k) / (t + k) for k in range(d)), Q(0))
        assert local_flux(c, s, t) == expected, (c, s, t)
        assert allocated_flux(c, s, K, t) == local_flux(c, s, t), (c, s, K, t)


def check_assembly(b, r, s):
    q, n, m = r + s, r + s + 1, min(r, s)
    B, Db = comb(q, s), D(b, s)
    alpha = Q(n * s, b * (s + b)) - Q(s, r + 1)
    gamma = Q(s, r + 1) - Q(r * s, q) + Q(n * b * s, (b + s) * (b + s - 1))
    eta = [
        Q(r * s * comb(r - 1, k) * comb(s - 1, k), B)
        - Q(n * k * comb(b - 1, k) * comb(s - 1, k), Db)
        for k in range(m)
    ]
    if s <= r:
        assembled_alpha = phi(r, s) + Q(n, q) * phi(r - 1, s)
        assembled_alpha += n * sum((phi(c, s) / (c + s + 1) for c in range(b, r - 1)), Q(0))
        assembled_gamma = r * phi(r, s) + sigma(r, s) + Q(n, q) * sigma(r - 1, s)
        assembled_gamma += n * sum((sigma(c, s) / (c + s + 1) for c in range(b, r - 1)), Q(0))
        assembled_eta = [
            (r - k) * residue(r, s, k)
            - Q(n * k, q) * residue(r - 1, s, k)
            - n * k * sum((residue(c, s, k) / (c + s + 1) for c in range(b, r - 1)), Q(0))
            for k in range(m)
        ]
    else:
        assembled_alpha = phi(r, s) + n * sum(
            (phi(c, s) / (c + s + 1) for c in range(b, r)), Q(0)
        )
        assembled_gamma = r * phi(r, s) + sigma(r, s) + n * sum(
            (sigma(c, s) / (c + s + 1) for c in range(b, r)), Q(0)
        )
        assembled_eta = [
            (r - k) * residue(r, s, k)
            - n * k * sum((residue(c, s, k) / (c + s + 1) for c in range(b, r)), Q(0))
            for k in range(m)
        ]
    assert assembled_alpha == alpha, (b, r, s, "alpha", assembled_alpha, alpha)
    assert assembled_gamma == gamma, (b, r, s, "gamma", assembled_gamma, gamma)
    assert assembled_eta == eta, (b, r, s, "eta", assembled_eta, eta)


def main():
    local_cases = 0
    for c in range(33, 61):
        for s in range(33, 61):
            if s <= c:
                check_local(c, s, c - 1)
                check_local(c, s, max(c, s - 1))
            else:
                check_local(c, s, s - 1)
            local_cases += 1
    assembly_cases = 0
    for b in range(33, 39):
        for r in range(b + 1, b + 10):
            for s in range(33, 43):
                check_assembly(b, r, s)
                assembly_cases += 1
    for b in range(2, 15):
        for r in range(b + 1, min(2 * b + 5, 35)):
            for s in range(2, 25):
                check_assembly(b, r, s)
                assembly_cases += 1
    print(f"exact local-flux cases passed: {local_cases}")
    print(f"exact sparse-assembly cases passed: {assembly_cases}")


if __name__ == "__main__":
    main()
