#!/usr/bin/env python3
"""Exact-rational generator/checker for the d=26 nested-reserve constants.

This checks the finite arithmetic only. The graph-theoretic transfer-current,
cut-tree charging, and 2-edge-cut composition arguments are stated separately
in even-cap26-nested-reserve-agent94.md.
"""
from fractions import Fraction as Q


def cap_score(d: int, k: int) -> Q:
    m = d + 1 - k
    lam = Q(d - 1, d - 2)
    return (
        Q(m * (m - 1), d * k * (d + 1) * (1 + d * lam))
        + Q(m, (m + 1) * (1 + (k - 1) * lam))
        + Q(k * (k - 2), d * (m + 1) * (d + 2) * (1 + (d + 1) * lam))
    )


def candidate(d: int):
    a = Q(2, d * (d + 1) * (d * d - 2))
    cap = Q(3, 4 * (d * d - 3 * d + 1)) + Q(
        (d - 4) * (d - 2), 4 * d * (d + 2) * (d * d + d - 3)
    )
    total_cap = 3 * a + (d - 2) * cap
    c = (Q(2, 3) - Q(1, d) + total_cap) / (d + 2)
    A = {r: cap_score(d, 2 * r) for r in range(1, d // 2)}
    M = {0: Q(0)}
    for r in range(1, d // 2):
        M[r] = max(A[r] - c * (d + 1), r * (A[1] - c * (d + 1)))
    h = {b: Q(1, d) + c - M[(d - b) // 2] for b in range(2, d + 1, 2)}
    return c, A, M, h


def cut_resistance_floor(d: int, z: int) -> tuple[Q, int, int]:
    """Minimum of the three-node Schur-complement resistance over x+y<=z-1."""
    candidates = []
    for x in range(z):
        for y in range(z - x):
            a = d - 1 - x
            b = y
            h = d - 2 + z - 2 * x
            den = (d * d - 1) * h - d * (a * a + b * b) - 2 * a * b
            num = 2 * (d - 1) * h - (a + b) ** 2
            assert den > 0
            candidates.append((Q(num, den) - Q(2, d + 1), x, y))
    return min(candidates)


def nested_data(d: int):
    B = 2 * (d - 1)
    w0 = Q(2, d + 1)
    Ks = list(range(4, B, 2))
    e = {K: (cut_resistance_floor(d, K)[0] if K <= d - 2 else Q(0)) for K in Ks}
    e[B] = Q(0)
    delta = {K: e[K] - e[K + 2] for K in Ks}
    W = {K: Q(2, K) - Q(2, K + 2) for K in Ks}
    rho, charge = {}, {}

    for K in Ks:
        aK = W[K] - delta[K]
        if K <= d - 4:
            bK = Q(d - 4, 2) * delta[K]
            assert 0 <= aK <= bK
            rho[K] = aK / (d + 1)
            charge[K] = lambda j, aK=aK: aK * Q(j, d - 4)
        elif K == d - 2:
            bK = Q(d - 4, 2) * delta[K]
            vK = aK - bK
            rho[K] = (aK + 3 * vK) / (d + 4)
            assert delta[K] >= 0 and vK >= rho[K]
            assert bK <= d * rho[K]
            assert max(vK - d * rho[K], aK - (d + 1) * rho[K]) + vK - rho[K] <= 0
            assert vK - rho[K] <= Q(d - 2, 2) * rho[K]
            charge[K] = lambda j, r=rho[K], dk=delta[K]: (Q(d - 2, 2) * r + dk / 2) * j
        else:
            S = max(s for s in range(1, d // 2 + 1) if s * (d + 1 - s) <= 2 * K)
            P = d + 1 - S
            f = lambda t: t * (d + 1 - t)
            alpha = max(Q(d - t, f(t) - K) for t in range(2, d))
            beta = max(Q(P - t, f(t) - 2 * K) for t in range(S + 1, P))
            gamma = max(Q(t, f(t) - 2 * K) for t in range(S + 1, 2 * S + 1))
            r = Q(2 * (S + 1), d + 1 + 2 * S)
            assert 1 <= S <= d // 2 and 2 * P >= d + 1 and 0 < r < 1
            assert alpha >= 0 and beta >= 0 and gamma >= 0
            assert all(f(t) > K for t in range(2, d))
            assert all(f(t) > 2 * K for t in range(S + 1, P))
            assert all(f(t) > 2 * K for t in range(S + 1, 2 * S + 1))
            rho[K] = W[K] * r

            def high_charge(j, W=W[K], r=r, alpha=alpha, beta=beta,
                            gamma=gamma, S=S, P=P, d=d):
                return W * max(
                    min(r * alpha * j, r * (d - 2)),
                    min(r * beta * j, r * (P - S - 1)),
                    min((1 - r) * gamma * j, (1 - r) * 2 * S),
                )

            charge[K] = high_charge

    R = sum(rho.values())
    X = {j: sum(f(j) for f in charge.values()) for j in range(0, d - 1, 2)}
    leaf, C = {}, {}
    for b in range(4, d + 1, 2):
        mu = Q(b * (b + d - 2), d * b - 1)
        leaf[b] = (Q(2, b) - Q(2, B)) * ((b - mu) / (b - 1)) ** (b - 1)
        C[b] = 1 + w0 + Q(2, B) - w0 * Q(b, 2)
    return e, delta, W, rho, charge, R, X, leaf, C


def run_d26() -> None:
    d = 26
    c, A, M, h = candidate(d)
    e, delta, W, rho, charge, R, X, leaf, C = nested_data(d)
    B = 2 * (d - 1)
    const = 1 + Q(2, d + 1) + Q(2, B)
    degrees = list(range(4, 25, 2))
    gap = {b: 3 * h[b] - C[b] - leaf[b] - R - X[d - b] for b in degrees}
    gap_lower = min(gap.values())
    root_max = max(h[2 * r] - M[r] for r in range(1, 13))
    assert c == Q(6399222989, 269646374907)
    assert 26 * c == Q(12798445978, 20742028839)
    assert R == Q(483364614705127, 28731765027665700)
    assert root_max == Q(44481777530537, 36999170109034)
    assert gap_lower == Q(1785016103927357831632185472934,
                          22519382007924979515671116308525)
    assert 3 * root_max <= const + 32 * gap_lower
    assert M[1] <= c and M[1] >= -Q(49, 219) and h[2] == Q(2, 3)
    for i in range(1, 13):
        for j in range(1, 13):
            if i + j <= 12:
                assert M[i] + M[j] <= M[i + j]
    for z in range(4, d - 1, 2):
        floor, x, y = cut_resistance_floor(d, z)
        assert (x, y) == (z // 2 - 1, z // 2)
        assert floor == e[z]
        s = z // 2
        assert floor == Q(624, 50 * s * (26 - s) - 26) - Q(2, 27)
    for n in range(25, 32):
        for b in degrees:
            offset = 3 * (h[b] - M[b // 2]) - const
            if b == 24:
                profile = gap[24] + (n - 1) * gap[4]
            else:
                profile = gap[b] + (n - 2) * gap[4] + gap[24]
            assert profile >= offset, (n, b, profile - offset)

    print("d=26 candidate density c_26:", c)
    print("d=26 coefficient C_P(26)=26*c_26:", 26 * c)
    print("total reserve R:", R)
    print("root offset max:", root_max)
    print("minimum degree gap:", gap_lower, "at degree", min(gap, key=gap.get))
    print("32-gap tail margin:", const + 32 * gap_lower - 3 * root_max)
    print("cut floors e_z:")
    for z in range(4, 25, 2):
        floor, x, y = cut_resistance_floor(d, z)
        print(f"  z={z:2d}: e_z={floor}; minimizer (x,y)=({x},{y})")
    print("degree gaps:")
    for b in degrees:
        print(f"  b={b:2d}: G_b={gap[b]} ({float(gap[b]):.12f})")
    print("small n=25..31 with a degree-24 vertex: all root profiles pass")
    print("M_r superadditivity for i+j<=12: passed")


def regression_d18() -> None:
    c, A, M, h = candidate(18)
    data = nested_data(18)
    R = data[5]
    assert c == Q(4190883139, 126462271950)
    assert R == Q(26490707429981, 956857332123000)


def run_metric_d26() -> None:
    d = 26
    c, A, M, h = candidate(d)
    e, delta, W, rho, charge, R, X, leaf, C = nested_data(d)
    a = Q(1, 12)
    A0 = Q(3, 2) - Q(2, 25)
    alpha = Q(1, 2) - a / 2
    sigma = A0 / (1 + a) - alpha - Q(1, 2) / (1 + a) ** 2 - a * a / (2 * (1 + a))
    gamma = A0 - 1
    root_max = max(h[2 * r] - M[r] for r in range(1, 13))
    K0 = 3 - A0 - 3 * root_max
    K1 = K0 + alpha + sigma
    s = {b: 3 * h[b] - C[b] for b in range(2, 27, 2)}
    beta = {b: Q(1, 2) - Q(2, b) for b in range(2, 27, 2)}
    lam = (s[4] + beta[4] - s[24] - beta[24]) / 10
    assert (a, A0, alpha, sigma, gamma) == (
        Q(1, 12), Q(71, 50), Q(11, 24), Q(1788, 4225), Q(21, 50)
    )
    assert K0 < 0 and K1 < 0 and lam > 0
    for b in range(4, 25, 2):
        assert s[b] + beta[b] >= s[24] + beta[24] + lam * (12 - b // 2)
    print("metric constants:", a, A0, alpha, sigma, gamma)
    print("metric lambda:", lam)
    print("metric K0, K1:", K0, K1)
    print("metric degree-slope checks: passed")


if __name__ == "__main__":
    regression_d18()
    run_d26()
    run_metric_d26()
