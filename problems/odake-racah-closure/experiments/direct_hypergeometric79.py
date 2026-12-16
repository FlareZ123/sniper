"""Independent exact reconstruction from Odake (2.4), not recurrence (A.2)."""
from fractions import Fraction as F
from math import prod


def solve(M, B):
    M = [list(r) + list(s) for r, s in zip(M, B)]
    n = len(M)
    for i in range(n):
        j = next(j for j in range(i, n) if M[j][i])
        M[i], M[j] = M[j], M[i]
        v = M[i][i]
        M[i] = [x/v for x in M[i]]
        for j in range(n):
            if j != i:
                v = M[j][i]
                M[j] = [x-v*y for x, y in zip(M[j], M[i])]
    return [r[n:] for r in M]


def check(c, d, expected, regular):
    q, N, a, b = F(1,2), 4, F(16), F(1,1024)
    h = a*b*c/d/q
    T = ((1+d)**2+2*d)/(1+d)
    assert 0 < a*b < d < 1 and q*d < c < 1 and a == q**-N and h < q**3

    def poch(t,k):
        return prod((1-t*q**i for i in range(k)), start=F(1))

    def p(n,x):
        return sum((poch(q**-n,k)*poch(h*q**n,k)*poch(q**-x,k)*poch(d*q**x,k)*q**k /
                    (poch(a,k)*poch(b,k)*poch(c,k)*poch(q,k))
                    for k in range(min(n,x)+1)), start=F(0))

    def coord(rho,x): return (q**-x-1)*(1-rho*q**x)
    def X(x):
        t = coord(d,x)
        return t*t+T*t
    def E(n): return coord(h,n)

    S = [[p(n,x) for n in range(N+1)] for x in range(N+1)]
    R = solve(S, [[X(x)*v for v in row] for x,row in enumerate(S)])
    U = solve(S, [[F(i==j) for j in range(N+1)] for i in range(N+1)])
    D = lambda n: prod(E(n+k)-E(n) for k in [-2,-1,1,2])
    z = [E(n) for n in range(N+1)]
    y = [-D(n)*R[n][n] for n in range(N+1)]
    I = [v[0] for v in solve([[e**j for j in range(N+1)] for e in z], [[v] for v in y])]
    assert I == expected and I[4] == 0 and I[3] != 0
    for n in range(N+1):
        assert D(n) != 0
        for x in range(N+1):
            assert sum(S[x][j]*R[j][n] for j in range(N+1)) == X(x)*S[x][n]
        for j in range(N+1):
            G = prod(E(j)-E(n+k) for k in [-2,-1,1,2])
            assert G*R[j][n] == (-y[n] if j == n else 0)
            if abs(n-j) > 2:
                assert R[j][n] == 0
            assert sum(U[j][k]*S[k][n] for k in range(N+1)) == (j == n)
        if regular:
            assert all(1-d*q**(2*n+k) != 0 for k in [-1,0,1])
            assert all(1-h*q**(2*n+k) != 0 for k in [-1,0,1])
    print('c,d,h,T:',c,d,h,T,'I coefficients:',I)
    print('basis, recurrence, closure, exact degree 3 PASS')


if __name__ == '__main__':
    check(F(3,4), F(1,2), [F(315*x,137438953472) for x in
          [-15745018575,-32256873920,-1242828537856,47336914944,0]], False)
    check(F(1,2), F(3,4), [F(-1526119763025,15032385536), F(-123271858655,176160768),
          F(-210761836595,117440512), F(23761875,229376), F(0)], True)
