"""Exact rational diagnostics for discounted comparable-header packing.

This tests finite instances; it is not a proof of the uniform cutoff/bound.
It uses abstract type counts (which need not be UD). The actual analytic
uniform constant may be much larger than the tested baseline split.
"""
from fractions import Fraction as F
from math import comb
from random import Random

P_MIN = F(3, 4)
EPS = F(1, 8)
ETA = P_MIN - F(2, 3)
LAMBDA = F(65, 64)
G = 1 + EPS / 4
GAMMA = ETA / 4
R = (F(2, 3) + ETA / 2) / (1 - F(2, 3) - ETA / 2)
TAU = 2 / R
H_POWER = 8  # alpha=1/8 for these finite tests (not uniform cutoff)


def length(t):
    return sum(t)


def le(t, u):
    return t[0] <= u[0] and t[1] <= u[1]


def before(t, u):
    # output keys are (a,b,serial)
    return le(t, u) and (sum(t[:2]) < sum(u[:2]) or
                         (t[:2] == u[:2] and t[2] < u[2]))


def floor_log2(x):
    assert x >= 1
    j = x.numerator.bit_length() - x.denominator.bit_length()
    return j if F(1 << j) <= x else j - 1


def width(x):
    # largest dyadic <= x**(1/H_POWER), entirely exact
    assert 0 < x <= 1
    k = max(0, (x.denominator.bit_length() - x.numerator.bit_length()) // H_POWER)
    while (x.numerator << (H_POWER * k)) < x.denominator:
        k += 1
    while k and (x.numerator << (H_POWER * (k - 1))) >= x.denominator:
        k -= 1
    assert (x.numerator << (H_POWER * k)) >= x.denominator
    assert k == 0 or (x.numerator << (H_POWER * (k - 1))) < x.denominator
    return F(1, 1 << k), k


def prepare(m):
    types = sorted(m, key=lambda t: (length(t), t))
    v = {t: comb(length(t), t[0]) for t in types}
    for t in types:
        assert 1 <= m[t] <= v[t] and P_MIN <= F(t[0], length(t)) <= 1-EPS
        for u in types:
            if le(t, u):
                assert F(v[u], v[t]) >= G ** (length(u)-length(t))
    M = {t: max(F(m[u]) / LAMBDA ** (length(u)-length(t))
                for u in types if le(t, u)) for t in types}
    C = 1 / (1 - 1/LAMBDA)**2
    assert sum(M.values()) <= C * sum(m.values())
    s = {t: min(floor_log2(M[t]/m[t]), int(GAMMA*length(t))) for t in types}
    return types, v, M, s


def attempt(m, prep, e0, h):
    types, v, M, s = prep
    keys, widths, exponent, mult = {}, {}, {}, {}
    for i, t in enumerate(types):
        a, b = t
        e = e0+s[t]
        if e > ETA*length(t)/2:
            return False
        key = (a-e, b+e, i)
        n = length(t)
        vnew = comb(n, a-e)
        mult[key] = m[t] << e
        assert mult[key] << (a-e) == m[t] << a
        assert mult[key] <= (1 << e0)*M[t]
        bound = F(m[t], v[t])*TAU**e
        assert F(mult[key], vnew) <= bound
        widths[key], exponent[key] = width(bound)
        keys[key] = t
    order = sorted(keys, key=lambda t: (sum(t[:2]), t[2]))
    starts = {}
    tags = {}
    for t in order:
        start = max((starts[u]+widths[u] for u in starts if before(u,t)), default=F(0))
        end = start+widths[t]
        if end > 1:
            return False
        starts[t] = start
        den = 1 << (exponent[t]+1)
        scaled = start*den
        i = -(-scaled.numerator//scaled.denominator)
        assert F(i,den) >= start and F(i+1,den) <= end
        tag = format(i, '0'+str(exponent[t]+1)+'b').replace('0','b').replace('1','a')
        for u, other in tags.items():
            if before(u,t) or before(t,u):
                assert not tag.startswith(other) and not other.startswith(tag)
        tags[t] = tag
        header = h+tag
        a, b, _ = t
        aleft, bleft = a-header.count('a'), b-header.count('b')
        if aleft < 0 or bleft < 0 or comb(aleft+bleft, aleft) < mult[t]:
            return False
    assert sum(mult.values()) <= (1<<e0) * sum(M.values())
    return True


def main():
    rng = Random(231209)
    passed = 0
    for trial in range(24):
        # Dense chains and mixed ranks; lengths intentionally large so
        # the finite diagnostic can use a sizeable baseline split.
        start = 10000+rng.randrange(2000)
        m = {}
        for j in range(12):
            n = start + j*rng.randrange(1,17)
            a = (4*n)//5+rng.randrange(-6,7)
            cap = comb(n,a)
            divisor = 1 << rng.randrange(0, 100 if trial%3 else 3)
            m[a,n-a] = max(1,cap//divisor)
        prep = prepare(m)
        for e0 in (8,16,32,64,128,256):
            if attempt(m,prep,e0,'aba'):
                passed += 1
                break
        else:
            raise AssertionError((trial,'diagnostic split too small'))
    # Exact overlap logic also covers different split groups having identical
    # output a,b counts; distinct serials then force disjoint tag intervals.
    assert before((8,5,0),(8,5,1)) and not before((8,5,1),(8,5,0))
    print(f'{passed} dense/mixed exact type-profile constructions PASS')


if __name__ == '__main__':
    main()
