"""Exact scalar checks for finite-cap pinwheel extremum; no scheduling search."""
from fractions import Fraction as F


def S(m, eta):
    return sum((1 / (2**j + eta) for j in range(m)), F(0))


def U(c, eta):
    return (4*c + 2*(1-eta)/(3*(2+eta))) / (3+eta)


def V(c):
    return max(F(5,3), 4*c/3 + F(1,18))


T6 = F(30221,24480)
for J, c in [(8, F(31419,25000)), (7, F(2513,2000))]:
    assert 4*c/3 + F(1,9) < 2
    for t in range(5):
        eta = F(1,2**t)
        gap = S(J-t+1,eta) - U(c,eta)
        assert gap > 0
        print(f'J={J} t={t} gap={gap}')
    eta = F(1,32)
    for m, bound in [(2,F(4,3)),(3,V(T6)),(4,V(c))]:
        gap = S(m,eta) - bound
        assert gap > 0
        print(f'J={J} residual m={m} gap={gap}')
print('PASS: all 16 exact comparisons')
