"""Exact certificates for the last-center coupling improvement (Agent45).

This verifies the small rational inequalities and the compressed edge
identities used in the analytic proof. No enumeration of star words is used.
Python standard library only.
"""
from fractions import Fraction as Q
from itertools import combinations

N0 = 254
BMAX = 30


def binary_words(p, q):
    for positions in combinations(range(p + q), p):
        pos = set(positions)
        yield "".join("C" if j in pos else "L" for j in range(p + q))


def walk(word, observer, target):
    last_target = word.rfind(target)
    h = 0
    heights = []
    for j, a in enumerate(word):
        if a == observer:
            h -= 1
        elif a == target and j != last_target:
            h += 1
        heights.append(h)
    suffix = [0] * len(word)
    for j in reversed(range(len(word))):
        suffix[j] = max(heights[j:])
    return heights, suffix


def middle_excursion():
    early = late = 0
    max_tradeoff = -100
    for word in binary_words(4, 4):
        cpos = [j for j, a in enumerate(word) if a == "C"]
        forward, suffix = walk(word, "L", "C")
        B = sum(j-h for a,h,j in zip(word,forward,suffix) if a=="L")
        B -= sum(h for a,h in zip(word,forward) if a=="C")
        assert B <= 13
        k = word[:cpos[2]].count("L")
        if k <= 2:
            assert B <= 6
            late += 1
            continue
        rev, revsuffix = walk(word, "C", "L")
        beta = [1 if i<cpos[2] else 0 if i<cpos[3] else -1
                for i in range(len(word))]
        R = sum(b-h for b,h in zip(beta,rev))
        assert all(j>=b for j,b in zip(revsuffix,beta))
        assert sum(j-h for j,h in zip(revsuffix,rev)) <= 8
        ownsum = sum(j for a,j in zip(word,suffix) if a=="L")
        j = word[:cpos[3]].count("L")
        a = word[:word.rfind("L")].count("C")
        assert B+R == ownsum+k+7-a
        assert ownsum <= j+a-7
        assert B+R <= k+j <= 8
        max_tradeoff = max(max_tradeoff, B+R)
        early += 1
    assert early == late == 35
    assert max_tradeoff == 8
    print("PASS 70 middle patterns: 35 tradeoffs <=8; 35 late corrections <=6")


def high_leaf_coupling():
    checked = 0
    for word in binary_words(4, 5):
        cpos = [j for j, a in enumerate(word) if a == "C"]
        if word[:cpos[2]].count("L") > 2:
            continue
        h, j = walk(word, "L", "C")
        B = sum(y-x for a, x, y in zip(word, h, j) if a == "L")
        B -= sum(x for a, x in zip(word, h) if a == "C")
        c = leaf = violations = 0
        for a in word[:cpos[2]]:
            c += a == "C"
            leaf += a == "L"
            violations += a == "L" and leaf > c
        leaves_at_last_center = word[:cpos[3]].count("L")
        assert B <= 1 + 3*violations - (5-leaves_at_last_center)
        checked += 1
    print("PASS", checked, "high-leaf patterns: exact last-center coupling")


def rational_bounds():
    N = N0
    n = N + 1
    assert Q(399, 100)**4 < n
    assert (30-Q(626, 21))*n > 27
    assert 4*n-1 > 30*32
    worst = {}
    for b in range(5, BMAX+1):
        d = Q((b-1)**2-b+4, 2)
        U = (b-1)**2+2*b+Q(b+1, 2)
        denominator = Q(N*(4*b-14), 8)-b-Q(1, 2)
        assert denominator > 0
        E0 = Q((b-1)*(2*b-1), 2)/denominator
        assert 0 < E0 < 1
        denominator2 = Q(N*(4*b-9), 8)-b-Q(1, 2)
        E = Q((b-1)*(2*b-1), 2)/denominator2
        assert 0 < E < E0
        r = b-2
        margins = {
            "high threshold": Q((b-1)*N, 2)-(b*b-b+2),
            "small x": Q((b+1)*(3*b-13), 8)-Q(b+1, 2*N)*d-d*d/(2*N*N)-U/N,
            "low existence": r*(1-E)*N-(b-1)**2-1,
            "reverse exclusion": Q(b-4, 3)-(r+Q(2, 3))*E-Q(2*b+r*r, 3*N),
        }
        assert 0 < E < 1
        for name, margin in margins.items():
            assert margin > 0, (b, name, margin)
            if name not in worst or margin < worst[name][0]:
                worst[name] = (margin, b)
    assert Q(39, 2*N) < Q(1, 2)
    assert Q(5, 2)-Q(98, N*N) > Q(39, 2*N)
    assert (Q(4)-Q(1, N)-3)*(27-5*(Q(4)-Q(1, N)))/8 > Q(1, 2)
    assert -2+Q(35, 2*N) < 0
    assert -Q(5, 2)+Q(35, 2*N) < 0
    assert 2*N-241 > 0
    assert N*N-241*N-3086 == 216
    for param in range(-6,8):
        K = min(13, max(6,7-param))
        ca = 10*K+28*param-15
        cb = 10*K*param+4*param*param+10*param+2400
        assert ca <= 241 and cb <= 3086
        # All are polynomials of degree at most two in z. Agreement at
        # three distinct rational z values proves each exact identity.
        for z in (Q(0), Q(1), Q(2)):
            mu = Q(24,5)-Q(param,5)*z
            x = Q(12,5)+Q(2*param,5)*z
            w = mu+x-7
            assert x == mu/2+Q(param,2)*z == 12-2*mu
            lower = 3*mu-(mu*mu+x*x)/2+w*w/2+(x-mu-w)*z/2
            upper = (5*K+8-(K+1)*mu-2*x)*z+(48+param)*z*z
            assert lower-upper == (1-ca*z-cb*z*z)/50
    print("PASS 26 b-specific rational certificates, N >= 254")
    print("PASS 14 exact envelope polynomials and monotonicity endpoint bounds")
    for name, (margin, b) in sorted(worst.items()):
        print("minimum", name, "margin at b =", b, ":", margin)


if __name__ == "__main__":
    middle_excursion()
    high_leaf_coupling()
    rational_bounds()
