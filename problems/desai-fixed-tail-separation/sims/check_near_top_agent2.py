"""Exact diagnostics for the near-top prime band; no numerical integration."""
from fractions import Fraction as F
from math import comb, prod
from random import Random

def mul(A,B,j):
    return [sum((A[i]*B[k-i] for i in range(k+1)),F(0)) for k in range(j+1)]
def factors(xs,j):
    out=[F(1)]+[F(0)]*j
    for x in xs: out=mul(out,Q(x,j),j)
    return out

def Q(x,j):
    x=F(x); a=F(1); out=[]
    for m in range(1,2*j+2):
        a*= (x-m+1)/m
        if m%2: out.append(a)
    return out

def diff(L,e,j):
    a=factors([L,L+1,L+e+3],j)
    b=factors([L+2,L+2,L+e],j)
    return [x-y for x,y in zip(a,b)]

def prime(p):
    return p>=2 and all(p%d for d in range(2,int(p**0.5)+1))
def D(j):
    return prod(p**(2*j//(p-1)) for p in range(3,2*j+2,2) if prime(p))
def md(x,p):
    return x.numerator*pow(x.denominator,-1,p)%p

def k1(e,H,U):
    return ((3*e+1)*H**3+(9*e**2+57*e+30)*H**2+(27*e+9)*H*U
      +(36*e**3+57*e**2-30*e+21)*H+(27*e**2-72*e+9)*U
      +30*e**4-80*e**3+210*e**2-336*e-8)

def check(e,rho,j):
    H=sum(l-1 for l in rho); C=sum(rho); P=prod(rho)
    L=F(-(e+H+3-2*j),3)
    T=diff(L,e,j)
    assert all(x>0 for x in T), (e,rho,j,T)
    B=mul([x/P for x in factors(rho,j)],T,j)[j]
    K=3**(3*j+3)*D(j)*B; Kp=3**(3*j+3)*P*B
    assert K.denominator==Kp.denominator==1 and K>0
    b=e+H+2*j+6
    bound=3**(3*j+3)*D(j)*(j+1)*comb(j+2,2)*(2*j+3)*(2*j+2)*(e+3)**2*b**(2*j+1)
    assert K<=bound
    b0=e+C+6
    # For the prime-free band we use j <= (e-2)/3, which bounds |L| etc.
    if 3*j<=e-2:
        assert Kp<=2*b0**3*3**(3*j+3)*P*comb(H+3*(b0+2*j),2*j)
    if j==1:
        U=sum((l-1)*(l-2) for l in rho)
        z=k1(e,H,U)
        assert z==162*B
        if H>=1:
            assert 0<z<=84*e*(e+H)**3
    return K,Kp

rng=Random(261209)
count=0
for e in range(2,34,2):
    for j in range(0,8):
        for trial in range(12):
            rho=[rng.randrange(2,21) for _ in range(rng.randrange(0,7))]
            H=sum(l-1 for l in rho)
            if H>=2*j+1 or (e>=8 and 3*j<=e-2):
                check(e,rho,j); count+=1
# Ensure every low-tail regime and every j=1 exceptional e is exercised.
for e in range(8,42,2):
    for j in range((e-2)//3+1):
        for H in range(2*j+1):
            rho=[] if H==0 else [H+1]
            check(e,rho,j); count+=1
# Modular transport at actual q=p^a=n-2j: only compare actual generalized
# coefficients, never treat these arbitrary parameters as collisions.
transfers=0
for trial in range(3000):
    e=2*rng.randrange(1,18); j=rng.randrange(0,5)
    rho=[rng.randrange(2,12) for _ in range(rng.randrange(0,5))]
    H=sum(l-1 for l in rho); P=prod(rho)
    p=rng.choice([11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97])
    if p<=2*j+1: continue
    q=p**rng.randrange(1,4)
    a=q-e-H-3+2*j
    if a%3 or a//3<=e+4: continue
    L=a//3
    B=mul(factors(rho,j),diff(L,e,j),j)[j]
    B0=mul(factors(rho,j),diff(F(-e-H-3+2*j,3),e,j),j)[j]
    assert md(B,p)==md(B0,p)
    if j==1:
        U=sum((l-1)*(l-2) for l in rho)
        assert md(162*B,p)==(P*k1(e,H,U))%p
    transfers+=1
print(f'Exact positivity/height/denominator checks: {count}; modular transport checks: {transfers}; PASS')
