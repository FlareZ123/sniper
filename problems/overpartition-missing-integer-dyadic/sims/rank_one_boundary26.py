#!/usr/bin/env python3
"""Exact certificates showing the rank-one Jacobi bit is independent data.

Two semiprime fundamental D with the same h=21, (p/q)=-1, K_D mod 4=1,
ramified valuations (0,0), and P_D(1)=7 have opposite J_D(1)=(D/7).
All calculations use Python's standard library and exact integer arithmetic.
"""
from math import gcd, isqrt
from collections import Counter, defaultdict


def is_prime(n: int) -> bool:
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


def legendre(a: int, p: int) -> int:
    assert is_prime(p) and p % 2 == 1 and a % p != 0
    z = pow(a % p, (p - 1) // 2, p)
    assert z in (1, p - 1)
    return 1 if z == 1 else -1


def factor(n: int) -> dict[int, int]:
    out: dict[int, int] = {}
    d = 2
    while d * d <= n:
        if n % d == 0:
            e = 0
            while n % d == 0:
                n //= d
                e += 1
            out[d] = e
        d = 3 if d == 2 else d + 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def jacobi(a: int, n: int) -> int:
    assert n > 0 and n % 2 == 1 and gcd(a, n) == 1
    value = 1
    for p, exponent in factor(n).items():
        value *= legendre(a, p) ** exponent
    return value


def factorial_mod(n: int, p: int) -> int:
    z = 1
    for k in range(1, n + 1):
        z = z * k % p
    return z


def semiprime_k_mod4(p: int, q: int, h: int) -> tuple[int, dict]:
    assert p % 8 == 7 and q % 8 == 1 and is_prime(p) and is_prime(q)
    chi = legendre(p, q)
    s = (q - 1) // 4
    Fp = factorial_mod((p - 1) // 2, p)
    Fq = factorial_mod((q - 1) // 2, q)
    inv_power = pow(p, q - 1 - s, q)  # p^{-s} mod q by Fermat.
    z_mod = (-inv_power * Fq) % q if chi == -1 else inv_power
    assert z_mod in (1, q - 1), (p, q, z_mod)
    z_sign = 1 if z_mod == 1 else -1
    fp_sign = legendre(Fp, p)
    k = (h * (-fp_sign + 1 - z_sign)) % 4 if chi == -1 else (h * (1 - z_sign)) % 4
    return k, {
        "chi": chi, "s": s, "Fp": Fp, "Fq": Fq,
        "p_inverse_power": inv_power, "z_mod_q": z_mod,
        "z_sign": z_sign, "Fp_legendre": fp_sign,
    }


def primitive_norm_solutions(D: int, h: int) -> list[tuple[int, int]]:
    target = 1 << (h + 2)
    out = []
    for V in range(1, isqrt((target - 1) // D) + 1, 2):
        square = target - D * V * V
        if square < 0:
            continue
        U = isqrt(square)
        if U * U == square and U % 2 == 1:
            out.append((U, V))
    return out


def reduced_form_class_number(D: int) -> int:
    """Count primitive positive reduced forms of discriminant -D."""
    total = 0
    for a in range(1, isqrt(D // 3) + 1):
        for b in range(-a, a + 1):
            if (D + b * b) % (4 * a):
                continue
            c = (D + b * b) // (4 * a)
            if c < a or ((abs(b) == a or a == c) and b < 0):
                continue
            if gcd(gcd(a, b), c) == 1:
                total += 1
    return total


def certificate(D: int, p: int, q: int, U: int) -> dict:
    h, V = 21, 7
    assert p * q == D and p != q and is_prime(p) and is_prime(q)
    assert p % 8 == 7 and q % 8 == 1 and D % 8 == 7
    assert U * U + D * V * V == 1 << (h + 2)
    assert primitive_norm_solutions(D, h) == [(U, V)]
    assert D > 1 << 9  # Excludes all proper divisors h'=1,3,7 of 21.
    chi = legendre(p, q)
    assert chi == -1
    a_p = a_q = 0  # V=7 and p,q are distinct primes > 7.
    P = V // (p ** a_p * q ** a_q)
    assert P == 7
    omega = 1  # Omega(7) = 1.
    J = legendre(D, P)
    J_by_reciprocity = (-1 if P % 4 == 3 else 1) * legendre(P, p) * legendre(P, q)
    assert J == J_by_reciprocity
    H = reduced_form_class_number(D)
    assert H == 210
    K_from_forms = (H // (h * 2)) % 4
    assert H % (h * 2) == 0 and K_from_forms == 1
    k, residue_data = semiprime_k_mod4(p, q, h)
    assert k == K_from_forms == 1
    eta = k % 2
    J_bit = int(J == -1)
    B_bit = (omega + eta * J_bit) % 2
    # Both ramified valuations vanish; the both-even local Z-weight is u=0
    # for k=1, so Z_D+B_D has the same parity as B_D here.
    Z_bit = 0
    return {
        "D": D, "p": p, "q": q, "h": h, "U": U, "V": V,
        "class_number": H, "K_from_reduced_forms": K_from_forms,
        "norm": U * U + D * V * V, "chi": chi,
        "a_p": a_p, "a_q": a_q, "P": P, "Omega_P_mod2": omega,
        "J": J, "J_by_reciprocity": J_by_reciprocity, "K_mod4": k, "eta": eta,
        "Z_mod2": Z_bit, "B_mod2": B_bit,
        "Z_plus_B_mod2": (Z_bit + B_bit) % 2,
        "residue_data": residue_data,
    }


def norm_field_set(h: int) -> set[int]:
    """Squarefree D values with D=7 mod 8 represented at norm exponent h."""
    target = 1 << (h + 2)
    found = set()
    for U in range(1, isqrt(target - 1) + 1, 2):
        decomposition = factor(target - U * U)
        D = 1
        for prime, exponent in decomposition.items():
            if exponent % 2:
                D *= prime
        if D % 8 == 7:
            found.add(D)
    return found


def exhaustive_h21_semiprime_shell() -> tuple[int, dict]:
    """Exhaust all odd U for t=21, retaining semiprime D with P_D(1)>1."""
    h = 21
    target = 1 << (h + 2)
    groups: dict[tuple, list[tuple[int, int, int]]] = defaultdict(list)
    lower_fields = norm_field_set(1) | norm_field_set(3) | norm_field_set(7)
    seen_D: set[int] = set()
    row_count = 0
    for U in range(1, isqrt(target - 1) + 1, 2):
        decomposition = factor(target - U * U)
        D = 1
        V = 1
        for prime, exponent in decomposition.items():
            if exponent % 2:
                D *= prime
            V *= prime ** (exponent // 2)
        if D % 8 != 7 or D in lower_fields:
            continue
        df = factor(D)
        if len(df) != 2:
            continue
        p = next((prime for prime in df if prime % 8 == 7), None)
        q = next((prime for prime in df if prime % 8 == 1), None)
        if p is None or q is None:
            continue
        assert D not in seen_D, ("duplicate norm row", D)
        seen_D.add(D)
        vf = factor(V)
        a_p, a_q = vf.get(p, 0), vf.get(q, 0)
        P = V // (p ** a_p * q ** a_q)
        if P == 1:
            continue
        chi = legendre(p, q)
        J = jacobi(D, P)
        omega = sum(factor(P).values()) % 2
        H = reduced_form_class_number(D)
        assert H % (2 * h) == 0, (D, H)
        K = (H // (2 * h)) % 4
        k_formula, _ = semiprime_k_mod4(p, q, h)
        assert k_formula == K, (D, k_formula, K)
        key = (chi, K, a_p, a_q, P, omega)
        groups[key].append((D, U, J))
        row_count += 1
    mixed = {key: Counter(row[2] for row in rows)
             for key, rows in groups.items()
             if len({row[2] for row in rows}) > 1}
    assert row_count == 30, row_count
    assert len(groups) == 9, len(groups)
    assert mixed[(-1, 1, 0, 0, 7, 1)] == Counter({1: 5, -1: 1})
    assert mixed[(1, 0, 0, 0, 7, 1)] == Counter({1: 4, -1: 5})
    assert mixed[(-1, 3, 0, 0, 7, 1)] == Counter({1: 2, -1: 2})
    return row_count, mixed


def main() -> None:
    examples = [
        certificate(171151, 31, 5521, 47),
        certificate(170743, 1511, 113, 149),
    ]
    coarse = lambda x: (
        x["h"], x["chi"], x["K_mod4"], x["a_p"], x["a_q"],
        x["P"], x["Omega_P_mod2"],
    )
    assert coarse(examples[0]) == coarse(examples[1])
    assert examples[0]["J"] == 1 and examples[1]["J"] == -1
    assert examples[0]["B_mod2"] == 1 and examples[1]["B_mod2"] == 0
    assert examples[0]["Z_plus_B_mod2"] != examples[1]["Z_plus_B_mod2"]
    shell_count, mixed_groups = exhaustive_h21_semiprime_shell()
    for x in examples:
        print(
            f"D={x['D']}={x['p']}*{x['q']}; h={x['h']}; H={x['class_number']}; "
            f"(p/q)={x['chi']}; K mod 4={x['K_mod4']}; "
            f"U={x['U']}, V={x['V']}; P={x['P']}; "
            f"Omega(P) mod 2={x['Omega_P_mod2']}; "
            f"J=(D/P)={x['J']} (reciprocity={x['J_by_reciprocity']}); B mod 2={x['B_mod2']}"
        )
        print("  factorial/residue certificate:", x["residue_data"])
    print(f"H21_SEMIPRIME_SHELL_ROWS={shell_count}; MIXED_J_GROUPS={len(mixed_groups)}")
    print("MIXED_GROUP_COUNTS:", {str(k): dict(v) for k, v in mixed_groups.items()})
    print("SAME_COARSE_DATA_OPPOSITE_J_AND_B_PASS")
    print(
        "The rank-one Jacobi bit cannot be inferred from h, chi, K mod 4, "
        "ramified valuations, P, and Omega(P)."
    )


if __name__ == "__main__":
    main()
