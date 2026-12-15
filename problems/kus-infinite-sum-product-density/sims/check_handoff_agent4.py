"""Exact finite cyclic label/phase certificate ceiling, not a density proof."""
from itertools import product
from fractions import Fraction

def run():
    tested = 0
    for m in range(1, 15):
        for mask in range(1 << m):
            D = {i for i in range(m) if mask >> i & 1}
            k = len(D)
            maximum = 0
            for z in D:
                S = {(z-x) % m for x in D}
                sums = {(x+y) % m for x in S for y in S}
                allowable = set(range(m)) - sums
                assert len(S) == k
                assert len(allowable) <= m-k
                maximum += len(allowable)
            assert 4*maximum <= m*m
            tested += 1
        if m % 2 == 0:
            D = set(range(0, m, 2))
            maximum = sum(len(set(range(m)) - {
                (2*z-x-y) % m for x in D for y in D
            }) for z in D)
            assert Fraction(maximum,m*m) == Fraction(1,4)
    for i,j in product(range(41), repeat=2):
        s,t = Fraction(i,40), Fraction(j,40)
        for a,b in product((-1,1), repeat=2):
            f = lambda w: (1-w)*a+w*b
            assert abs(f(s)-f(t)) <= 2*abs(s-t)
            assert (1-s)*(-a)+s*(-b) == -f(s)
    print(f"PASS: {tested} cyclic phase subsets, all even subgroup equality cases, exact handoff corner regression")

if __name__ == "__main__":
    run()
