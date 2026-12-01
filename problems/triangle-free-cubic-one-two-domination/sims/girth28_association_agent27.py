"""Exact replay of the association refinement and Shearer-assisted margins."""
from fractions import Fraction as Q
from high_girth_agent27 import pmul, ppow, surv, integ


def main():
    log6_lower = 2*sum(Q(5, 7)**(2*k+1)/Q(2*k+1) for k in range(11))
    assert log6_lower > Q(43, 24)
    assert (6*log6_lower-5)/25 > Q(23, 100)
    L, U = {1: Q(1)}, {0: Q(1)}
    allL = [L]
    for _ in range(5):
        L, U = surv(U), surv(L)
        allL.append(L)
    for R, g, factor, margin in [
        (5, 28, Q(1, 7), Q(1, 40000)),
        (5, 28, Q(23, 100), Q(1, 800)),
        (6, 37, Q(23, 100), Q(1, 150)),
    ]:
        a = allL[R-1]
        p0 = integ(ppow(a, 4))
        aa = ppow(a, 2)
        b = allL[R-2][0]**3
        pe = (6*b*b*sum(x/Q(i+3) for i, x in aa.items())
              -8*b**3*sum(x/Q(i+4) for i, x in a.items())
              +3*b**4/Q(5))
        c = p0 + pe*factor
        delta = Q(2, 3*(2**((g-1)//2+1)-1))
        assert c*(1-delta)-6*delta > Q(1, 3)+margin
        if factor == Q(1, 7):
            assert c > Q(33362, 100000)
            assert Q(33362,100000)*(1-delta)-6*delta > Q(1,3)+margin
        print(R, g, factor, float(c), float(c*(1-delta)-6*delta-Q(1,3)))


if __name__ == "__main__":
    main()
