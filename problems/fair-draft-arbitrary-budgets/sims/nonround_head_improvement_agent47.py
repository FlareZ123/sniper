#!/usr/bin/env python3
"""Exact certificate for the new rational P3 upper bound 10/sqrt(351)."""
from fractions import Fraction as F
from itertools import product

A, B, C = 0, 1, 2
ARCS = ((B, A), (A, B), (B, C), (C, B))


def direct_contributions(word, h, boundaries):
    """Independent forward-walk/backward-maximum evaluation, split by blocks."""
    length = len(word)
    result = [[0] * 4 for _ in range(len(boundaries) - 1)]
    for arc, (observer, target) in enumerate(ARCS):
        retained = max(0, word.count(target) - h)
        target_seen = height = 0
        walk = []
        for owner in word:
            if owner == observer:
                height -= 1
            elif owner == target:
                target_seen += 1
                if target_seen <= retained:
                    height += 1
            walk.append(height)
        suffix = walk[-1] if walk else 0
        block = len(boundaries) - 2
        for t in range(length - 1, -1, -1):
            while t < boundaries[block]:
                block -= 1
            suffix = max(suffix, walk[t])
            result[block][arc] += walk[t] if word[t] in (observer, target) else suffix
    return result


def exact_formulas(h, R, a, u, T):
    head = [a*a - 2*a*R + 2*R - a,
            -a*a + 3*a*R - R + a,
            F(3*R*R - 2*a*R + a*a + R - a, 2),
            -R*R + R]
    core = [2*T - 1, -T, -T, 2*T]
    tail = [-F(7*h*h + h, 2) - 3*h*u - u,
            -u*u - F((h-u)*(h-u+1), 2),
            -h*h - u,
            -4*h*h + 2*h*u - h + 2*u]
    assert all(v.denominator == 1 if isinstance(v, F) else True for row in (head,core,tail) for v in row)
    return [head, core, tail]


def formula_tests():
    count = 0
    for h in range(1, 9):
        for R in range(2, 10):
            for a, u, T in product(range(1, R), range(h+1), (1, 2, 5)):
                head = (C,)*R + (B,)*a + (A,B)*(R-a) + (A,)*a
                core = (A,B,C)*T
                tail = (A,)*u + (B,C)*u + (B,)*h + (C,)*(2*h) + (A,)*(h-u)
                word = head + core + tail
                direct = direct_contributions(word, h, (0,len(head),len(head)+len(core),len(word)))
                assert direct == exact_formulas(h,R,a,u,T), (h,R,a,u,T,direct,exact_formulas(h,R,a,u,T))
                count += 1
    return count


def rational_certificate():
    c, rho, alpha, x = F(351,100), F(37,19), F(31,80), F(77,200)
    r = rho*rho
    head = [r*(alpha*alpha-2*alpha), r*(3*alpha-alpha*alpha),
            r*(F(3,2)-alpha+alpha*alpha/2), -r]
    core = [2*c, -c, -c, 2*c]
    capacities = [F(7,2)+3*x, F(1,2)-x+F(3,2)*x*x, F(1), 4-2*x]
    slacks = [v-p-q for v,p,q in zip(capacities,head,core)]
    expected = [F(2107,462080),F(25181,3040000),F(29639,4620800),F(81,36100)]
    assert slacks == expected and min(slacks)>0
    assert F(100,351) < F(2,7)
    return [str(v) for v in slacks]


def explicit_polynomials(k):
    return [-263375*k*k+17139*k-1,
            -478439*k*k-11402*k,
            F(-740975*k*k+3213*k,2),
            -129600*k*k+13052*k]


def infinite_family_certificate():
    # Each formula is quadratic; three exact values establish equality of
    # the coefficients, separately from the sign proof below.
    for k in (0,1,2):
        h,R,a,u,T = 7600*k,14800*k,5735*k,2926*k,202737600*k*k
        got = [sum(v) for v in zip(*exact_formulas(h,R,a,u,T))]
        assert got == explicit_polynomials(k)
    # For every k>=1, k^2>=k. The following exact comparisons certify all
    # four polynomial signs universally, not just at the tested values.
    assert 263375 > 17139
    assert 478439 > 0 and 11402 > 0
    assert 740975 > 3213
    assert 129600 > 13052
    for k in (1,2,7,100,10**9):
        assert max(explicit_polynomials(k))<0
    return [str(v) for v in explicit_polynomials(1)]


def rounded_lengths():
    """Exact arithmetic witnesses for the all-length rounding rule."""
    import math
    c, rho, alpha, x = F(351,100), F(37,19), F(31,80), F(77,200)
    count=0
    for target in (10**12,10**13,10**14):
        for remainder in range(3):
            m=target+remainder
            h=math.isqrt((100*m)//1053)
            while 1053*h*h < 100*m:
                h+=1
            R=(37*h)//19
            a=(31*R)//80
            u=(77*h)//200
            T=(m-3*R-4*h-2*u)//3
            assert 0<a<R and 0<=u<=h and T>=1
            base_length=3*R+3*T+4*h+2*u
            assert 0<=m-base_length<3
            ds=[sum(v) for v in zip(*exact_formulas(h,R,a,u,T))]
            assert max(ds)<0
            # Appending at most one turn per selected agent and increasing
            # h by1 is the analytic monotonicity lemma in the manuscript.
            count+=1
    return count


if __name__ == '__main__':
    print({'expanded_exact_words':formula_tests(),
           'rational_slacks':rational_certificate(),
           'k1_full_defects':infinite_family_certificate(),
           'large_rounded_lengths':rounded_lengths(),
           'status':'PASS'})
