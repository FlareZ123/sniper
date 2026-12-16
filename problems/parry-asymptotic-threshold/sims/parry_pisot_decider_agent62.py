#!/usr/bin/env python3
"""Exact strict-Pisot, positive-periodic-slack Parry exponent decider.

No floating point arithmetic is used.  Generation searches for a dyadic
interval certificate.  Verification is a finite independent replay.
Word reduction: Agent74.  Periodic slacks: Agent16.  Earlier strict-gap
finite certificates: Agent61.  This constructive stable-remainder
certificate and equality implementation: collective Agent62.
"""

from __future__ import annotations

import argparse
from fractions import Fraction as F
import json
from pathlib import Path


def require(condition, message="invalid exact certificate or input"):
    if not condition:
        raise ValueError(message)


def encoded(q):
    q = F(q)
    return [q.numerator, q.denominator]


def decoded(q):
    return F(*q)


def validate_digits(t):
    require(len(t) >= 2 and all((isinstance(x, int) and x > 0 for x in t)))
    p = t[0]
    require(max(t) == p)
    seen_smaller = False
    for x in t[:-1]:
        if x < p:
            seen_smaller = True
        elif seen_smaller:
            raise ValueError("maximum digits must form an initial block")
    # Compare every proper zero-padded suffix to the whole finite word.
    for j in range(1, len(t)):
        require(tuple(t[j:] + [0] * j) < tuple(t))


def fsign(t, numerator, denominator):
    value = 1
    power = 1
    for digit in t:
        power *= denominator
        value = value * numerator - digit * power
    return (value > 0) - (value < 0)


def beta_bracket(t, bits):
    lo, hi, scale = t[0], t[0] + 1, 1
    for _ in range(bits):
        mid, newscale = lo + hi, 2 * scale
        sign = fsign(t, mid, newscale)
        require(sign != 0, 'positive root lies strictly between consecutive integers')
        if sign < 0:
            lo, hi = mid, 2 * hi
        else:
            lo, hi = 2 * lo, mid
        scale = newscale
    return F(lo, scale), F(hi, scale)


def reward_value(t, x):
    d = len(t) - 1
    return (t[0] + sum(t[j - 1] * x ** (len(t) - j)
                       for j in range(2, d + 1))) / (x ** d - 1)


def periodic_slacks(t):
    d = len(t) - 1
    c = t[:-1]
    total = sum(c)
    rows = []
    for i in range(d):
        row = [F(int(i == j)) for j in range(d)]
        for j, digit in enumerate(t, 1):
            row[(i - j) % d] -= digit
        rows.append(row + [F(-total - c[i])])
    for col in range(d):
        pivot = next((r for r in range(col, d) if rows[r][col]), None)
        if pivot is None:
            raise ValueError("singular periodic system: outside strict-Pisot scope")
        rows[col], rows[pivot] = rows[pivot], rows[col]
        z = rows[col][col]
        rows[col] = [x / z for x in rows[col]]
        for r in range(d):
            if r != col:
                z = rows[r][col]
                rows[r] = [x - z * y for x, y in zip(rows[r], rows[col])]
    return [row[-1] for row in rows]


def length_reward(t, upto):
    m, d = len(t), len(t) - 1
    c = t[1:-1] + t[:1]
    P, Q = [], []
    for n in range(upto + 1):
        P.append(sum(t[j - 1] * P[n - j]
                     for j in range(1, min(n, m) + 1)) + int(n < m))
        Q.append(sum(c[j - 1] * P[n - j]
                     for j in range(1, min(n, d) + 1))
                 + (Q[n - d] if n >= d else 0))
    return P, Q


def ceil_div(a, b):
    return -((-a) // b)


def interval(qlo, qhi, scale):
    return (qlo.numerator * scale // qlo.denominator,
            ceil_div(qhi.numerator * scale, qhi.denominator))


def matrix_identity(d, scale):
    return [[(scale, scale) if i == j else (0, 0)
             for j in range(d)] for i in range(d)]


def interval_product(x, y):
    products = [a * b for a in x for b in y]
    return min(products), max(products)


def matrix_multiply(a, b, scale):
    rows, middle, cols = len(a), len(b), len(b[0])
    out = []
    for i in range(rows):
        row = []
        for j in range(cols):
            low, high = 0, 0
            for h in range(middle):
                left, right = interval_product(a[i][h], b[h][j])
                low += left
                high += right
            row.append((low // scale, ceil_div(high, scale)))
        out.append(row)
    return out


def norm_upper(matrix):
    return max(sum(max(abs(lo), abs(hi)) for lo, hi in row)
               for row in matrix)


def interval_data(t, K, bits):
    scale, d = 1 << bits, len(t) - 1
    blo, bhi = beta_bracket(t, bits)
    require(blo > 1)
    # Positive reciprocal expression avoids cancellation near beta-p.
    ell = []
    for j in range(1, d + 1):
        lo = sum(F(t[i - 1]) * bhi ** (j - i)
                 for i in range(j + 1, len(t) + 1))
        hi = sum(F(t[i - 1]) * blo ** (j - i)
                 for i in range(j + 1, len(t) + 1))
        ell.append(interval(lo, hi, scale))
    A = [[(0, 0) for _ in range(d)] for _ in range(d)]
    A[0] = [(-hi, -lo) for lo, hi in ell]
    for i in range(1, d):
        A[i][i - 1] = (scale, scale)
    vlo, vhi = reward_value(t, bhi), reward_value(t, blo)
    P, Q = length_reward(t, d - 1)
    initial = [interval(vlo * P[i] - Q[i] - K[i],
                        vhi * P[i] - Q[i] - K[i], scale)
               for i in range(d)]
    return {
        "scale": scale, "beta": (blo, bhi), "V": (vlo, vhi),
        "A": A, "initial": initial,
        "state": [[x] for x in reversed(initial)],
    }


def powers_through(A, scale, end):
    powers = [matrix_identity(len(A), scale)]
    for _ in range(end):
        powers.append(matrix_multiply(A, powers[-1], scale))
    return powers


def contraction_search(t, K):
    bits = 32
    while True:
        data = interval_data(t, K, bits)
        scale, A = data["scale"], data["A"]
        powers = [matrix_identity(len(A), scale)]
        for b in range(1, bits * bits + 1):
            powers.append(matrix_multiply(A, powers[-1], scale))
            bound = norm_upper(powers[-1])
            if 2 * bound <= scale:
                return bits, b, data, powers
        bits *= 2


def tail_constants(data, powers, K, b):
    scale = data["scale"]
    C0 = F(max(max(abs(lo), abs(hi)) for lo, hi in data["initial"]), scale)
    M = F(max(norm_upper(a) for a in powers[:b]), scale)
    C = C0 * M
    J, remaining = 0, C
    while remaining > min(K) / 2:
        remaining /= 2
        J += 1
    return C0, M, C, J


def finite_signs(data, powers, K, b, J):
    scale, d = data["scale"], len(K)
    negative, unresolved = [], []
    minimum_abs_margin = None

    def inspect(n, r):
        nonlocal minimum_abs_margin
        kk = interval(K[n % d], K[n % d], scale)
        lo, hi = r[0] + kk[0], r[1] + kk[1]
        if lo > 0:
            margin = lo
        elif hi < 0:
            negative.append(n)
            margin = -hi
        else:
            unresolved.append(n)
            return
        minimum_abs_margin = margin if minimum_abs_margin is None else min(minimum_abs_margin, margin)

    for n in range(d - 1):
        inspect(n, data["initial"][n])
    block_state = data["state"]
    for j in range(J):
        for r in range(b):
            current = matrix_multiply(powers[r], block_state, scale)
            inspect(d - 1 + j * b + r, current[0][0])
        block_state = matrix_multiply(powers[b], block_state, scale)
    return negative, unresolved, minimum_abs_margin


def solve(t):
    t = list(t)
    validate_digits(t)
    K = periodic_slacks(t)
    if min(K) <= 0:
        raise ValueError("this decider requires every periodic slack to be positive")
    bits, b, data, powers = contraction_search(t, K)
    _, _, _, J = tail_constants(data, powers, K, b)
    while True:
        if 2 * norm_upper(powers[b]) <= data["scale"]:
            C0, M, C, _ = tail_constants(data, powers, K, b)
            if C / 2**J <= min(K) / 2:
                negative, unresolved, margin = finite_signs(data, powers, K, b, J)
                if not unresolved:
                    break
        bits *= 2
        data = interval_data(t, K, bits)
        powers = powers_through(data["A"], data["scale"], b)
    answer = {"kind": "equality", "exponent": "p+s+V(beta)", "maximizers": []}
    if negative:
        P, Q = length_reward(t, max(negative))
        maximum = max(F(Q[n], P[n]) for n in negative)
        maxima = [n for n in negative if F(Q[n], P[n]) == maximum]
        answer = {
            "kind": "strict_overshoot", "exponent": encoded(t[0] + t[-1] + maximum),
            "maximum_reward_ratio": encoded(maximum), "maximizers": maxima,
            "attaining_lengths": [(t[0] + t[-1]) * P[n] + Q[n] for n in maxima],
            "least_periods": [P[n] for n in maxima],
        }
    result = {
        "format": "agent62-pisot-dyadic-v1", "digits": t,
        "K": [encoded(x) for x in K], "bits": bits,
        "beta_bracket": [encoded(x) for x in data["beta"]],
        "block_length": b, "block_norm_upper": encoded(F(norm_upper(powers[b]), data["scale"])),
        "initial_norm_upper": encoded(C0), "intermediate_norm_upper": encoded(M),
        "remainder_constant": encoded(C), "tail_block": J,
        "tail_start": len(t) - 2 + b * J,
        "tail_D_lower": encoded(min(K) - C / 2**J),
        "negative_depths": negative,
        "finite_sign_margin_lower": encoded(F(margin, data["scale"])) if margin is not None else None,
        "answer": answer,
    }
    require(verify(result))
    return result


def verify(cert):
    """Finite replay: no root/power search and no unverified cutoff premise."""
    require(cert['format'] == 'agent62-pisot-dyadic-v1')
    t = cert["digits"]
    validate_digits(t)
    K = periodic_slacks(t)
    require(min(K) > 0 and [encoded(x) for x in K] == cert['K'])
    bits, b, J = cert["bits"], cert["block_length"], cert["tail_block"]
    require(bits >= 1 and b >= 1 and (J >= 0))
    data = interval_data(t, K, bits)
    require(cert['beta_bracket'] == [encoded(x) for x in data['beta']])
    lo, hi = data["beta"]
    require(fsign(t, lo.numerator, lo.denominator) < 0)
    require(fsign(t, hi.numerator, hi.denominator) > 0)
    powers = powers_through(data["A"], data["scale"], b)
    q = F(norm_upper(powers[b]), data["scale"])
    require(q <= F(1, 2) and encoded(q) == cert['block_norm_upper'])
    C0, M, C, _ = tail_constants(data, powers, K, b)
    require(encoded(C0) == cert['initial_norm_upper'])
    require(encoded(M) == cert['intermediate_norm_upper'])
    require(encoded(C) == cert['remainder_constant'])
    require(C / 2 ** J <= min(K) / 2)
    require(cert['tail_start'] == len(t) - 2 + b * J)
    require(cert['tail_D_lower'] == encoded(min(K) - C / 2 ** J))
    negatives, unresolved, margin = finite_signs(data, powers, K, b, J)
    require(not unresolved and negatives == cert['negative_depths'])
    require(cert['finite_sign_margin_lower'] == (encoded(F(margin, data['scale'])) if margin is not None else None))
    answer = cert["answer"]
    if not negatives:
        require(answer == {'kind': 'equality', 'exponent': 'p+s+V(beta)', 'maximizers': []})
    else:
        P, Q = length_reward(t, max(negatives))
        maximum = max(F(Q[n], P[n]) for n in negatives)
        maxima = [n for n in negatives if F(Q[n], P[n]) == maximum]
        require(answer['kind'] == 'strict_overshoot')
        require(answer['exponent'] == encoded(t[0] + t[-1] + maximum))
        require(answer['maximum_reward_ratio'] == encoded(maximum))
        require(answer['maximizers'] == maxima)
        require(answer['attaining_lengths'] == [(t[0] + t[-1]) * P[n] + Q[n] for n in maxima])
        require(answer['least_periods'] == [P[n] for n in maxima])
    return True


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--digits", type=int, nargs="+")
    parser.add_argument("--family", action="store_true", help="complete p=3..29 for (p,1,2,p-1)")
    parser.add_argument("--output", type=Path)
    parser.add_argument("--verify", type=Path)
    args = parser.parse_args()
    if args.verify:
        certificates = json.loads(args.verify.read_text())
        if isinstance(certificates, dict):
            certificates = [certificates]
        for cert in certificates:
            require(verify(cert))
        print(json.dumps({"verification": "PASS", "certificates": len(certificates)}))
        return
    tuples = [(p, 1, 2, p - 1) for p in range(3, 30)] if args.family else [args.digits]
    if tuples == [None]:
        parser.error("choose --digits, --family, or --verify")
    certs = []
    for t in tuples:
        cert = solve(t)
        certs.append(cert)
        print(json.dumps({"digits": t, "answer": cert["answer"], "tail_start": cert["tail_start"],
                          "bits": cert["bits"], "block": cert["block_length"]}), flush=True)
        if args.output:
            args.output.write_text(json.dumps(certs, indent=2) + "\n")


if __name__ == "__main__":
    main()
