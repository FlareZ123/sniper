"""Exact rational replay for the high-girth independence and domination bounds."""
from fractions import Fraction as Q


def pmul(a, b):
    c = {}
    for i, x in a.items():
        for j, y in b.items():
            c[i+j] = c.get(i+j, Q(0)) + x*y
    return {i: x for i, x in c.items() if x}


def ppow(a, k):
    b = {0: Q(1)}
    for _ in range(k):
        b = pmul(b, a)
    return b


def surv(a):
    c = {i+1: x/Q(i+1) for i, x in ppow(a, 3).items()}
    c[0] = 1-sum(c.values())
    assert all(v >= 0 for v in c.values()) and sum(c.values()) == 1
    return c


def integ(a):
    return sum(x/Q(i+1) for i, x in a.items())


def main():
    L, U = {1: Q(1)}, {0: Q(1)}
    allL = [L]
    for _ in range(1, 6):
        L, U = surv(U), surv(L)
        allL.append(L)
    for R, g, lower, margin in [
        (5, 31, Q(33362, 100000), Q(1, 5000)),
        (6, 37, Q(33692, 100000), Q(7, 2000)),
    ]:
        a = allL[R-1]
        p0 = integ(ppow(a, 4))
        aa = ppow(a, 2)
        b = allL[R-2][0]**3
        pe = (6*b*b*sum(x/Q(i+3) for i, x in aa.items())
              -8*b**3*sum(x/Q(i+4) for i, x in a.items())
              +3*b**4/Q(5))
        c = p0 + pe/7
        delta = Q(2, 3*(2**((g-1)//2+1)-1))
        assert c > lower
        assert lower*(1-delta)-6*delta > Q(1, 3)+margin
        print(R, g, float(p0), float(pe), float(c),
              float(lower*(1-delta)-6*delta-Q(1, 3)))


if __name__ == "__main__":
    main()
