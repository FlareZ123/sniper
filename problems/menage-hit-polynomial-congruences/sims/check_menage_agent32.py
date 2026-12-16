#!/usr/bin/env python3
"""Exact symbolic and integer diagnostics; all proof arguments in the accompanying note."""
import sympy as sp
from math import comb, factorial
from fractions import Fraction
from functools import lru_cache

n,j,r=sp.symbols('n j r')
c181=[3*(2111*n-8303)*(n-4)*(2*n-9)**2,
      -(n-3)*(25332*n**4-377236*n**3+1898681*n**2-3320738*n+484000),
      -2*(n-4)*(12140*n**4-118152*n**3+337063*n**2-377436*n+225720),
      1052*n**5-40656*n**4+266063*n**3-549153*n**2+49850*n+655200,
      (263*n+640)*(n-3)*(2*n-7)**2]
c185_4=[(241*n-1066)*(2*n-11)*(n-5)**2,
        -482*n**5+10099*n**4-79756*n**3+285961*n**2-426904*n+149292,
        -(2*n-9)*(n-3)*(248*n**3-2229*n**2+5065*n-7134),
        -14*n**5-49*n**4-619*n**3+13174*n**2-51690*n+61248,
        -(n-3)*(n-4)*(7*n-87)*(2*n-7)]
c185_6=[4*(210968408*n**2-1603518486*n+2343057493),
        -843873632*n**3-4039256254*n**2+144382575631*n-553812368850,
        10453330198*n**3-175111274403*n**2+798927275864*n-639098546595,
        10059264970*n**3-98879552663*n**2+170576803994*n-134993524720,
        470894110*n**3-5178116941*n**2+108179055193*n-215961878286,
        1708832970*n**3-29554327949*n**2+137453332457*n-152801514054,
        3*(569610990*n**2-3742686463*n+4740040723)]

def basis(i,d,r):
    return (-1)**i*(n-i)*sp.prod(n-j-r-k for k in range(i))*sp.prod(n+j-l for l in range(i+1,d+1))

def L(P,d,r):
    return -(n-j-r)*(n+j-d)*P.subs(j,j+1)/2-(2*j-1)*P

def cert(r,cs):
    d=len(cs)-1
    R=sp.expand(sum(c*basis(i,d,r) for i,c in enumerate(cs)))
    P=sp.Integer(0)
    for q in reversed(range(d-1)):
        P+=2*sp.Poly(R-L(P,d,r),j).coeff_monomial(j**(q+2))*j**q
    assert sp.expand(R-L(P,d,r))==0 and P.subs(j,0)==0
    return sp.factor(P)

def uniform(n,r):
    h=n-r; x=n+h
    return (-2*h*(2*h-1)/(n*(x-3)*(x-2)*(x-1)),
      (h**3+2*h*h*n-h*h+h*n*n-13*h*n+12*h+6*n-6)/((n-1)*(x-4)*(x-3)*(x-1)),
      (h*h*n-3*h*h+2*h*n*n-5*h*n+3*h+n**3-14*n*n+39*n-30)/((n-2)*(x-5)*(x-3)*(x-2)),
      2*(2*n-5)/((x-5)*(x-4)*(x-3)))

@lru_cache(None)
def hit(n,r):
    return sum((-1)**(n-r+j)*factorial(j)*(comb(n+j,2*j)+comb(n+j-1,2*j))*comb(n-j,r) for j in range(n-r+1))

def hitmod(n,r,mod):
    f=1; v=0
    for j in range(n-r+1):
        v=(v+(1 if (n-r+j)%2==0 else -1)*f*(comb(n+j,2*j)+comb(n+j-1,2*j))*comb(n-j,r))%mod
        f=f*(j+1)%mod
        if not f: break
    return v

def main():
    cc=uniform(n,r)
    assert sp.cancel(L(2*j,3,r)-sum(c*basis(i,3,r) for i,c in enumerate(cc)))==0
    for rr,cc1 in [(4,c181),(5,c185_4),(5,c185_6)]:
        print("certificate",rr,len(cc1)-1,cert(rr,cc1))
        for nn in range(rr+len(cc1)-1,70):
            assert sum(c.subs(n,nn)*hit(nn-i,rr) for i,c in enumerate(cc1))==0
    assert [hit(x,4) for x in range(4,10)]==[2,15,60,469,3660,32958]
    assert [hit(x,5) for x in range(5,11)]==[2,24,140,1232,11268,115056]
    # Substitution of symbolic rational coefficients keeps the check exact.
    for rr in range(20):
        for nn in range(max(rr,1)+3,65):
            assert sum(c.subs({n:nn,r:rr})*hit(nn-i,rr) for i,c in enumerate(cc))==0
    count=0
    for p in (3,5,7,11,13,17,19):
        for rr in range(p):
            for s in (1,2,3):
                for m in range(1,7):
                    mod=p**(m*s-(m+1)//2)
                    if mod==1: continue
                    for nn in (max(1,rr),max(1,rr)+1,p+rr+1,p*p+rr+1):
                        assert sum(comb(m,i)*hitmod(nn+i*p**s,rr,mod) for i in range(m+1))%mod==0
                        count+=1
    assert count==5100
    for rr in range(1,20,2):
        for nn in range(rr,65): assert hitmod(nn,rr,2)==0
    print("PASS: symbolic and exact finite diagnostics,",count,"congruence cases")

if __name__=="__main__": main()
