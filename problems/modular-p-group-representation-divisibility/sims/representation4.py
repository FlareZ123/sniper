"""Exact checks for the two-loop radical-square-zero and C2^2-type algebras.
Run Python 3 (stdlib only). Checks formulas and recurrences, not a proof.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from math import prod

@lru_cache(None)
def gaussian(q,n,k):
    if not 0 <= k <= n: return 0
    if k == 0 or k == n: return 1
    return q**k*gaussian(q,n-1,k)+gaussian(q,n-1,k-1)

@lru_cache(None)
def Q(q,n): return prod(1-q**j for j in range(1,n+1))
@lru_cache(None)
def gl(q,n): return prod(q**n-q**i for i in range(n))
@lru_cache(None)
def B(q,n):
    return sum(gaussian(q,n,u)*prod(q**(2*(n-u))-q**i for i in range(u))
               for u in range(n+1))
@lru_cache(None)
def A(q,n):
    total=0
    for a in range(n//4+1):
        m=n-4*a
        numerator=gl(q,n)*B(q,m)
        denominator=gl(q,m)*gl(q,a)*q**(3*a*a+2*a*m)
        t,r=divmod(numerator,denominator)
        assert r==0
        total+=t
    return total

def valuation(x,p):
    assert x>0
    v=0
    while x%p==0: x//=p; v+=1
    return v

def e(n): return n*n//4-n//4
# (index shift, slope, constant, signed coefficient)
original=[(0,1,0,1),(1,1,-1,1),(2,1,-1,-1),(2,2,-3,-1),(2,2,-2,-1),
          (3,2,-3,1),(4,2,-5,1),(4,3,-7,1),(5,3,-9,-1),(5,3,-8,-1),(6,3,-10,1)]
def conjugate(terms):
    c=Counter()
    for k,a,b,s in terms:
        d=4*a-2*k
        assert d>=0
        for j in range(d+1):
            for I in combinations(range(-d,0),j):
                c[k+4*j,a+2*j,b-2*j*k-4*j*j-j+sum(I)]+=s*(-1)**j
    return [(k,a,b,s) for (k,a,b),s in sorted(c.items()) if s]
transformed=conjugate(original)

# Sparse coefficient list for the shifted recurrence, grouped conservatively.
rows={}
for k,a,b,s in transformed:
    if (k,a,b)==(6,3,-10):
        assert s==1
        continue
    rows[k,a]=min(rows.get((k,a),b),b)
rows[0,0]=0
rows=[(6-k,a-3,6*(a-3)+b+10) for (k,a),b in sorted(rows.items())]

# Verify exact affine differences for the two barriers on their entire domains.
for h,a,c in rows:
    lo=max(4,-h)
    slope=7*a+4*h; intercept=7*c+2*h*h-2*h
    assert slope>=0 and slope*lo+intercept>=0
    if (h,a,c)!=(-7,4,-16): assert slope*lo+intercept>0
    else: assert slope==intercept==0
    if h>0:
        slope0=4*a+2*h; intercept0=4*c+h*h
        assert slope0>=0 and slope0*lo+intercept0>=0

for q,p,v in [(2,2,1),(3,3,1),(4,2,2),(5,5,1),(7,7,1),(8,2,3),(9,3,2),(16,2,4),(25,5,2)]:
    # Fractions normalize by p-adic units only.
    b=[Fraction(B(q,n),Q(q,n)) for n in range(61)]
    a=[Fraction(A(q,n),Q(q,n)) for n in range(61)]
    for n in range(1,61):
        assert b[n]==sum(s*q**(l*n+c)*b[n-k] for k,l,c,s in original if k<=n)
        assert a[n]==sum(s*q**(l*n+c)*a[n-k] for k,l,c,s in transformed if k<=n)
        assert B(q,n)%q**e(n)==0
        assert (B(q,n)//q**e(n))%q==(-1)**(n//2)%q
        assert 7*valuation(A(q,n),p)>=2*v*n*(n-1)
        if n%7 in (0,1): assert 7*valuation(A(q,n),p)==2*v*n*(n-1)
    print(q, 'PASS through n=60')
print('All exact checks passed; transformed recurrence has',len(transformed),'monomials.')

# Independent audit of A37's shorter, forward recurrence.
# q exponents in Q (q=Q^2) to avoid fractions. A pair (j,e) means z^j Q^e.
def multiply(P,R):
    out=Counter()
    for (j,e),c in P.items():
        for (k,f),d in R.items(): out[j+k,e+f]+=c*d
    return {t:c for t,c in out.items() if c}
def product(*factors):
    out={(0,0):1}
    for fac in factors:out=multiply(out,fac)
    return out
F=lambda j,e:{(0,0):1,(j,e):-1}
first=product(F(2,1),F(2,1),F(2,3),F(4,4),F(4,6))
second=product({(1,0):1},F(2,1),{(0,0):1,(2,3):1,(4,2):-1,(4,4):-1})
# Untwist: q^(i*(n-j)+j*n/2-j*(j+1)/4+e/2), i=1 or 1/2.
# Represent twice slope and four times constant; parity gives integral exponents.
short=Counter()
for twice_i,P in [(2,first),(1,second)]:
    for (j,e),c in P.items():
        assert (twice_i+j)%2==0
        four_constant=2*e-2*twice_i*j-j*(j+1)
        assert four_constant%4==0
        short[j,(twice_i+j)//2,four_constant//4]+=c
short=[(j,a,c,s) for (j,a,c),s in sorted(short.items()) if s and j>0]
assert first[(0,0)]==1
# Compare the completely independent projective sum with this shorter recurrence.
for q,p,v in [(2,2,1),(3,3,1),(4,2,2),(5,5,1),(7,7,1),(8,2,3),(9,3,2)]:
    a=[Fraction(A(q,n),Q(q,n)) for n in range(41)]
    for n in range(1,len(a)):
        assert (1-q**n)*a[n]==sum(s*q**(l*n+c)*a[n-j] for j,l,c,s in short if j<=n)

def L(n):return (2*n*(n-1)+6)//7+(n%7==4)
# exact truncated polynomial A_n (not a numerical specialization)
K=91
polys=[[1]+[0]*(K-1)]
for n in range(1,19):
    out=[0]*K
    for j,a,c,s in short:
        if j>n:continue
        shift=a*n+c
        assert shift>=0
        x=polys[n-j][:]
        for ell in range(n-j+1,n):
            x=[u-(x[i-ell] if i>=ell else 0) for i,u in enumerate(x)]
        for i in range(shift,K):out[i]+=s*x[i-shift]
    polys.append(out)
expected=[(1,0),(1,0),(-1,1),(-1,-1),(0,-1),(-1,1),(-1,0),(1,1),(1,1),(-1,-1),(-1,0),(2,0),(-1,0),(-1,-1),(1,1),(1,1),(-1,-1),(-1,0),(2,2)]
for n,(C,D) in enumerate(expected):
    assert all(x==0 for x in polys[n][:L(n)])
    assert polys[n][L(n):L(n)+2]==[C,D],(n,polys[n][L(n):L(n)+2])
for j,a,c,s in short:
    assert 7*a>=4*j
    for n in range(19,26):
        gap=a*n+c+L(n-j)-L(n)
        if j==7 and c==-16:assert gap==0
        else:assert gap>=1
        if j not in (7,14):assert gap>=2
for q,p,v in [(2,2,1),(3,3,1),(4,2,2),(5,5,1),(7,7,1),(8,2,3),(9,3,2),(16,2,4),(25,5,2)]:
    for n in range(61):
        target=6*v if n==4 else v*L(n)+(1 if p==2 and n>=11 and n%7==4 else 0)
        assert valuation(A(q,n),p)==target,(q,n,target,valuation(A(q,n),p))
print('A37 short recurrence, polynomial base, exact all-characteristic formula: PASS')
