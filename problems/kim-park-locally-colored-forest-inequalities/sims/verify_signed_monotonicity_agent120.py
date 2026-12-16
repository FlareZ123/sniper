#!/usr/bin/env python3
"""Exact scalar and finite coefficient checks for the signed-forest ratio theorem."""
from fractions import Fraction as Q
from math import factorial


def counts(N):
    f = [1] + [0]*N
    t = [0]*(N+1)
    D = [0]*(N+1)
    for n in range(1, N+1):
        num = sum(f[j]*f[n-1-j] for j in range(n))
        if n % 2:
            num += f[(n-1)//2]
        assert num % 2 == 0
        t[n] = num//2
        for k in range(n, N+1, n):
            D[k] += n*t[n]
        num = sum(D[k]*f[n-k] for k in range(1, n+1))
        assert num % n == 0
        f[n] = num//n
    return f, t


def main():
    N = 300
    f, t = counts(N)
    assert f[:7] == [1,1,2,5,13,37,111]
    assert t[:7] == [0,1,1,3,7,21,60]

    # R*g'(R) majorant from exact first six terms and f_n,t_n <= 4^(n-1).
    R = Q(1,3)
    J = 6
    z = 4*R*R
    S = z**(J+1)/(1-z)
    L = S*(J+1+z/(1-z))
    bound = sum((2*n+1)*f[n]*R**(2*n+1) for n in range(J+1))
    bound += 2*sum(n*t[n]*R**(2*n)/(1-R**n) for n in range(1,J+1))
    bound += R*(2*L+S)/4 + L/(2*(1-R**(J+1)))
    assert bound < Q(972,1000) < 1
    print('derivative bound < 972/1000:', bound)

    # At r=27/100, v(r)>1/e since g(r)>=r+r^2 and exp has positive terms.
    r = Q(27,100)
    u = 1+r+r*r
    assert r*sum(u**j/factorial(j) for j in range(5)) > 1

    # Exponentially small contour error below the positive moment determinant.
    assert 800*4096*16 < 2**26
    assert 2**32*N**5*81**(N-1) < 100**(N-1)
    assert 81*(N+1)**5 < 100*N**5
    assert 1-Q(2,N) > Q(81,100)

    for n in range(1,N):
        assert f[n-1]*f[n+1] > f[n]**2, ('forest',n)
    fails = {}
    for n in range(2,N):
        det = t[n-1]*t[n+1]-t[n]**2
        if det <= 0:
            fails[n] = det
    assert fails == {3:-2,5:-21,7:-21}
    print('forest: all 299 determinants strictly positive')
    print('tree: 298 comparisons; exactly three negative determinants:', fails)
    print('PASS: all rational and integer checks')

if __name__ == '__main__':
    main()
