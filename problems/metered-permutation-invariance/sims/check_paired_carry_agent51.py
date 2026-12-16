#!/usr/bin/env python3
"""Integer-only replay for the paired two-hole carry comparison."""
from fractions import Fraction as F
from math import factorial
from functools import lru_cache

N, B, G = 120, 10**9, 10**6
# LP discovery is not part of the proof; these rounded-up integers are its certificate.
g = tuple(map(int, '''275049,275049,275049,275049,275049,275049,275049,275049,275049,275049,275049,292143,308684,324710,340255,355347,370011,384268,398138,411636,424779,437579,450049,462201,474043,485587,496839,507809,518556,529029,539234,549180,558874,568326,577542,586530,595291,603837,612175,620314,628252,636037,643672,651161,658508,665715,672787,679725,686533,693214,699770,706204,712517,718712,724791,730756,736609,742351,752008,762115,772202,782174,792028,801763,811376,820866,830232,839471,848582,857562,866411,875126,883706,892150,900454,908618,916641,925217,933963,942675,951338,959968,968541,977075,985554,993983,1002372,1010711,1019001,1027244,1035442,1043595,1051706,1059770,1067809,1075798,1083789,1091730,1099650,1107546,1115394,1123220,1131025,1138832,1151634,1165388,1179166,1193011,1206944,1221069,1235281,1249548,1263808,1278127,1292546,1306988,1321482,1336000,1350540,1365073'''.split(',')))

def divup(a, b):
    return (a+b-1)//b

@lru_cache(None)
def cubeup(num, den):
    # ceil(B*(num/den)**(1/3)); all arguments have 0 <= num/den <= 1.
    assert 0 <= num <= den and den > 0
    lo, hi = 0, B
    z = num * B**3
    while lo < hi:
        m = (lo+hi)//2
        if m**3 * den >= z:
            hi = m
        else:
            lo = m+1
    assert lo**3*den >= z and (lo == 0 or (lo-1)**3*den < z)
    return lo

assert len(g) == N and tuple(sorted(g)) == g
assert g[0]>0 and g[-1] < 3*g[27]
assert 27*384901**2 >= 4*G**2
R = [[[] for j in range(N)] for i in range(N)]
W = [[0]*N for _ in range(N)]
for i in range(N):
    c0, c1 = i, i+1
    for j in range(N):
        x0, x1 = j, j+1
        if c0 <= x1:
            R[i][j].append((divup((x1-c0)*B,N), min(divup(x1*B,N),cubeup(c1*x1*x1,N**3))))
            if 27*c1*c1 <= x1*x1:
                c = c1
            elif 27*c0*c0 >= x1*x1:
                c = c0
            else:
                c = None
            v = (divup(1384901*x1*B,G*N) if c is None else
                 divup((x1-c)*B,N)+cubeup(c*x1*x1,N**3))
            W[i][j] = max(W[i][j],v)
        if c1 >= x0:
            h = min(max(2*c1,5*x0),5*min(x1,c1))
            s = cubeup((5*c1-h)**3*h*h,(5*N)**3*(5*c1)**2)
            R[i][j].append((divup(min(x1,c1)*B,N),s))
        if c1 >= x1:
            W[i][j] = max(W[i][j],divup(x1*B,N)+cubeup((c1-x1)**3*x1*x1,N**3*c1*c1))

assert all(10*W[i][j]*G <= 11*g[j]*B for i in range(N) for j in range(N))
checks = 0
for j in range(N):
    for k in range(N):
        rhs = g[j]*g[k]*B**2//G**2
        for i in range(N):
            for r,s in R[i][j]:
                assert r*W[i][k]+s*W[j][k] <= rhs, (i,j,k,r,s,rhs)
                checks += 1
print('paired interval branch checks:', checks)

C, D, a, ell = F(8722,10000), F(87328,100000), F(23,100), F(77,100)
n0 = 6600
# Exact integral of log(g/C) over (a,1] = log(P)/600.
P = F(1)
for j in range(139,601):
    P *= F(g[(j-1)//5],G)/C
assert P < F(9,10) and F(g[27],G) < C
# floor(an)/n lies in bin 27; the Riemann sum error is <= log(3).
assert a-F(1,n0)>F(27,120)
assert 3*F(9,10)**(n0//600)<1
A = a+F(1,n0)
S1 = A/2+A*A/(8*ell)
S2 = A*A/3+F(385,1000)*A**3/(3*ell)
M = S1+S2/2+A*S2/(3*(1-A))
E = 1-M+M*M/2-M**3/6
assert 27*385**2 > 4*1000**2
assert E>D and 0<M<1
# k >= ell*n. For j <=20, k-j+1 >= .76*n.
assert ell*n0-19 >= F(76,100)*n0 and n0>=18**3
Z = F(76,100)*n0*(D/C-1)
assert sum(Z**j/factorial(j) for j in range(1,21)) > F(11,10)*n0/(18*C)
print('PASS: all exact scalar certificates')
