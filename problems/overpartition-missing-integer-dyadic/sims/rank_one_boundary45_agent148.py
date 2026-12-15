#!/usr/bin/env python3
"""Exact h=45 extension of the rank-one Jacobi non-collapse certificate.
Standard library only.  The semiprime K_D formula is the proved formula in
composite-excess-agent139.md; this script checks its exact finite inputs.
"""
from math import gcd, isqrt

H = 45
NORM = 1 << (H + 2)
# (p, q, U, sign(D/7), sign((F_p/p)), sign(z)); z=-p^(-(q-1)/4) F_q.
ROWS = [
    (300463, 9408137, 1491453, +1, -1, +1),
    (301183, 280561, 11687471, +1, +1, -1),
    (301487, 6859249, 6277479, -1, -1, +1),
    (303119, 9364177, 1285671, -1, -1, +1),
    (306991, 8696521, 3149533, -1, +1, -1),
    (307639, 118673, 11787645, -1, +1, -1),
    (309031, 46441, 11833607, -1, +1, -1),
    (309367, 7425841, 5307475, -1, -1, +1),
    (315247, 8390729, 3335421, +1, -1, +1),
    (317087, 8629433, 2580643, +1, -1, +1),
    (317279, 792769, 11331927, -1, -1, +1),
    (319279, 8560793, 2608965, -1, -1, +1),
]


def is_prime(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True


def legendre(a, p):
    assert is_prime(p) and p % 2 == 1 and a % p
    value = pow(a % p, (p - 1) // 2, p)
    assert value in (1, p - 1)
    return 1 if value == 1 else -1


def half_factorial(p):
    value = 1
    for k in range(1, (p + 1) // 2):
        value = value * k % p
    return value


def norm_solutions(D):
    out = []
    vmax = isqrt((NORM - 1) // D)
    for V in range(1, vmax + 1, 2):
        square = NORM - D * V * V
        U = isqrt(square)
        if U * U == square and U % 2:
            out.append((U, V))
    return out


def certificate(row):
    p, q, U, jacobi_sign, fp_sign_expected, z_sign_expected = row
    assert p != q and is_prime(p) and is_prime(q)
    assert p % 8 == 7 and q % 8 == 1
    D = p * q
    assert D % 8 == 7 and D > (1 << 17)
    assert U % 2 == 1 and gcd(U, 7) == 1
    assert U * U + D * 49 == NORM
    assert norm_solutions(D) == [(U, 7)]

    # The primitive norm-order theorem gives h_D | 45. Every proper divisor
    # d of 45 is at most 15, and D > 2^(15+2), so no such d can represent 2^(d+2).
    assert all(D > (1 << (d + 2)) for d in (1, 3, 5, 9, 15))
    assert H == 45

    assert legendre(p, q) == -1
    a_p = a_q = 0  # p,q > V_D(45)=7.
    P = 7
    omega_P = 1
    J = legendre(D, P)
    u_mod_343 = U % 343
    d_mod_7 = ((NORM - U * U) // 49) % 7
    assert d_mod_7 == D % 7
    assert legendre(d_mod_7, 7) == J == jacobi_sign

    Fp = half_factorial(p)
    Fq = half_factorial(q)
    fp_sign = legendre(Fp, p)
    s = (q - 1) // 4
    p_inv_s = pow(p, -s, q)
    z = (-p_inv_s * Fq) % q
    assert z in (1, q - 1)
    z_sign = 1 if z == 1 else -1
    assert fp_sign == fp_sign_expected
    assert z_sign == z_sign_expected

    # Agent139's exact semiprime half-factorial formula, with chi=(p/q)=-1.
    K = (H * (-fp_sign + 1 - z_sign)) % 4
    assert K == 1
    eta = K % 2
    B = (omega_P + eta * int(J == -1)) % 2
    Z = 0  # Agent30's local Z-weight formula at a_p=a_q=0, K=1.
    assert (H, legendre(p, q), K, a_p, a_q, P, omega_P) == (45, -1, 1, 0, 0, 7, 1)
    return D, J, B, Fp, Fq, p_inv_s, z, Z, u_mod_343, d_mod_7



def local_selector_census(h, ell):
    """Count all norm-root classes modulo ell^3 for a fixed odd h."""
    modulus = ell ** 3
    norm = 1 << (h + 2)
    roots = [u for u in range(modulus) if (norm - u * u) % (ell * ell) == 0]
    counts = {0: 0, 1: 0, -1: 0}
    for u in roots:
        d = ((norm - u * u) // (ell * ell)) % ell
        if d == 0:
            counts[0] += 1
        else:
            counts[legendre(d, ell)] += 1
    assert len(roots) == 2 * ell
    assert counts == {0: 2, 1: ell - 1, -1: ell - 1}
    return len(roots), counts


def local_selector_census_from_nmod(n_mod_ell3, ell):
    modulus = ell ** 3
    roots = [u for u in range(modulus) if (n_mod_ell3 - u * u) % (ell * ell) == 0]
    counts = {0: 0, 1: 0, -1: 0}
    for u in roots:
        d = ((n_mod_ell3 - u * u) // (ell * ell)) % ell
        if d == 0:
            counts[0] += 1
        else:
            counts[legendre(d, ell)] += 1
    assert len(roots) == 2 * ell
    assert counts == {0: 2, 1: ell - 1, -1: ell - 1}
    return counts


def check_3_5_local_period_table():
    # b=0 is a separate boundary; for b>=1, (b,c) is 42-periodic.
    checked = 0
    for c in range(42):
        h_mod_147 = pow(5, c, 147)
        n_mod_343 = pow(2, h_mod_147 + 2, 343)
        assert local_selector_census_from_nmod(n_mod_343, 7) == {0: 2, 1: 6, -1: 6}
        assert pow(5, c + 42, 147) == pow(5, c, 147)
        checked += 1
    for b in range(1, 43):
        for c in range(42):
            h_mod_147 = (pow(3, b, 147) * pow(5, c, 147)) % 147
            n_mod_343 = pow(2, h_mod_147 + 2, 343)
            assert local_selector_census_from_nmod(n_mod_343, 7) == {0: 2, 1: 6, -1: 6}
            assert (pow(3, b + 42, 147) * pow(5, c, 147)) % 147 == h_mod_147
            assert (pow(3, b, 147) * pow(5, c + 42, 147)) % 147 == h_mod_147
            checked += 1
    return checked


def main():
    seen = set()
    signs = {+1: 0, -1: 0}
    for row in ROWS:
        D, J, B, Fp, Fq, p_inv_s, z, Z, u_mod_343, d_mod_7 = certificate(row)
        assert D not in seen
        seen.add(D)
        signs[J] += 1
        print(f"D={D} J={J:+d} B={B} Z={Z} Umod343={u_mod_343} Dmod7={d_mod_7} Fp={Fp} Fq={Fq} p^-s={p_inv_s} z={z}")
    assert len(seen) == 12
    assert signs == {+1: 4, -1: 8}
    assert {row[2] % 343 for row in ROWS if row[3] == +1} == {89, 254}
    assert {row[2] % 343 for row in ROWS if row[3] == -1} == {107, 236}
    assert local_selector_census(45, 7) == (14, {0: 2, 1: 6, -1: 6})
    print("LOCAL_SELECTOR_CENSUS_PASS", local_selector_census(45, 7))
    print("LOCAL_SELECTOR_3_5_PERIOD_TABLE_PASS", check_3_5_local_period_table())
    print("RANK_ONE_BOUNDARY45_PASS", len(seen), signs)


if __name__ == "__main__":
    main()
