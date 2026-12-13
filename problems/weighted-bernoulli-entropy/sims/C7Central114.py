#!/usr/bin/env python3
"""Exact central C7 spectral-resonance gate. Python stdlib only.
All decisions use fractions and directed integer square roots.
"""
from fractions import Fraction as F
from math import isqrt, comb, prod

SCALE = 1 << 64

def sqrt_lo(x):
    assert x >= 0
    return F(isqrt((x.numerator * SCALE**2)//x.denominator), SCALE)

def sqrt_hi(x):
    return sqrt_lo(x)+F(1,SCALE)

def atan_partial(x, n):
    return sum(((-1)**k*x**(2*k+1)/ (2*k+1) for k in range(n)), F(0))

# Machin identity: tan(4 atan(1/5))=120/119; subtract atan(1/239)
# gives tangent 1 and angle in (0,pi/2). Even partial sums are lower.
pi_lo=16*atan_partial(F(1,5),10)-4*atan_partial(F(1,239),5)
pi_hi=16*atan_partial(F(1,5),11)-4*atan_partial(F(1,239),4)
assert F(314159,100000)<pi_lo<pi_hi<F(314160,100000)

def sin_lo(x): return x-x**3/6+x**5/120-x**7/5040

def sin_hi(x): return x-x**3/6+x**5/120

Bl=[F(3,16),F(3,5),F(19,20)]
Bu=[F(19,100),F(5,8),F(24,25)]
lo=[F(9,10),F(61,100),F(1,5)]
hi=[F(23,25),F(69,100),F(2,5)]
T=F(1,3)
for i in range(3):
    l=sin_lo((i+1)*pi_lo/7);u=sin_hi((i+1)*pi_hi/7)
    assert 0<l<u and Bl[i]<l*l and u*u<Bu[i]
    assert lo[i]**2<=1-Bu[i]
    assert hi[i]**2>=1-Bl[i]*(1-T*T)
sl=[b/(1-b*(1-T*T)) for b in Bl]
su=[b/(1-b) for b in Bu]
perm=[[0,1,2],[1,2,0],[2,0,1]]

def gate(c):
    n=sum(c)
    U=[prod(hi[j]**c[i] for i,j in enumerate(row)) for row in perm]
    L=[prod(lo[j]**c[i] for i,j in enumerate(row)) for row in perm]
    A=[sum(sl[j]*c[i] for i,j in enumerate(row)) for row in perm]
    B=[sum(su[j]*c[i] for i,j in enumerate(row)) for row in perm]
    delta=2*sum(U)
    if delta>=1:return False
    rat=max(B)/min(A)
    K=(1+rat)/(2*sqrt_lo(rat))
    varnum=sum(U[i]**2*U[j]**2*max(abs(B[i]-A[j]),abs(B[j]-A[i]))**2 for i in range(3) for j in range(i+1,3))
    varden=sum(L[i]**2*A[i] for i in range(3))**2
    K=min(K,sqrt_hi(1+varnum/varden))
    # Direct Taylor alternative.
    if delta*(n+F(n-1,2)*K)<1-delta:return True
    # Repeated-frequency triples (i,i,-2i), conjugates, and 12 distinct triples.
    C=F(0)
    for i in range(3):
        j=(i+1)%3
        C+=min((2+B[j]/A[i])*U[j],(2*B[i]+B[j])*U[i]/(2*sqrt_lo(A[i]*A[j])))
    C+=min(sum(B)*U[3-i-j]/sqrt_lo(A[i]*A[j]) for i in range(3) for j in range(i+1,3))
    err=F(3*n-1,2)*C+F(n-1,3)*K*delta**2/(1-delta)
    return err<1

if __name__=='__main__':
    total=0
    for n in range(23,45):
        count=0
        for i in range(n+1):
            for j in range(n-i+1):
                c=(i,j,n-i-j)
                assert gate(c), (n,c)
                count+=1
        assert count==comb(n+2,2)
        total+=count
        print('PASS n',n,'unsigned profiles',count,flush=True)
    assert total==comb(47,3)-comb(25,3)
    print('PASS total',total)
