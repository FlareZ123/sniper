#!/usr/bin/env python3
"""Independent integer replay of the mod-5 / biclique-budget synthesis.

Checks the degree-sequence upper bounds used to infer a minimum number of
Q-K edges from the arbitrary-mark N(2,2) bounds, then recomputes all four
mod-5 residue classes and the resulting clique-count lower bounds.
"""
from math import comb


def partitions(total, slots, max_part):
    if total == 0:
        yield ()
        return
    if slots == 0 or max_part == 0:
        return
    for first in range(min(total, max_part), 0, -1):
        for tail in partitions(total - first, slots - 1, first):
            yield (first,) + tail


def max_degree_sequence_c4_upper(edge_budget, q_size, k_size=12):
    """Maximise sum_{j=2}^k (j-1)*C(d_j,2) over sorted degrees.

    For sorted K-side degrees d_1 >= ... >= d_k, every pair (i,j), i<j,
    has at most d_j common Q-neighbours. Hence this is an upper bound for
    the number of K_{2,2} rectangles.
    """
    best = 0
    witness = None
    for edges in range(edge_budget + 1):
        for part in partitions(edges, k_size, q_size):
            degrees = part + (0,) * (k_size - len(part))
            bound = sum(j * comb(degrees[j], 2) for j in range(1, k_size))
            if bound > best:
                best, witness = bound, (edges, degrees)
    return best, witness


def min_total_for_binom_sum(cycles):
    """Least S for which C(S,2) >= cycles.

    The identity C(sum t_i,2) = sum C(t_i,2) + sum_{i<j} t_i*t_j
    shows sum C(t_i,2) <= C(sum t_i,2).
    """
    total = 0
    while comb(total, 2) < cycles:
        total += 1
    return total


def least_congruent_at_least(lower, residue, modulus=5):
    return lower + ((residue - lower) % modulus)


def mod5_signature(q):
    # f(1)=f(-1)=0 mod 5 and f'(1)=f'(-1)=0 mod 5.
    shore_at_1 = 2**12 + 2**q - 1
    shore_at_minus_1 = -1
    shore_derivative_at_1 = 12 * 2**11 + q * 2**(q - 1)
    shore_derivative_at_minus_1 = 0
    m1 = (-shore_at_1) % 5
    mm1 = (-shore_at_minus_1) % 5
    mp1 = (-shore_derivative_at_1) % 5
    mpm1 = (-shore_derivative_at_minus_1) % 5
    inv2 = 3  # 2*3 == 1 mod 5
    return {
        "M_even": ((m1 + mm1) * inv2) % 5,
        "M_odd": ((m1 - mm1) * inv2) % 5,
        "W_even": ((mp1 - mpm1) * inv2) % 5,
        "W_odd": ((mp1 + mpm1) * inv2) % 5,
    }


def bounds(q, independent_marks=False):
    # N(2,2), N(2,3), and (for q=8) N(3,2) are the arbitrary-mark
    # biclique-budget conclusions replayed by the companion CI step.
    if q == 7:
        h, c4, e, n23, n32 = 4, 9, 9, 3, 0
        expected_euler = {"M_even": 4, "M_odd": 3, "W_even": 3, "W_odd": 3}
    elif q == 8:
        h, c4, e, n23, n32 = 3, 19, 14, 7, 1
        expected_euler = {"M_even": 0, "M_odd": 4, "W_even": 0, "W_odd": 0}
    else:
        raise ValueError(q)

    # Each four-cycle count C gives two triangle moment sums, one per shore.
    t_per_shore = min_total_for_binom_sum(c4)
    triangles = 2 * t_per_shore

    m_even_raw = e + c4
    w_even_raw = 2 * e + 4 * c4
    m_odd_raw = h + triangles + n23 + n32
    w_odd_raw = h + 3 * triangles + 5 * (n23 + n32)

    # These D_Q bounds apply only to the independent-mark subcase.
    d_q = ({7: 8, 8: 12}[q] if independent_marks else 0)
    m_even_raw += d_q
    w_even_raw += 2 * d_q

    residues = mod5_signature(q)
    assert residues == expected_euler
    result = {
        "M_even": least_congruent_at_least(m_even_raw, residues["M_even"]),
        "M_odd": least_congruent_at_least(m_odd_raw, residues["M_odd"]),
        "W_even": least_congruent_at_least(w_even_raw, residues["W_even"]),
        "W_odd": least_congruent_at_least(w_odd_raw, residues["W_odd"]),
    }
    total_m = result["M_even"] + result["M_odd"]
    total_w = result["W_even"] + result["W_odd"]
    base_p1 = 2**12 + 2**q - 1
    base_dp1 = 12 * 2**11 + q * 2**(q - 1)
    return {
        "residues": residues,
        "c4_min": c4,
        "e_min": e,
        "triangles_min": triangles,
        "N23_min": n23,
        "N32_min": n32,
        "D_Q_min_conditional": d_q,
        **result,
        "M_total": total_m,
        "W_total": total_w,
        "P_H_1_min": base_p1 + total_m,
        "P_H_prime_1_min": base_dp1 + total_w,
    }



def mod29_signature(q, r):
    """Return (M_even(r), M_odd(r)) residues forced by f | P_H."""
    p = 29
    shore_r = ((1 + r) ** 12 + (1 + r) ** q - 1) % p
    rneg = (-r) % p
    shore_neg = ((1 + rneg) ** 12 + (1 + rneg) ** q - 1) % p
    m_r = (-shore_r) % p
    m_neg = (-shore_neg) % p
    inv2 = 15
    return ((m_r + m_neg) * inv2 % p, (m_r - m_neg) * inv2 % p)


def least_crt_at_least(lower, residue_a, modulus_a, residue_b, modulus_b):
    from math import gcd
    period = modulus_a * modulus_b // gcd(modulus_a, modulus_b)
    for value in range(lower, lower + period):
        if value % modulus_a == residue_a % modulus_a and value % modulus_b == residue_b % modulus_b:
            return value
    raise AssertionError("incompatible CRT conditions")


def mod29_weighted_bounds(q):
    h = 11 - q
    if q == 7:
        c4, e, triangles, n23, n32 = 9, 9, 10, 3, 0
    elif q == 8:
        c4, e, triangles, n23, n32 = 19, 14, 14, 7, 1
    else:
        raise ValueError(q)
    even2, odd2 = mod29_signature(q, 2)
    even14, odd14 = mod29_signature(q, 14)
    raw_even2 = 4 * e + 16 * c4
    raw_odd2 = 2 * h + 8 * triangles + 32 * (n23 + n32)
    raw_even14 = 14**2 * e + 14**4 * c4
    raw_odd14 = 14 * h + 14**3 * triangles + 14**5 * (n23 + n32)
    return {
        "residues": (even2, odd2, even14, odd14),
        "raw": (raw_even2, raw_odd2, raw_even14, raw_odd14),
        "lower": (
            least_crt_at_least(raw_even2, even2, 29, 0, 4),
            least_crt_at_least(raw_odd2, odd2, 29, 2*h, 8),
            least_crt_at_least(raw_even14, even14, 29, 0, 14**2),
            least_crt_at_least(raw_odd14, odd14, 29, 14*h, 14**3),
        ),
    }


def is_prime(n):
    if n < 2:
        return False
    divisor = 2
    while divisor * divisor <= n:
        if n % divisor == 0:
            return False
        divisor += 1
    return True


def weighted_filter_at_t(q, t):
    """Use p=f(t) prime and P_H(+/-t)=0 mod p."""
    p = t**4 + 3*t*t + 1
    if not is_prime(p):
        raise ValueError(f"f({t})={p} is not prime")
    h = 11 - q
    if q == 7:
        c4, e, triangles, n23, n32 = 9, 9, 10, 3, 0
    elif q == 8:
        c4, e, triangles, n23, n32 = 19, 14, 14, 7, 1
    else:
        raise ValueError(q)
    shore_t = ((1 + t)**12 + (1 + t)**q - 1) % p
    shore_minus_t = ((1 - t)**12 + (1 - t)**q - 1) % p
    m_t = (-shore_t) % p
    m_minus_t = (-shore_minus_t) % p
    inv2 = pow(2, -1, p)
    residue_even = (m_t + m_minus_t) * inv2 % p
    residue_odd = (m_t - m_minus_t) * inv2 % p
    raw_even = e*t**2 + c4*t**4
    raw_odd = h*t + triangles*t**3 + (n23+n32)*t**5
    lower_even = least_crt_at_least(raw_even, residue_even, p, 0, t**2)
    lower_odd = least_crt_at_least(raw_odd, residue_odd, p, h*t, t**3)
    return (p, residue_even, residue_odd, raw_even, raw_odd, lower_even, lower_odd)


def coefficient_level_constraints(q):
    """Coefficient identities forced by P_H=(x^4+3x^2+1)R, deg R<=8."""
    if q == 7:
        c4_min, expected_even_shore, expected_odd_shore = 9, 366, -58
    elif q == 8:
        c4_min, expected_even_shore, expected_odd_shore = 19, 346, -44
    else:
        raise ValueError(q)
    shore = lambda k: comb(12, k) + (comb(q, k) if k <= q else 0)
    even_shore = shore(4) - 3*shore(6) + 8*shore(8) - 21*shore(10) + 55*shore(12)
    odd_shore = shore(5) - 3*shore(7) + 8*shore(9) - 21*shore(11)
    assert even_shore == expected_even_shore
    assert odd_shore == expected_odd_shore
    even_mixed_rhs = 1 - even_shore
    odd_mixed_rhs = 23 - odd_shore
    combo_lower = (c4_min - even_mixed_rhs + 2) // 3
    return {
        "shore_even": even_shore,
        "shore_odd": odd_shore,
        "mixed_even_rhs": even_mixed_rhs,
        "mixed_odd_rhs": odd_mixed_rhs,
        "m6_plus_7m10_lower": combo_lower,
    }

def main():
    q7_max, q7_witness = max_degree_sequence_c4_upper(8, 7)
    q8_max, q8_witness = max_degree_sequence_c4_upper(13, 8)
    assert q7_max == 6 and q7_max < 9, (q7_max, q7_witness)
    assert q8_max == 18 and q8_max < 19, (q8_max, q8_witness)
    assert min_total_for_binom_sum(9) == 5
    assert min_total_for_binom_sum(19) == 7

    expected = {
        (7, False): (19, 18, 58, 53, 37, 111, 4260, 25135),
        (8, False): (35, 29, 105, 85, 64, 190, 4415, 25790),
        (7, True): (29, 18, 73, 53, 47, 126, 4270, 25150),
        (8, True): (45, 29, 130, 85, 74, 215, 4425, 25815),
    }
    fields = ("M_even", "M_odd", "W_even", "W_odd",
              "M_total", "W_total", "P_H_1_min", "P_H_prime_1_min")
    for key, want in expected.items():
        q, independent = key
        got = bounds(q, independent)
        actual = tuple(got[f] for f in fields)
        assert actual == want, (key, actual, want)
        print(f"q={q} independent_marks={independent}: {got}")

    print(f"degree-bound maxima: q7/e<=8 -> {q7_max} at {q7_witness}; "
          f"q8/e<=13 -> {q8_max} at {q8_witness}")
    assert all((x**4 + 3*x*x + 1) % 29 == 0 for x in (2, 27, 14, 15))
    mod29_expected = {
        7: ((16, 15, 26, 20), (248, 392, 350056, 1665664)),
        8: ((3, 4, 1, 10), (380, 526, 734020, 4363002)),
    }
    for q, (residues, lower) in mod29_expected.items():
        result = mod29_weighted_bounds(q)
        assert result["residues"] == residues, (q, result)
        assert result["lower"] == lower, (q, result)
        print(f"q={q} mod29 weighted filter: {result}")
    t_expected = {
        2: {
            7: (29, 16, 15, 180, 184, 248, 392),
            8: (29, 3, 4, 360, 374, 380, 526),
        },
        3: {
            7: (109, 103, 37, 810, 1011, 1629, 3198),
            8: (109, 78, 69, 1665, 2331, 2367, 2358),
        },
        4: {
            7: (269, 17, 147, 2448, 3728, 2976, 13328),
            8: (269, 255, 256, 5088, 9100, 10208, 16396),
        },
        5: {
            7: (701, 631, 552, 5850, 10645, 13950, 83270),
            8: (701, 87, 612, 12225, 26765, 26725, 37765),
        },
        7: {
            7: (2549, 1719, 2233, 22050, 53879, 116424, 573209),
            8: (2549, 1847, 1732, 46305, 139279, 164983, 315259),
        },
    }
    for t, by_q in t_expected.items():
        for q, expected in by_q.items():
            actual = weighted_filter_at_t(q, t)
            assert actual == expected, (q, t, actual, expected)
            print(f"q={q}, t={t}, p={actual[0]} weighted filter: even>={actual[5]}, odd>={actual[6]}")
    coefficient_expected = {
        7: (366, -58, -365, 81, 125),
        8: (346, -44, -345, 67, 122),
    }
    for q, expected in coefficient_expected.items():
        result = coefficient_level_constraints(q)
        actual = (result["shore_even"], result["shore_odd"], result["mixed_even_rhs"],
                  result["mixed_odd_rhs"], result["m6_plus_7m10_lower"])
        assert actual == expected, (q, actual, expected)
        print(f"q={q} quotient coefficient constraints: {result}")
    print("PASS")


if __name__ == "__main__":
    main()
