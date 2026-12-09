"""Exact rational sign and gcd certificates for Agent44's involution examples."""
from fractions import Fraction as Q
from functools import lru_cache

@lru_cache(None)
def stir(k, j):
    if k == j == 0:
        return 1
    if not 0 < j <= k:
        return 0
    return j*stir(k-1, j) + stir(k-1, j-1)

def F(k, n, x):
    fac, out = Q(1), Q(0)
    for j in range(1, k+1):
        fac *= x-j+1
        out += stir(k,j)*fac*(x-j)**n
    return out

def chain(m,n,N,L,x):
    y = x-1
    A0, S = F(m-1,n,x)/x, F(m,n,x)/x
    d = (x*A0-S)/y
    a, b = y**N, (x-2)**N
    S *= (a+y*b)**L
    d *= (a-b)**L
    return (S+y*d)/x, (S-d)/x

# Low-degree-first exact polynomial arithmetic.
def trim(p):
    p = list(p)
    while p and not p[-1]:
        p.pop()
    return p

def mul(a,b):
    if not a or not b:
        return []
    p = [Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            p[i+j] += x*y
    return trim(p)

def add(a,b):
    p = [Q(0)]*max(len(a),len(b))
    for i,x in enumerate(a):
        p[i] += x
    for i,x in enumerate(b):
        p[i] += x
    return trim(p)

def polyF(k,n):
    fac, out = [Q(1)], []
    for j in range(1,k+1):
        fac = mul(fac,[Q(1-j),Q(1)])
        term = fac
        for _ in range(n):
            term = mul(term,[Q(-j),Q(1)])
        out = add(out,[stir(k,j)*x for x in term])
    return out

def rem(a,b):
    a = trim(a)
    while a and len(a) >= len(b):
        q = a[-1]/b[-1]
        d = len(a)-len(b)
        for i,v in enumerate(b):
            a[i+d] -= q*v
        a = trim(a)
    return a

def gcd(a,b):
    while b:
        a,b = b,rem(a,b)
    return [v/a[-1] for v in a]

def normalized(m,n,N,L,k,x):
    A,B = chain(m,n,N,L,x)
    return A*(A+1)+(x-1)*((x-2)/(x-1))**k*B*(B+1)

witnesses = [
    (5,4,2,1,10,Q(17,10),Q(33,20),32),
    (8,6,2,2,22,Q(1241,512),Q(24821,10240),60),
    (9,8,4,1,72,Q(1796927,524288),Q(35938541,10485760),114),
    (11,11,10,2,296,Q(82185158508059382339,18446744073709551616),
      Q(1643703170161187646781,368934881474191032320),382),
]
for m,n,N,L,k,xp,xn,order in witnesses:
    assert gcd(polyF(m,n),polyF(m-1,n)) == [0,-1,1]
    assert F(m,n,Q(3,2)) != 0
    internal = m+n-2+L*(N+1)
    assert internal%2 == N%2 == k%2 == 0
    assert 2*internal+k+2 == order
    assert chain(m,n,N,L,xp)[0] > 0
    assert -1 < chain(m,n,N,L,xn)[0] < 0
    assert normalized(m,n,N,L,k,xp) > 0
    assert normalized(m,n,N,L,k,xn) < 0
    print("PASS", m,n,N,L,k,"order",order,"root bracket",min(xp,xn),max(xp,xn))
