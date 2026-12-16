"""Independent exact-rational checks for Agent102's bicone theorem.

Part I checks piecewise-polynomial hinge comparisons exactly.
Part II brackets roots exactly for Pythagorean side slopes, where s_A,s_B
are rational. Finite tests are not a proof of the continuum theorem.
"""
from fractions import Fraction as F
from math import gcd
from random import Random


def positive_part_integral(C: F, D: F, m: int) -> F:
    """Integrate r^(m-1) * max(C*r + D, 0) on [0,1] exactly."""
    points = [F(0), F(1)]
    if C:
        root = -D / C
        if 0 < root < 1:
            points.insert(1, root)
    total = F(0)
    for left, right in zip(points, points[1:]):
        if C * (left + right) / 2 + D > 0:
            total += C * (right ** (m + 1) - left ** (m + 1)) / (m + 1)
            total += D * (right ** m - left ** m) / m
    return total


def phi_integral(p: F, b: F, alpha: F, beta: F, m: int) -> F:
    """Integrate r^m * [(p*x+b)_+ +(p*x-b)_+] with x=alpha+beta/r."""
    return (positive_part_integral(p * alpha + b, p * beta, m)
            + positive_part_integral(p * alpha - b, p * beta, m))


def hinge_comparison(A: F, B: F, k: F, p: F, b: F, m: int) -> bool:
    IL = phi_integral(p, b, A, -(A + k), m)
    IR = phi_integral(p, b, -B, B - k, m)
    if IL + IR == 0:
        return True
    ILp = phi_integral(F(1), F(0), A, -(A + k), m)
    IRp = phi_integral(F(1), F(0), -B, B - k, m)
    ILn = phi_integral(F(-1), F(0), A, -(A + k), m)
    IRn = phi_integral(F(-1), F(0), -B, B - k, m)
    if -A <= k <= B:
        right_favored = ((B-k)**2 * (A*A+1) >= (A+k)**2 * (B*B+1))
        if right_favored:
            return IL * IRp >= IR * ILp
        return IL * IRn <= ILn * IR
    if k < -A:
        return IL * IRp >= IR * ILp
    return hinge_comparison(B, A, -k, -p, b, m)


def I(j: int, u: F) -> F:
    return F(1, j + 2) - u / (j + 1) + u ** (j + 2) / ((j + 1) * (j + 2))


def axial_values(A: F, B: F, sA: F, sB: F, m: int, u: F):
    N = (A*A*I(m, u) + B*(A*(1-u)/(m+1) + B/F((m+1)*(m+2)))) / m
    D = sA*A*A*I(m-1, u) + sB*B*(A*(1-u)/m + B/F(m*(m+1)))
    M = A*(1-u**(m+1)) + B
    S = (m+1)*(A*sA*(1-u**m) + B*sB)
    return N, D, M, S


def stationarity(A: F, B: F, sA: F, sB: F, m: int, u: F) -> F:
    N, D, M, S = axial_values(A, B, sA, sB, m, u)
    return N*S - D*M


def pythagorean_slope(rng: Random):
    """Return rational A and s_A with s_A^2=1+A^-2."""
    while True:
        a, b = rng.randint(2, 30), rng.randint(1, 29)
        if a <= b or gcd(a, b) != 1 or (a-b) % 2 == 0:
            continue
        p, q, r = a*a-b*b, 2*a*b, a*a+b*b
        return F(q, p), F(r, q)


rng = Random(102)
counts = {"interior-right": 0, "interior-left": 0,
          "exterior-left": 0, "exterior-right": 0}
for m in range(1, 8):
    for _ in range(1000):
        A = F(rng.randint(1, 50), rng.randint(1, 10))
        B = F(rng.randint(1, 50), rng.randint(1, 10))
        region = rng.randrange(3)
        if region == 0:
            k = F(rng.randint(-100, 100), 100) * (A + B) / 2
        elif region == 1:
            k = -A - F(rng.randint(1, 100), 100)
        else:
            k = B + F(rng.randint(1, 100), 100)
        p = F(rng.choice((-1, 1)) * rng.randint(1, 50), rng.randint(1, 10))
        b = F(rng.randint(0, 50), rng.randint(1, 10))
        if -A <= k <= B:
            right_favored = ((B-k)**2 * (A*A+1) >= (A+k)**2 * (B*B+1))
            counts["interior-right" if right_favored else "interior-left"] += 1
        elif k < -A:
            counts["exterior-left"] += 1
        else:
            counts["exterior-right"] += 1
        if not hinge_comparison(A, B, k, p, b, m):
            raise AssertionError(("hinge", m, A, B, k, p, b))

root_rng = Random(102)
root_count = 0
attempts = 0
while root_count < 120 and attempts < 10000:
    attempts += 1
    A, sA = pythagorean_slope(root_rng)
    B, sB = pythagorean_slope(root_rng)
    m = root_rng.randint(1, 8)
    phase = (A-B)*(A*A+B*B+2*(m+1)*A*B-m*(m+2))
    if phase <= 0:
        continue
    if not (stationarity(A, B, sA, sB, m, F(0)) > 0
            and stationarity(A, B, sA, sB, m, F(1)) < 0):
        raise AssertionError(("endpoints", m, A, B))
    lo, hi = F(0), F(1)
    for _ in range(100):
        mid = (lo + hi) / 2
        if stationarity(A, B, sA, sB, m, mid) > 0:
            lo = mid
        else:
            hi = mid
    if not (stationarity(A, B, sA, sB, m, lo) > 0
            and stationarity(A, B, sA, sB, m, hi) < 0):
        raise AssertionError(("bracket", m, A, B, lo, hi))
    Nhi, _, _, _ = axial_values(A, B, sA, sB, m, hi)
    _, Dlo, _, _ = axial_values(A, B, sA, sB, m, lo)
    _, _, Mhi, _ = axial_values(A, B, sA, sB, m, hi)
    _, _, _, Slo = axial_values(A, B, sA, sB, m, lo)
    if not (hi < m*sA*Nhi/Dlo and Mhi/Slo > hi/(m*sA)):
        raise AssertionError(("low-side-cap", m, A, B, lo, hi))
    root_count += 1

if root_count != 120:
    raise AssertionError(("insufficient-root-cases", root_count, attempts))
print("PASS: 7,000 exact-rational weighted hinge comparisons; seed=102; m=1..7")
print("branch counts:", counts)
print(f"PASS: {root_count} exact-rational 100-bisection root brackets with Pythagorean slopes")
