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



def valuation(n, p):
    count = 0
    while n % p == 0:
        n //= p
        count += 1
    return count


def jacobi_symbol(a, n):
    """Standard binary Jacobi algorithm for positive odd n."""
    assert n > 0 and n % 2 == 1
    a %= n
    sign = 1
    while a:
        while a % 2 == 0:
            a //= 2
            if n % 8 in (3, 5):
                sign = -sign
        a, n = n, a
        if a % 4 == 3 and n % 4 == 3:
            sign = -sign
        a %= n
    return sign if n == 1 else 0


def check_lucas_15_identity(p, q, U, V, h):
    """Check the n=1,3,5,15 Lucas/cyclotomic product identity."""
    D = p * q
    Q = 1 << h
    values = {0: (2, 0), 1: (U, V)}
    for n in range(1, 15):
        u_n, v_n = values[n]
        u_prev, v_prev = values[n - 1]
        values[n + 1] = (U * u_n - Q * u_prev, U * v_n - Q * v_prev)
    a_p, a_q = valuation(V, p), valuation(V, q)
    A = (p ** a_p) * (q ** a_q)
    primitive = {}
    for n in (1, 3, 5, 15):
        u_n, v_n = values[n]
        assert u_n * u_n + D * v_n * v_n == 1 << (h * n + 2)
        assert math.gcd(u_n, v_n) == 1
        assert valuation(abs(v_n), p) == a_p
        assert valuation(abs(v_n), q) == a_q
        primitive[n] = abs(v_n) // A
    W3, W5, W15 = abs(values[3][1]) // V, abs(values[5][1]) // V, abs(values[15][1]) // V
    assert abs(values[3][1]) % V == abs(values[5][1]) % V == abs(values[15][1]) % V == 0
    assert W15 % (W3 * W5) == 0
    Phi15 = W15 // (W3 * W5)
    square_factor = (V // A) ** 2 * W3 * W5
    product_P = math.prod(primitive[n] for n in (1, 3, 5, 15))
    assert product_P == square_factor * square_factor * Phi15
    jacobi_product = math.prod(jacobi_symbol(D, primitive[n]) for n in (1, 3, 5, 15))
    assert jacobi_product == jacobi_symbol(D, Phi15) != 0
    return Phi15.bit_length(), jacobi_product



def check_lucas_3power_strip(p, q, U, V, h):
    """Check n=1,9,81,729 cyclotomic product for a 3^(2j) strip."""
    D = p * q
    Q = 1 << h
    u_prev, v_prev = 2, 0
    u_cur, v_cur = U, V
    selected = {1: (u_cur, v_cur)}
    cyclo_indices = {3, 9, 27, 81, 243, 729}
    for n in range(2, 730):
        u_next = U * u_cur - Q * u_prev
        v_next = U * v_cur - Q * v_prev
        u_prev, v_prev = u_cur, v_cur
        u_cur, v_cur = u_next, v_next
        if n in cyclo_indices or n in (9, 81, 729):
            selected[n] = (u_cur, v_cur)
    a_p, a_q = valuation(V, p), valuation(V, q)
    A = p ** a_p * q ** a_q
    primitive = {1: abs(V) // A}
    for n in (9, 81, 729):
        u_n, v_n = selected[n]
        assert u_n * u_n + D * v_n * v_n == 1 << (h * n + 2)
        assert math.gcd(u_n, v_n) == 1
        assert valuation(abs(v_n), p) == a_p
        assert valuation(abs(v_n), q) == a_q
        primitive[n] = abs(v_n) // A
    W = {n: abs(selected[n][1]) // V for n in cyclo_indices}
    for n in cyclo_indices:
        assert abs(selected[n][1]) % V == 0
    phi = {3: W[3], 9: W[9] // W[3], 27: W[27] // W[9],
           81: W[81] // W[27], 243: W[243] // W[81], 729: W[729] // W[243]}
    assert all(W[n] % (W[n // 3] if n > 3 else 1) == 0 for n in cyclo_indices)
    odd_phi_product = phi[3] * phi[9] * phi[243] * phi[729]
    square_factor = (V // A) ** 2 * phi[3] * phi[9] * phi[27] * phi[81]
    product_P = math.prod(primitive[n] for n in (1, 9, 81, 729))
    assert product_P == square_factor * square_factor * odd_phi_product
    jacobi_product = math.prod(jacobi_symbol(D, primitive[n]) for n in (1, 9, 81, 729))
    assert jacobi_product == jacobi_symbol(D, odd_phi_product) != 0
    return odd_phi_product.bit_length(), jacobi_product


def main():
    seen = set()
    signs = {+1: 0, -1: 0}
    for row in ROWS:
        D, J, B, Fp, Fq, p_inv_s, z, Z, u_mod_343, d_mod_7 = certificate(row)
        phi15_bits, jacobi15 = check_lucas_15_identity(row[0], row[1], row[2], 7, 45)
        phi3strip_bits, jacobi3strip = check_lucas_3power_strip(row[0], row[1], row[2], 7, 45)
        assert D not in seen
        seen.add(D)
        signs[J] += 1
        print(f"D={D} J={J:+d} B={B} Z={Z} Umod343={u_mod_343} Dmod7={d_mod_7} Phi15bits={phi15_bits} J15={jacobi15:+d} Phi3stripbits={phi3strip_bits} J3strip={jacobi3strip:+d} Fp={Fp} Fq={Fq} p^-s={p_inv_s} z={z}")
    assert len(seen) == 12
    assert signs == {+1: 4, -1: 8}
    assert {row[2] % 343 for row in ROWS if row[3] == +1} == {89, 254}
    assert {row[2] % 343 for row in ROWS if row[3] == -1} == {107, 236}
    assert local_selector_census(45, 7) == (14, {0: 2, 1: 6, -1: 6})
    print("LOCAL_SELECTOR_CENSUS_PASS", local_selector_census(45, 7))
    print("LOCAL_SELECTOR_3_5_PERIOD_TABLE_PASS", check_3_5_local_period_table())
    print("LUCAS_15_CYCLOTOMIC_IDENTITY_PASS", len(seen))
    print("LUCAS_3POWER_STRIP_IDENTITY_PASS", len(seen))
    print("RANK_ONE_BOUNDARY45_PASS", len(seen), signs)


if __name__ == "__main__":
    main()
