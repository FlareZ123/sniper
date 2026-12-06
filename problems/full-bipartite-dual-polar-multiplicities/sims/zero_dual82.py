#!/usr/bin/env python3
"""Exact recurrence, trace, and Sturm diagnostics; not a premise of the proof."""
from fractions import Fraction as F


def trim(p):
    p = list(p)
    while p and not p[-1]:
        p.pop()
    return p


def add(p, r):
    out = [0] * max(len(p), len(r))
    for i, x in enumerate(p):
        out[i] += x
    for i, x in enumerate(r):
        out[i] += x
    return trim(out)


def polys(q, E, D):
    """R_n(x) = det(x I + M_n), ascending coefficients."""
    R = [[1], [E-1, 1]]
    for n in range(2, D+1):
        a = (E-1)*q**(n-1)
        b = (q**(n-1)-1)*(1+E*q**(n-2))
        R.append(add(add([0]+R[-1], [a*x for x in R[-1]]),
                     [b*x for x in R[-2]]))
    return R[:D+1]


def rem(p, r):
    p = list(map(F, p))
    r = list(map(F, r))
    while len(p) >= len(r):
        c, k = p[-1]/r[-1], len(p)-len(r)
        for i, x in enumerate(r):
            p[i+k] -= c*x
        p = trim(p)
    return p


def sturm(p):
    seq = [p, [i*p[i] for i in range(1, len(p))]]
    while seq[-1]:
        r = rem(seq[-2], seq[-1])
        if not r:
            break
        seq.append([-x for x in r])
    return seq


def sign(x):
    return (x > 0) - (x < 0)


def val(p, x):
    if x == '+inf':
        return sign(p[-1])
    if x == '-inf':
        return sign(p[-1])*(-1)**(len(p)-1)
    a = 0
    for c in reversed(p):
        a = a*x+c
    return a


def variations(seq, x):
    s = [sign(val(p, x)) for p in seq]
    s = [x for x in s if x]
    return sum(a != b for a, b in zip(s, s[1:]))


def nroots(seq, a, b):
    return variations(seq, a)-variations(seq, b)


def matmul(A, B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]


def traces(q, E, n):
    a = [(E-1)*q**i for i in range(n)]
    b = [(q**i-1)*(1+E*q**(i-1)) for i in range(1,n)]
    M = [[0]*n for _ in range(n)]
    for i in range(n):
        M[i][i] = a[i]
        if i:
            M[i-1][i], M[i][i-1] = b[i-1], -1
    S = matmul(M,M)
    T2 = sum(S[i][i] for i in range(n))
    T4 = sum(S[i][j]*S[j][i] for i in range(n) for j in range(n))
    assert T2 == sum(x*x for x in a)-2*sum(b)
    assert T4 == sum(x**4 for x in a)-4*sum(b[i]*(a[i]**2+a[i+1]**2+a[i]*a[i+1]) for i in range(n-1))+2*sum(x*x for x in b)+4*sum(x*y for x,y in zip(b,b[1:]))
    return T2,T4


def main():
    nc = ng = nt = 0
    for q in range(2,11):
        for E in range(2,11):
            for D,R in enumerate(polys(q,E,9)[1:],1):
                S = sturm(R)
                circle = (E == 2 and (D in (1,3) or (q,D)==(2,5)))
                assert val(R,-2) == 0 if (D,E)==(1,3) else val(R,-2) != 0
                assert (val(R,-2)<0) == circle
                if (D,E)!=(1,3):
                    assert nroots(S,-2,-1) == int(circle)
                nc += 1
                if (E-1)**2*(q-1)**2 > 4*q*(E+1):
                    assert nroots(S,'-inf','+inf') == D
                    assert nroots(S,'-inf',-2) == D
                    ng += 1
                if (q,E) in ((2,2),(4,2),(2,4),(3,3)) and D>=2:
                    assert nroots(S,'-inf','+inf') < D
                T2,T4=traces(q,E,D)
                if (q,E) in ((2,2),(4,2)) and D>=2:
                    assert T2<0
                if (q,E)==(3,3) and D>=2 or (q,E)==(2,4) and D>=3:
                    assert T4<0
                nt+=1
    print(f'PASS {nc} circle, {ng} gap-root, {nt} matrix trace diagnostics')

if __name__ == '__main__':
    main()
