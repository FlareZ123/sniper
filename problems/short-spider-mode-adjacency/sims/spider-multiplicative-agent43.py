#!/usr/bin/env python3
"""Independent exact leg counts, local slopes, and multiplicative valley certificate."""
from fractions import Fraction as F
from math import comb

MAX = 399
T = [[1]]
for s in range(1, MAX + 1):
    row = [0] * (2*s+1)
    for i, v in enumerate(T[-1]):
        for d in range(3):
            row[i+d] += v
    T.append(row)

def t(s, j):
    return T[s][j] if 0 <= j < len(T[s]) else 0

def leg(L, hub_selected):
    if L == 1:
        return [1,1] if hub_selected else [1]
    p = []
    for j in range(L):
        s = L-j
        p.append(t(s,j)+t(s,j-1) if hub_selected else
                 t(s-1,j)+2*t(s-1,j-1)+t(s-1,j-2))
    while p[-1] == 0:
        p.pop()
    return p

local = 0
for L in range(1, MAX + 1):
    for selected in (True, False):
        a = leg(L, selected)
        for j in range(len(a)-1):
            b = a[j+2] if j+2 < len(a) else 0
            gap = (j+1)*a[j+1]**2 - (j+2)*a[j]*b
            assert 0 <= 3*gap <= 7*a[j]*a[j+1], (L, selected, j)
            local += 1
assert local == 106267

# Maximize z^((j-1)/2) * min(AB, P-(1-AB)-Q*z)^2 on z>=0
# where the second entry of the min is nonnegative. Return squared maximum,
# divided by [A(1-B)]^2. No roots, logarithms, or floating decisions.
def sqmax(j, A, B, P, Q):
    m = j-1
    p = P-(1-A*B)
    if p <= 0:
        return F(0)
    zstar = m*p/((m+4)*Q)
    zcap = (p-A*B)/Q
    if zstar < zcap:
        z, v = zcap, A*B
    else:
        z, v = zstar, 4*p/(m+4)
    return z**m*v**4/(A*(1-B))**2

# Categories: no 1s and no 2s; no 1s and exactly one 2; no 1s and >=2 2s;
# exactly one 1 (arbitrary 2s); >=2 1s (arbitrary 2s).
caps = (60, 60, 38, 27, 9)
checks = [0]*5
worst = [F(0)]*5
for n in range(10, MAX+1):
    for j in range(max(2, 3*(n+2)//11-1), (n-5)//2+1):
        A = F((j+1)*(n-j-1),(j+2)*(n-j))
        B = F((j+2)*(n-j-2),(j+3)*(n-j-1))
        C = 1+F(7,3)*A*B
        default = sqmax(j,A,B,C,C*F(j+1,j+2))
        short = sqmax(j,A,B,C,C)
        bounds = [default]
        for delta in (F(1,2),F(1,4)):
            bounds.append(min(default,sqmax(j,A,B,delta+(1-delta)*C,(1-delta)*C)))
        bounds += [short*F(comb(n-h,j),comb(n,j)) for h in (1,2)]
        for i,b in enumerate(bounds):
            if n>caps[i]:
                assert b < 1,(n,j,i,b)
                checks[i] += 1
                worst[i] = max(worst[i], b)

# Count exact residual independently of the exhaustive enumerator.
p3 = [1]+[0]*60
for L in range(3,61):
    for s in range(L,61):
        p3[s] += p3[s-L]
counts=[0]*5
for n in range(1,61):
    for h in range(n+1):
        for r in range((n-h)//2+1):
            cat = 4 if h>=2 else 3 if h==1 else min(r,2)
            if n <= caps[cat]:
                counts[cat] += p3[n-h-2*r]
assert sum(counts)==454434, counts
print('PASS local',local,'scalar',sum(checks),'by_category',checks)
print('worst squared bounds',[float(v) for v in worst])
print('PASS residual',sum(counts),'by_category',counts)
