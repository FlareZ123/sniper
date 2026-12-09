"""Exact polynomial certificate for matrix Schur on scaled projections."""
from collections import Counter
from fractions import Fraction as F

# Polynomials in u,v,w represented by dictionaries of integer coefficients.
def add(*ps):
    out=Counter()
    for p in ps:
        for m,c in p.items():out[m]+=c
    return {m:c for m,c in out.items() if c}

def scale(p,c):return {m:c*a for m,a in p.items() if c*a}

def mul(*ps):
    r={(0,0,0):1}
    for p in ps:
        out=Counter()
        for m,a in r.items():
            for n,b in p.items():out[tuple(x+y for x,y in zip(m,n))]+=a*b
        r={m:c for m,c in out.items() if c}
    return r

def powp(p,k):return mul(*([p]*k))
u={(1,0,0):1};v={(0,1,0):1};w={(0,0,1):1}
a=add(u,v,w); b=add(v,w); c=w
for k in range(1,7):
    S=add(*(powp(x,k+2) for x in (a,b,c)))
    T=add(mul(powp(a,k),b,c),mul(powp(b,k),a,c),mul(powp(c,k),a,b))
    def d(x,y):return mul(x,y,add(powp(x,k),powp(y,k)))
    D,E,G=d(a,b),d(a,c),d(b,c)
    P=add(scale(mul(add(S,scale(D,-1)),add(S,scale(E,-1))),8),
          scale(mul(S,G),-8),scale(mul(G,add(D,E)),4),
          scale(mul(S,T),4),scale(mul(D,E),-4),scale(mul(T,T),-1))
    assert len(P)==[26,41,60,83,110,141][k-1]
    assert all(sum(m)==2*k+4 and z>0 for m,z in P.items())
    print('k',k,'nonzero coefficients',len(P),'minimum',min(P.values()))

# Rational high-exponent counterexample: unit vectors (12,+/-5)/13.
b=F(7,8); x=F(144,169)
L=1-2*b*x+b*b*x*(2*x-1)
C=2*b*b-2*b*x-2*b*b*(2*x-1)**2+2*b*x*(2*x-1)
assert L==F(-3629,114244) and C==F(9450,28561)
assert L+b**18*C==F(-477527273736893467,257254617914657472512)<0
print('PASS: 461 positive coefficients; explicit F18 =',L+b**18*C)
