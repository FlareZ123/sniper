"""Independent exact Sun scalar checks; Python stdlib only."""
from fractions import Fraction as F
from math import comb


def row(n, m, A, B):
    return sum(comb(n+k, k)**m * A**k * B**(n-k)
               for k in range(n+1))


def v(n, j):
    return F(2**j * comb(2*n-j, n), comb(2*n, n)) if 0 <= j <= n else F(0)


def main():
    # Homogeneous integer row S_n = B^n R_n(A/B).
    B = 6879707136
    assert F(1, B) == F(2, 24**2)**4
    x, y, z = [row(n, 8, 1, B) for n in (23, 24, 25)]
    assert x*z < y*y
    print('m=8,n=24,q=1/6879707136: strict counterexample')
    print('integer determinant sign:', (x*z > y*y) - (x*z < y*y))
    a = F(4, 9)
    maximum = F(0)
    for n in range(2, 64):
        S = (n+1)*(2*n-1)*sum(a**j * v(n,j)*(v(n,j)-v(n-1,j))
                                for j in range(2,n+1))
        assert S < 1+a
        maximum = max(maximum, S/(1+a))
    print('62 finite normalized increment margins: PASS')
    print('maximum normalized finite bound:', maximum)
    tail = a**10*(38/(1-a)+4*a/(1-a)**2)
    b = (F(6,5)*a*a/(1-a)**2+tail)/((1-a)*(1+a))
    assert b == F(38272400224, 38861623125) < 1
    assert F(8*16*4*1024, 6561*1023) < 1
    print('large-index bound:', b, '< 1; distribution tail bound: PASS')
    # Regression only, not a proof of the all-real-m result.
    checked = 0
    for m in (2,3,4,5,8,12):
        for q in (F(9,4*2**m),F(3,2**m),F(1)):
            vals = [row(n,m,q.numerator,q.denominator) for n in range(51)]
            for i in range(1,50):
                assert vals[i-1]*vals[i+1] > vals[i]**2
                checked += 1
    print('positive range regression:', checked, 'strict exact inequalities')


if __name__ == '__main__':
    main()
