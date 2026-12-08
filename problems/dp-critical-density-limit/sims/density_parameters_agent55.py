from fractions import Fraction as Q
from math import sqrt

def check(L, delta, k):
    d = k - 1
    a = (L-2)/k
    assert 19 < L <= 20
    assert 0 < delta <= Q(7,60)
    assert (L-2)*delta > 2
    assert (L-6-6*L*delta)*k >= 3*L-2
    assert (2*L+6)*delta*k <= (L+2)*d/4
    assert 3*(1-delta)*k-2*(L+2)*d/(L-2) >= 3
    assert 2*((1-delta)*k-1) > d
    assert (1-3*delta)*k > 0
    assert a < 1 and a*d >= 2
    assert (L-2)*delta-a >= 2
    assert a*(d-2)-2*a/3 >= 2
    print('PASS', L, delta, k, 'gap=',1/L)

if __name__ == '__main__':
    for L,k in [(Q(20),300),(Q(39,2),1500),(Q(97,5),18000)]:
        check(L,Q(23,200),k)
    print('asymptotic lower bound',1/(10+2*sqrt(22)))
