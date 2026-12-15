"""Exact endpoint-Mobius coefficient, ratio, and derivative-cone checks.
Requires sympy==1.14.0. All decisive comparisons are rational.
"""
from fractions import Fraction as Q
from itertools import product, permutations
from math import factorial
import sympy as sp

def rising(x, n):
    return sp.prod(x + j for j in range(n))

def falling(x, n):
    return sp.prod(x - j for j in range(n))

def det4(M):
    return sum((-1)**sum(p[i] > p[j] for i in range(4) for j in range(i+1, 4)) *
               sp.prod(M[i][p[i]] for i in range(4)) for p in permutations(range(4)))

def cleared(d, m):
    u = sp.Symbol("u")
    x = sp.Poly(u + m, u, domain=sp.QQ)
    U = x - m
    X, Z = falling(U, d), falling(U, 2*d)
    Yd, WoverY = rising(U + 1, d), rising(U + d + 1, d)
    mid, bot = rising(m + 1, d + 1), rising(m - d, d + 1)
    hi, lo = rising(m + 1, 2*d + 3), rising(m - 2*d - 2, 2*d + 3)
    p = X * (x + 1).mul_ground(sp.Rational(1, mid))
    pc = p * (x + 2).mul_ground(sp.Rational(1, m + d + 2))
    z = Z * rising(x + 1, 3).mul_ground(sp.Rational(1, hi))
    r1, r2 = x * Yd, (x - 1) * x * Yd
    r3 = rising(x - 2, 3) * Yd * WoverY
    a = (x + 1).mul_ground(sp.Rational(1, m + 1))
    M = [[sp.Poly(1, u, domain=sp.QQ), p, pc, z],
         [sp.Poly(bot, u, domain=sp.QQ), r1, r1*a, r1*pc],
         [sp.Poly(bot*(m-d-1), u, domain=sp.QQ), m*(x-1)*Yd, r2, r2*p],
         [sp.Poly(lo, u, domain=sp.QQ), bot*(m-d-1)*(x-2)*WoverY,
          bot*(x-2)*(x-1)*WoverY, r3]]
    return det4(M), r1*r2*r3

def mul_linear(coeffs, a, b):
    out = [Q(0)] * (len(coeffs) + 1)
    for k, x in enumerate(coeffs):
        out[k] += a * x
        out[k + 1] += b * x
    return out

def endpoint_coefficients(C, shifts):
    coeffs = [Q(1)]
    for s in shifts:
        assert 0 <= s <= C
        coeffs = mul_linear(coeffs, Q(C + 1 - s), Q(C - s))
    return coeffs

def endpoint_coefficients_by_subsets(C, shifts):
    # Independent coefficient formula: choose the z-term positions.
    from itertools import combinations
    n = len(shifts)
    out = []
    for k in range(n + 1):
        total = Q(0)
        for selected_tuple in combinations(range(n), k):
            selected = set(selected_tuple)
            term = Q(1)
            for i, s in enumerate(shifts):
                term *= (C - s) if i in selected else (C + 1 - s)
            total += term
        out.append(total)
    return out

def check_word_identity():
    cases = 0
    for C in range(1, 5):
        for n in (2, 4, 6):
            for shifts in product(range(C + 1), repeat=n):
                coeffs = endpoint_coefficients(C, shifts)
                assert coeffs == endpoint_coefficients_by_subsets(C, shifts)
                assert all(x >= 0 for x in coeffs)
                for z in (Q(0), Q(1, 3), Q(2), Q(7, 5)):
                    lhs = (1 + z) ** n
                    for s in shifts:
                        lhs *= Q(s - C - 1) + z / (1 + z)
                    rhs = sum(x * z**k for k, x in enumerate(coeffs))
                    assert lhs == rhs
                cases += 1
    print(f"endpoint Mobius word identity and nonnegative coefficients: PASS ({cases} words)")

def log_derivative_hierarchy(d, m, at, max_order):
    u = sp.Symbol("u")
    P, R = cleared(d, m)
    v = sp.Rational(at.numerator, at.denominator)
    pv = P.eval(v)
    assert pv != 0 and R.eval(v) != 0
    qP = [sp.Integer(1)] + [sp.diff(P.as_expr(), u, k).subs(u, v) / pv
                             for k in range(1, min(P.degree(), max_order) + 1)]
    qP += [sp.Integer(0)] * (max_order + 1 - len(qP))
    logP = []
    for k in range(1, max_order + 1):
        value = qP[k]
        for j in range(1, k):
            value -= sp.binomial(k - 1, j - 1) * logP[j - 1] * qP[k - j]
        logP.append(value)
    roots = [(m, 2), (m - 1, 1), (m - 2, 1), (m - 3, 1), (m - 4, 1)]
    roots += [(j, 3) for j in range(1, d + 1)]
    roots += [(j, 1) for j in range(d + 1, 2 * d + 1)]
    logR = [(-1)**(k - 1) * factorial(k - 1) *
            sum(mult / (v + root)**k for root, mult in roots)
            for k in range(1, max_order + 1)]
    logCentral4 = [4 * (-1)**(k - 1) * factorial(k - 1) *
                   sum(1 / (v + h)**k for h in range(1, m + 1))
                   for k in range(1, max_order + 1)]
    logOmega = [logCentral4[k - 1] + logP[k - 1] - logR[k - 1]
                for k in range(1, max_order + 1)]
    derivatives = [sp.Integer(1)]
    for r in range(1, max_order + 1):
        derivatives.append(sum(sp.binomial(r - 1, k - 1) * logOmega[k - 1] *
                               derivatives[r - k] for k in range(1, r + 1)))
    return derivatives

def poly_mul_int(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    out[i + j] += x * y
    return out


def endpoint_transform_of_determinant(d, m, C):
    """Exact coefficients of (1+z)^(4m) Omega(-C-1+z/(1+z))."""
    q = (2*d, d, d, 0)
    matrix = []
    for i in range(4):
        row = []
        for j in range(4):
            lo, hi = i-j, m+q[i]-q[j]-1
            p = [1]
            for k in range(lo, hi+1):
                p = poly_mul_int(p, [k-C-1, k-C])
            row.append((p, factorial(hi-lo+1)))
        matrix.append(row)
    degree = 4*m
    out = [Q(0)] * (degree+1)
    for perm in permutations(range(4)):
        inversions = sum(perm[i] > perm[j] for i in range(4) for j in range(i+1, 4))
        p, den = [1], 1
        for i, j in enumerate(perm):
            entry, entry_den = matrix[i][j]
            p = poly_mul_int(p, entry)
            den *= entry_den
        sign = -1 if inversions % 2 else 1
        for k, value in enumerate(p):
            out[k] += Q(sign*value, den)
    assert len(out) == degree + 1
    return out


def endpoint_trace_formula(d, m):
    """Exact Omega'/Omega at t=-m-1 from the full endpoint matrix trace."""
    from math import comb
    a = m + 1
    b = (-1)**(d+1) * comb(m, d+1)
    c = (-1)**(d+2) * comb(m-1, d+1)
    g = -m
    h = -(m+2)
    e = -comb(m-2, 2*d+1)
    A1 = Q(factorial(m+2)*factorial(d-2), factorial(m+d+1))
    A2 = Q(factorial(m+3)*factorial(d-2), factorial(m+d+2))
    A3 = Q(factorial(m+4)*factorial(2*d-2), factorial(m+2*d+3))
    H = lambda n: sum((Q(1, j) for j in range(1, n+1)), Q(0))
    h0 = 1 - H(m+1)
    rg = 1 - H(m)
    rh = 1 - H(m+2)
    return (2*(a*a+1)*h0
            + 2*A1*(-b + Q(c*h, a))
            + 2*A2*(c - Q(b*g, a))
            + A3/(a*a)*(-e + 2*a*b*c - b*b*g - c*c*h)
            - g*h*(rg+rh))


def direct_endpoint_trace(d, m):
    """Independent trace(M^-1 M') from the literal four-row product matrix."""
    t0 = -m - 1
    shifts = (2*d, d, d, 0)
    matrix = []
    derivative = []
    for i in range(4):
        row = []
        drow = []
        for j in range(4):
            lo = i - j
            hi = m + shifts[i] - shifts[j] - 1
            factors = [t0 + k for k in range(lo, hi + 1)]
            denominator = factorial(hi - lo + 1)
            value = sp.prod(factors) / denominator
            deriv = sum((sp.prod(factors[:r] + factors[r+1:])
                         for r in range(len(factors))), sp.Integer(0)) / denominator
            row.append(value)
            drow.append(deriv)
        matrix.append(row)
        derivative.append(drow)
    M = sp.Matrix(matrix)
    Mp = sp.Matrix(derivative)
    return sp.factor((M.inv() * Mp).trace())


def check_endpoint_trace_formula():
    cases = ((2, 8), (3, 12), (4, 20), (5, 30), (6, 45), (9, 145))
    for d, m in cases:
        closed = endpoint_trace_formula(d, m)
        exact = direct_endpoint_trace(d, m)
        assert sp.Rational(closed.numerator, closed.denominator) == exact, (d, m)
    print("Closed endpoint trace versus literal determinant derivative: PASS (6 parameter pairs)")


def check_trace_finite_bridges():
    expected = {
        (18, 80): Q(109237140558150493891273, 24382381210470559218000),
        (18, 81): Q(177401539234779442391007, 39702009289123080764000),
        (18, 82): Q(152987500393221991837, 34400591837142840000),
        (18, 83): Q(219283758712922074581, 49428824670123132000),
        (18, 84): Q(118254701234214105287, 26682236101043820000),
        (18, 85): Q(192827441177919331, 43588700122621000),
        (19, 80): Q(1172314944870041197799, 241995153006082837415),
        (19, 81): Q(1911835708943010071441, 483772611848030256948),
        (19, 82): Q(883721540219410030317, 230731599236203652296),
        (19, 83): Q(238882351991010927411, 57682899559343673052),
        (19, 84): Q(119041222033114090117, 39748888770634452300),
        (19, 85): Q(99387700209173410531, 21812354400655000000),
        (20, 81): Q(1678334032822161802211310639821269879962348547063031,
                   2419951530060828374159957914621697702909833139495400),
        (20, 82): Q(1625593662952730004643862492670003341682012005754653,
                   483772611848030256948911074239458959543414648597200),
        (20, 83): Q(747868183443791640775506864119572781925408740586659,
                   115365799418682745113699608065413146147868719690400),
        (20, 84): Q(201180170478652438052464037888349955151490448454177161,
                   19874444385326726156487580234931714983117456550010000),
    }
    for (d, m), target in expected.items():
        trace = endpoint_trace_formula(d, m)
        assert sp.Rational(trace.numerator, trace.denominator) == direct_endpoint_trace(d, m), (d, m)
        margin = trace + Q(4*m, m+1)
        assert margin == target, (d, m, margin, target)
        assert margin > 0, (d, m, margin)
    print("Exact finite endpoint bridges: PASS (16 cases for d=18,19,20)")

def check_endpoint_coefficient_ratio():
    d, m, N = 9, 145, 580
    bad_by_cap = {}
    coeffs_by_cap = {}
    for C in (146, 147):
        coeffs = endpoint_transform_of_determinant(d, m, C)
        coeffs_by_cap[C] = coeffs
        rho = Q(C, C+1)
        bad = [k for k in range(N)
               if (k+1)*coeffs[k+1] > (N-k)*rho*coeffs[k]]
        bad_by_cap[C] = bad
    assert bad_by_cap[146] == list(range(547, 580))
    assert bad_by_cap[147] == []
    assert coeffs_by_cap[146][N] == Q((m+1)**2)
    boundary_margins = {}
    for C in (146, 147):
        reversed_coeffs = list(reversed(coeffs_by_cap[C]))
        a0 = reversed_coeffs[0]
        a1 = reversed_coeffs[1] - N*reversed_coeffs[0]
        a2 = (reversed_coeffs[2] - (N-1)*reversed_coeffs[1]
              + Q(N*(N-1), 2)*reversed_coeffs[0])
        boundary_margins[C] = (
            a1 - Q(N, C)*a0,
            2*a2 - Q(N*(N-1), C**2)*a0)
    assert boundary_margins[146][0] == Q(
        -17430954701167495041317402167210016280344126569463777807161532851062911,
        1824631729882801141417066490633763047693977681650686739570893007000)
    assert boundary_margins[146][1] == Q(
        -6777896307332184895791312514792024400918398925895263515453793596112921788268257976946222973528652635000253771416228861400280683854819788599,
        12308100976466505463488553947966916006995316753234604811865792380303278208676272442112303733881233525542321195971416416542441712000000)
    assert all(x >= 0 for x in boundary_margins[147])
    endpoint_a0 = list(reversed(coeffs_by_cap[146]))[0]
    endpoint_a1 = list(reversed(coeffs_by_cap[146]))[1] - N*endpoint_a0
    assert endpoint_trace_formula(d, m) == -endpoint_a1/endpoint_a0
    margin = 580*coeffs_by_cap[146][580] - Q(146, 147)*coeffs_by_cap[146][579]
    assert margin == Q(
        1272459693185227138016170358206331188465121239570855779922791898127592503,
        134110432146385883894154387061581584005507359601325475358460636014500)
    for C in (146, 147):
        alpha = endpoint_basis_coefficients_from_transform(coeffs_by_cap[C], C)
        negative = [j for j, value in enumerate(alpha) if value < 0]
        zero = [j for j, value in enumerate(alpha) if value == 0]
        print(f"endpoint-basis cone test at C={C}: {len(negative)} negative coefficients, "
              f"{len(zero)} zero coefficients; negative indices={negative[:20]}")
        if C == 146:
            assert negative == [1, 2] and zero == [580]
        if C == 147:
            assert negative == [] and zero == [580]
    print("endpoint coefficient-ratio cone: cap146 violates exactly k=547..579; exact k=579 margin and boundary r=1,2 failures verified; cap147 passes all k")

def endpoint_basis_coefficients_from_transform(coeffs, C):
    """Recover alpha_j in Omega=sum alpha_j*t^(N-j)*(t+C)^j exactly."""
    from math import comb, lcm
    N = len(coeffs) - 1
    assert C > 0
    # Clear one common denominator first. If B(z)=(-1)^N sum alpha_j
    # (C+1+Cz)^(N-j), then C^N*alpha_j has this integer numerator.
    denominator = 1
    for value in coeffs:
        denominator = lcm(denominator, value.denominator)
    integers = [value.numerator * (denominator // value.denominator)
                for value in coeffs]
    transformed = []
    for ell in range(N + 1):
        value = sum((integers[k] * comb(k, ell) * (-(C + 1))**(k - ell)
                     * C**(N - k) for k in range(ell, N + 1)), 0)
        transformed.append(value)
    common_denominator = denominator * C**N
    return [Q(((-1)**N) * transformed[N - j], common_denominator)
            for j in range(N + 1)]


def check_derivative_cone():
    d, m, N = 9, 145, 580
    u = Q(21, 20)
    vals = log_derivative_hierarchy(d, m, u, 10)
    lower = sp.Rational(N, 1) / (sp.Rational(u.numerator, u.denominator) + m)
    assert vals[1] < lower
    print("cap 146 excluded by the r=1 member of the exact cone hierarchy: PASS")
    u = Q(41, 20)
    vals = log_derivative_hierarchy(d, m, u, 10)
    x = sp.Rational(u.numerator, u.denominator)
    for r in range(1, 11):
        falling_n = sp.prod(N - j for j in range(r))
        lo = falling_n / (x + m) ** r
        hi = falling_n / (x + m - 147) ** r
        assert lo <= vals[r] <= hi, ("absolute", r)
    for r in range(0, 10):
        lo = sp.Rational(N - r, 1) / (x + m)
        hi = sp.Rational(N - r, 1) / (x + m - 147)
        ratio = vals[r + 1] / vals[r]
        assert lo <= ratio <= hi, ("successive", r)
    print("cap 147 exact derivative and successive-derivative envelopes r<=10: PASS")

if __name__ == "__main__":
    check_word_identity()
    check_endpoint_trace_formula()
    check_trace_finite_bridges()
    check_endpoint_coefficient_ratio()
    check_derivative_cone()
