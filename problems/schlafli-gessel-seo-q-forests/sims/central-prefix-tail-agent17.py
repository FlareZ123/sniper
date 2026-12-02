"""Exact rational constants, tail, and integer-width certificate for prefix theorem."""
from fractions import Fraction as F

H, N = 26, 160
p = F(2, 7)
P = [[1] + [0]*N]
R = [[1] + [0]*N]

def mul(a,b):
    c = [0]*(N+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:N-i+1]):
                if y:
                    c[i+j] += x*y
    return c

def shift(a,j):
    return [0]*j+a[:N-j+1] if j<=N else [0]*(N+1)

def add(a,b):
    return [x+y for x,y in zip(a,b)]

for j in range(1,N+1):
    a,b = P[-1].copy(), R[-1].copy()
    for n in range(j,N+1):
        a[n] += a[n-j]
        b[n] += R[-1][n-j]
    P.append(a)
    R.append(b)

one = P[0]
def series(e,k,fac):
    s = [0]*(N+1)
    for j in range(N+1):
        if j*j+e*j>N:
            break
        a = fac(j)
        for _ in range(k):
            a = mul(a,P[j])
        if j:
            a = mul(a,P[1])
        s = add(s,shift(a,j*j+e*j))
    return s

cut = lambda j: R[-1] if j else one
g = lambda j: R[j]
no = lambda j: one
up = mul(mul(P[-1],P[-1]),mul(series(1,1,cut),series(1,2,g)))
u0 = mul(P[-1],mul(series(0,1,cut),series(0,3,g)))
um1 = mul(mul(mul(P[-1],P[-1]),P[-1]),mul(R[-1],mul(series(1,1,cut),series(1,1,no))))
um2 = mul(mul(P[-1],P[-1]),mul(mul(R[-1],R[-1]),mul(series(0,2,no),series(1,1,no))))
um3 = mul(mul(mul(P[-1],P[-1]),P[-1]),mul(mul(R[-1],R[-1]),mul(series(1,1,no),series(1,1,no))))
U = [max(xs) for xs in zip(up,u0,um1,um2,um3)]
h = mul(U,U)

def inverse_partition_lower(x):
    return (1-x)*(1-x*x)*(1-x**3)*(1-x**4/(1-x))

assert inverse_partition_lower(F(1,3)) > F(1,2)
assert inverse_partition_lower(p) > F(3,5)
tail = sum(F(h[k])*p**k for k in range(H+1,N+1)) + 2**18*(3*p)**(N+1)
assert tail < F(1,38)
assert 3*tail < F(1,8)

# Large-gap shifted entry bound, not an absolute reversal estimate.
Q = F(5,3)
P1 = 1/(1-p)
def A(e,k):
    return 1+p**(1+e)*P1**k+Q**k*p**(4+2*e)/(1-p**(5+e))
assert Q**2*A(1,1)*A(1,2) < 6
assert Q*A(0,1)*A(0,3) < 6
assert Q**3*A(1,1)**2 < 6
assert Q**2*A(0,2)*A(1,1) < 6
assert 36*Q**2/(1-p) < F(49,16)**5
assert 2/(1-p) < F(49,16)

# Bounds for intermediate exact convolutions and prefix accumulators.
p18 = [1]+[0]*H
for j in range(1,H+1):
    for _ in range(18):
        for k in range(j,H+1):
            p18[k] += p18[k-j]
assert 3*max(p18) < 2**63
assert 8*3*7**H*Q**18 < 2**127
print("PASS: scalar constants, tail < 1/38, 3*tail < 1/8, integer widths")
print("tail =", float(tail), "P^18 coefficient bound =", max(p18))
