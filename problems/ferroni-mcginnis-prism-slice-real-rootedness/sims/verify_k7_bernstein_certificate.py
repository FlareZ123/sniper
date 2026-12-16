#!/usr/bin/env python3
"""Exact finite sign certificate for the k=7 prism-slice h*-polynomials.

This verifier uses only Python's standard library and the integer sample table
k7_bernstein_samples_1e10.txt.  All arithmetic after reading that table is
integer arithmetic.  In particular, it does not use floating-point roots,
trigonometric functions, or numerical polynomial root finding.
"""
from math import factorial, prod
from pathlib import Path
import hashlib
import sys
import time

DEN = 10**10
M = 720**2
ALPHAS = [(i, j, 6-i-j) for i in range(7) for j in range(7-i)]
MULTI = {
    a: factorial(6) // prod(factorial(x) for x in a)
    for a in ALPHAS
}

# Signed Stirling numbers of the first kind: x_(falling n) = sum s(n,i) x^i.
STIRLING = [[0] * 7 for _ in range(7)]
STIRLING[0][0] = 1
for n in range(1, 7):
    for i in range(1, n+1):
        STIRLING[n][i] = STIRLING[n-1][i-1] - (n-1)*STIRLING[n-1][i]

# Integer coefficients of M * binom(A,u) * binom(B,v) in the power basis.
BINOM_AB = {}
for u in range(7):
    for v in range(4):
        p = {}
        su = 720 // factorial(u)
        sv = 720 // factorial(v)
        for i in range(u+1):
            if not STIRLING[u][i]:
                continue
            for j in range(v+1):
                if not STIRLING[v][j]:
                    continue
                p[(i, j)] = su * sv * STIRLING[u][i] * STIRLING[v][j]
        BINOM_AB[(u, v)] = p

# Homogenization maps: A^i B^j R^k -> A^i B^j R^k (A+B+R)^(6-i-j-k).
HOM_MAP = {}
for i in range(7):
    for j in range(7-i):
        for k in range(7-i-j):
            beta = (i, j, k)
            degree = i+j+k
            terms = {}
            for ga in range(7-degree):
                for gb in range(7-degree-ga):
                    gr = 6-degree-ga-gb
                    alpha = (i+ga, j+gb, k+gr)
                    terms[alpha] = (
                        factorial(6-degree)
                        // (factorial(ga)*factorial(gb)*factorial(gr))
                    )
            HOM_MAP[beta] = terms


def read_samples(path):
    rows = {}
    with open(path, "r", encoding="ascii") as handle:
        for raw in handle:
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            n, d, *ps = [int(x) for x in line.split()]
            if d != 6*n//7:
                raise ValueError(f"wrong degree bound at n={n}")
            if len(ps) != d-1:
                raise ValueError(f"wrong sample count at n={n}")
            if any(p <= 0 for p in ps):
                raise ValueError(f"nonpositive sample numerator at n={n}")
            if any(ps[i] >= ps[i+1] for i in range(len(ps)-1)):
                raise ValueError(f"sample numerators are not increasing at n={n}")
            if n in rows:
                raise ValueError(f"duplicate sample row at n={n}")
            rows[n] = ps
    expected = set(range(3, 320))
    if set(rows) != expected:
        raise ValueError(
            "sample rows mismatch: "
            f"missing={sorted(expected-set(rows))[:8]}, "
            f"extra={sorted(set(rows)-expected)[:8]}"
        )
    return rows


def A_power(a, n):
    """Coefficient list of (1+z+...+z^(a-1))^n."""
    p = [1]
    for _ in range(n):
        q = [0] * (len(p)+a-1)
        for i, value in enumerate(p):
            for r in range(a):
                q[i+r] += value
        p = q
    return p


def T_coefficients(n):
    """T[a,j] = sum_m [z^(a*m-j)] (1+...+z^(a-1))^n t^m."""
    powers = {a: A_power(a, n) for a in range(1, 8)}
    result = {}
    for a in range(1, 8):
        for j in range(7):
            if a == 1:
                coeffs = [0] * (j+1)
                coeffs[j] = 1
            else:
                degree = (len(powers[a])-1+j)//a
                coeffs = [0] * (degree+1)
                for q in range(degree+1):
                    index = a*q-j
                    if 0 <= index < len(powers[a]):
                        coeffs[q] = powers[a][index]
            while len(coeffs) > 1 and coeffs[-1] == 0:
                coeffs.pop()
            result[(a, j)] = coeffs
    return result


def needed_T_pairs():
    pairs = set()
    for u in range(7):
        for v in range(4):
            if u+2*v <= 6:
                pairs.add((7-u-2*v, u+v))
            if u+2*v <= 3:
                pairs.add((4-u-2*v, u+v+1))
            for r in (4, 5, 6):
                if u+2*v <= 6-r:
                    pairs.add((7-r-u-2*v, u+v+1))
    return pairs


NEEDED_T = needed_T_pairs()


def evaluate_T_scaled(n, p, coeffs):
    """Return D^dmax*T(-p^7/D), D=DEN^7, dmax=max(floor(6n/7),6)."""
    dmax = max(6*n//7, 6)
    D = DEN**7
    Dpow = [1]
    for _ in range(dmax):
        Dpow.append(Dpow[-1]*D)
    minus_p7 = -(p**7)
    ppow = [1]
    for _ in range(dmax):
        ppow.append(ppow[-1]*minus_p7)
    values = {}
    for a, j in NEEDED_T:
        c = coeffs[(a, j)]
        if len(c)-1 > dmax:
            raise ValueError(f"T degree exceeds common denominator: n={n}, a={a}, j={j}")
        value = 0
        for q, coefficient in enumerate(c):
            if coefficient:
                value += coefficient * ppow[q] * Dpow[dmax-q]
        values[(a, j)] = value
    return values, D, dmax


def add_scaled_poly(dst, src, scale):
    for beta, coefficient in src.items():
        dst[beta] = dst.get(beta, 0) + scale*coefficient


def build_F_polynomials(values):
    """Power-basis F0,F1,F4,F5,F6 from the exact capacity-support reduction."""
    F0, F1 = {}, {}
    Fr = {4: {}, 5: {}, 6: {}}
    for u in range(7):
        for v in range(4):
            if u+2*v <= 6:
                a, j = 7-u-2*v, u+v
                add_scaled_poly(
                    F0, BINOM_AB[(u, v)], (-1)**(u+v)*values[(a, j)]
                )
            if u+2*v <= 3:
                a, j = 4-u-2*v, u+v+1
                add_scaled_poly(
                    F1, BINOM_AB[(u, v)], (-1)**(u+v+1)*values[(a, j)]
                )
            for r in (4, 5, 6):
                if u+2*v <= 6-r:
                    a, j = 7-r-u-2*v, u+v+1
                    add_scaled_poly(
                        Fr[r], BINOM_AB[(u, v)],
                        (-1)**(u+v+1)*values[(a, j)]
                    )
    return F0, F1, Fr


def homogenize(poly, rshift=0):
    """Homogenize an A,B polynomial (times R^rshift) to degree 6."""
    result = {alpha: 0 for alpha in ALPHAS}
    for (i, j), coefficient in poly.items():
        if not coefficient:
            continue
        beta = (i, j, rshift)
        for alpha, multiplier in HOM_MAP[beta].items():
            result[alpha] += coefficient*multiplier
    return result


def check_one_sample(n, ell, p, coeffs):
    values, D, dmax = evaluate_T_scaled(n, p, coeffs)
    F0, F1, Fr = build_F_polynomials(values)

    hom_F0 = homogenize(F0)
    hom_R_F1 = homogenize(F1, 1)
    hom_R = HOM_MAP[(0, 0, 1)]
    hom_R2 = HOM_MAP[(0, 0, 2)]

    # All polynomials are scaled by the same positive factor M*D^dmax.
    t2_scaled = M * p**14 * D**(dmax-2)
    desired_sign = 1 if ell % 2 == 0 else -1

    for r in (4, 5, 6, 7):
        hom_R_Fr = homogenize(Fr[r], 1) if r < 7 else {
            alpha: 0 for alpha in ALPHAS
        }

        # With R0=C+R and z=C/R0, H^(r) is the degree-2 Bernstein
        # combination of b0,b1,b2 in z.  The arrays below are 4*b_i
        # (except b0), homogenized to degree 6 in A,B,R0.
        b0 = {
            alpha: hom_F0[alpha] + hom_R_Fr[alpha]
            for alpha in ALPHAS
        }
        four_b1 = {
            alpha: (
                4*hom_F0[alpha] + 2*hom_R_F1[alpha]
                + 2*hom_R_Fr[alpha] - t2_scaled*hom_R.get(alpha, 0)
            )
            for alpha in ALPHAS
        }
        four_b2 = {
            alpha: (
                4*hom_F0[alpha] + 4*hom_R_F1[alpha]
                + 2*t2_scaled*(hom_R2.get(alpha, 0)-hom_R.get(alpha, 0))
            )
            for alpha in ALPHAS
        }

        for name, array in (("b0", b0), ("4b1", four_b1), ("4b2", four_b2)):
            for alpha in ALPHAS:
                if desired_sign*array[alpha] <= 0:
                    return False, (r, name, alpha, array[alpha])
    return True, None


def main():
    sample_path = (
        Path(sys.argv[1]) if len(sys.argv) > 1
        else Path(__file__).with_name("k7_bernstein_samples_1e10.txt")
    )
    samples = read_samples(sample_path)
    started = time.time()
    total_samples = 0
    total_sign_checks = 0

    for n in range(3, 320):
        coeffs = T_coefficients(n)
        for ell, p in enumerate(samples[n], 1):
            ok, detail = check_one_sample(n, ell, p, coeffs)
            if not ok:
                raise SystemExit(
                    f"FAIL n={n}, ell={ell}, p={p}, certificate={detail}"
                )
            total_samples += 1
            total_sign_checks += 4*3*len(ALPHAS)
        if n % 25 == 0 or n == 319:
            print(
                f"PASS n={n}; samples={len(samples[n])}; "
                f"cumulative_samples={total_samples}; "
                f"elapsed={time.time()-started:.1f}s",
                flush=True,
            )

    digest = hashlib.sha256(sample_path.read_bytes()).hexdigest()
    print(
        f"ALL PASS: n=3..319; samples={total_samples}; "
        f"strict Bernstein sign checks={total_sign_checks}; "
        f"sample_sha256={digest}; elapsed={time.time()-started:.1f}s"
    )


if __name__ == "__main__":
    main()
