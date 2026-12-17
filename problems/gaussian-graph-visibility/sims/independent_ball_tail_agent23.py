"""Independent checks for Gaussian ball-profile and rank-sensitive tail formulas.
Only Python's standard library is used; no author checker is imported.
"""
from math import acos, asin, atan2, cos, gamma, hypot, pi, sqrt, tan


def kappa(n):
    return pi ** (n / 2) / gamma(n / 2 + 1)


def disk_profile(z, y, u, radius):
    z = abs(z)
    m = hypot(y, u)
    if z >= m * radius:
        return 0.0
    if u > 0 and z <= u * radius:
        return (atan2(y, u) - y * z * z / (u * m * m * radius * radius)) / pi
    q = z / (m * radius)
    return (acos(q) - q * sqrt(max(0.0, 1.0 - q * q))) / pi


def disk_section_midpoint(z, y, u, radius, n=16384):
    step = 2.0 * radius / n
    total = 0.0
    for i in range(n):
        b = -radius + (i + 0.5) * step
        a = sqrt(max(0.0, radius * radius - b * b))
        total += max(0.0, a - abs(z + u * b) / y)
    return total * step / (pi * radius * radius)


def legendre_rule(n):
    xs, ws = [], []
    for i in range(1, n + 1):
        x = cos(pi * (i - 0.25) / (n + 0.5))
        for _ in range(30):
            p0, p1 = 1.0, x
            for k in range(2, n + 1):
                p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
            pn = p1 if n > 1 else x
            pnm1 = p0 if n > 1 else 1.0
            dp = n * (x * pn - pnm1) / (x * x - 1.0)
            dx = pn / dp
            x -= dx
            if abs(dx) < 2e-15:
                break
        p0, p1 = 1.0, x
        for k in range(2, n + 1):
            p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
        pn = p1 if n > 1 else x
        pnm1 = p0 if n > 1 else 1.0
        dp = n * (x * pn - pnm1) / (x * x - 1.0)
        xs.append(x)
        ws.append(2.0 / ((1.0 - x * x) * dp * dp))
    order = sorted(range(n), key=lambda j: xs[j])
    return [xs[j] for j in order], [ws[j] for j in order]


def integrate_gl(fn, lo, hi, rule):
    xs, ws = rule
    mid, half = (lo + hi) / 2.0, (hi - lo) / 2.0
    return half * sum(w * fn(mid + half * x) for x, w in zip(xs, ws))


def J_m(m, q):
    if q >= 1.0:
        return 0.0
    q = max(0.0, q)
    if m == 0:
        return 1.0 - q
    if m == 1:
        return 0.5 * (acos(q) - q * sqrt(max(0.0, 1.0 - q * q)))
    if m == 2:
        return 2.0 / 3.0 - q + q ** 3 / 3.0
    raise ValueError("only n=2,3,4 are used")


def ball_profile_quad(n, z, y, u, radius, rule):
    c = kappa(n - 2) / kappa(n)
    a, v = z / (y * radius), u / y
    disc = sqrt(max(0.0, 1.0 + v * v - a * a))
    lo = max(-1.0, (-a * v - disc) / (1.0 + v * v))
    hi = min(1.0, (-a * v + disc) / (1.0 + v * v))
    if hi <= lo:
        return 0.0

    def outer(b):
        width = sqrt(max(0.0, 1.0 - b * b))
        q = abs(a + v * b) / width
        return width ** (n - 1) * J_m(n - 2, q)

    cuts = [lo, hi]
    if v > 0.0:
        zero = -a / v
        if lo < zero < hi:
            cuts.append(zero)
    cuts.sort()
    return c * sum(integrate_gl(outer, left, right, rule)
                   for left, right in zip(cuts, cuts[1:]))


def H_coordinate(m, q):
    if q <= 0.0:
        return 1.0 - H_coordinate(m, -q)
    if q >= 1.0:
        return 1.0
    if m == 1:
        return 0.5 * (1.0 + q)
    if m == 2:
        return 0.5 + (asin(q) + q * sqrt(1.0 - q * q)) / pi
    if m == 3:
        return 0.5 + 0.75 * (q - q ** 3 / 3.0)
    raise ValueError("only m=1,2,3 are used")


def f_coordinate(n, z, y, u, radius):
    m = hypot(y, u)
    q = z / (radius * m)
    return kappa(n - 1) / (kappa(n) * radius * m) * (1.0 - q * q) ** ((n - 1) / 2)


def profile_derivative(n, z, y, u, radius):
    m = hypot(y, u)
    arg = y * z / (u * sqrt(radius * radius * m * m - z * z))
    return -f_coordinate(n, z, y, u, radius) * (2.0 * H_coordinate(n - 1, arg) - 1.0)


def cap_tail(n, q, rule):
    return kappa(n - 1) / kappa(n) * integrate_gl(
        lambda x: (1.0 - x * x) ** ((n - 1) / 2), q, 1.0, rule
    )


def simpson(fn, lo, hi, n):
    assert n % 2 == 0
    h = (hi - lo) / n
    total = fn(lo) + fn(hi)
    total += 4.0 * sum(fn(lo + i * h) for i in range(1, n, 2))
    total += 2.0 * sum(fn(lo + i * h) for i in range(2, n, 2))
    return total * h / 3.0


# Disk section formula, both branches, their join, and strict radial decrease.
params = [(1.0, 0.0, 1.0), (1.0, 0.1, 2.0), (1.0, 1.0, 1.0),
          (2.0, 1.0, 0.7), (0.1, 2.0, 1.0), (3.0, 0.5, 4.0)]
section_checks = 0
for y, u, radius in params:
    m = hypot(y, u)
    zs = sorted(set([0.0, 0.07 * m * radius, 0.31 * m * radius,
                     0.71 * m * radius, 0.93 * m * radius,
                     min(u * radius, 0.93 * m * radius),
                     u * radius, m * radius * 0.999]))
    for z in zs:
        exact = disk_profile(z, y, u, radius)
        direct = disk_section_midpoint(z, y, u, radius)
        assert abs(exact - direct) < 2.5e-5, (y, u, radius, z, exact, direct)
        section_checks += 1
    grid = [m * radius * i / 80 for i in range(81)]
    vals = [disk_profile(z, y, u, radius) for z in grid]
    assert all(vals[i] > vals[i + 1] for i in range(1, 79))
    if u > 0:
        at_join = disk_profile(u * radius, y, u, radius)
        q = u / m
        cap = (acos(q) - q * sqrt(1.0 - q * q)) / pi
        assert abs(at_join - cap) < 2e-14
        level = 0.5 * (disk_profile(0.0, y, u, radius) + at_join)
        z = radius * m * sqrt((u / y) * (atan2(y, u) - pi * level))
        assert abs(disk_profile(z, y, u, radius) - level) < 2e-13
print("PASS disk profile: direct sections", section_checks, "cases; strict decrease; join and inverse")


# Direct n-ball section integration independently checks the conditional derivative.
rule = legendre_rule(384)
for n in (2, 3, 4):
    y, u, radius = 1.3, 0.7, 1.4
    m = hypot(y, u)
    z, h = 0.23 * m * radius, 2e-4 * m * radius
    numeric = (ball_profile_quad(n, z + h, y, u, radius, rule)
               - ball_profile_quad(n, z - h, y, u, radius, rule)) / (2.0 * h)
    analytic = profile_derivative(n, z, y, u, radius)
    assert abs(numeric - analytic) < 1.2e-4, (n, numeric, analytic)
    f0 = ball_profile_quad(n, 0.0, y, u, radius, rule)
    assert abs(f0 - atan2(y, u) / pi) < 2e-6, (n, f0)
print("PASS general ball profile derivative and angular maximum for n=2,3,4")


# N_2 and the exact norm-ball volume V_{2,1}.
def norm2(h, t):
    if abs(h) >= abs(t):
        return 2.0 * abs(h) / pi
    return (h * h + t * t) / (pi * abs(t))


for h, t in [(0.2, 0.1), (0.1, 0.2), (1.2, 0.7), (0.7, 1.2), (0.0, 0.0)]:
    direct = simpson(lambda b: abs(h + t * b) / pi, -1.0, 1.0, 20000)
    assert abs(norm2(h, t) - direct) < 2e-9

v_exact = pi * pi * (4.0 + pi) / 4.0
v_integral = 4.0 * (pi * pi / 4.0 + simpson(
    lambda th: (pi * pi / 4.0) * cos(th) ** 2, 0.0, pi / 2, 20000))
assert abs(v_exact - v_integral) < 2e-9
print("PASS N_2 formula and V_2,1 =", format(v_exact, ".15f"))


# Rank-zero singular case: cap-tail inversion has the same first-order coefficient.
for n in (2, 3, 4):
    v0 = 2.0 * kappa(n) / kappa(n - 1)
    d = 2e-5
    lo, hi = 0.0, 1.0
    for _ in range(65):
        mid = (lo + hi) / 2.0
        if cap_tail(n, mid, rule) > 0.5 - d:
            lo = mid
        else:
            hi = mid
    q = (lo + hi) / 2.0
    limit = kappa(n) / kappa(n - 1)
    assert abs(q / d - limit) / limit < 1.5e-3, (n, q / d, limit)
    assert abs(v0 - 2.0 * limit) < 1e-14
print("PASS singular r=0 cap asymptotic in dimensions 2,3,4")


# If c has a nonzero component normal to the residual range, there is a hard gap.
dist = 0.25
fmax = atan2(1.0, dist) / pi
gap = 0.5 - fmax
assert gap > 0.0
for d in (gap / 4.0, gap / 2.0, gap * 0.9):
    assert fmax < 0.5 - d
print("PASS hard-gap bound: gap =", format(gap, ".12f"))


# Exact scaled tail integral for independent Gaussian Y,G (rank one) converges to V_2,1.
def h_boundary(t, d):
    t = abs(t)
    tmax = tan(pi * d) / d
    if t >= tmax:
        return 0.0
    target = 0.5 - d
    lo, hi = 0.0, hypot(1.0, d * t) / d
    for _ in range(55):
        mid = (lo + hi) / 2.0
        if disk_profile(d * mid, 1.0, d * t, 1.0) > target:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2.0


def scaled_rank_one_area(d, tau=1.0, eta=1.0, n=512):
    tmax = tan(pi * d) / d
    weight = lambda t: (1.0 + (d * tau * t / eta) ** 2) ** (-1.5)
    return 4.0 * simpson(lambda t: h_boundary(t, d) * weight(t), 0.0, tmax, n)


for d in (0.02, 0.01):
    area = scaled_rank_one_area(d)
    assert abs(area - v_exact) / v_exact < 0.012, (d, area, v_exact)
    print("rank-one scaled area d=", d, "ratio=", format(area / v_exact, ".9f"))
print("PASS rank-one d^2 tail scaling and disk norm-volume coefficient")
