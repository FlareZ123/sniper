#!/usr/bin/env python3
"""Exact boundary certificates. All comparisons are rational/integer.
Analytic completeness and propagation are proved in the adjacent Markdown note.
"""
from fractions import Fraction as F

LASTS = {2:11,3:25,4:43,5:69,6:99,7:135,8:176,9:223,
         10:275,11:335,12:397,13:467,14:542,15:623,16:709,
         17:799,18:897,19:999} # indexed by q=k-1

def criterion(q,n):
    z=F(1,q); rho=1-z;p=1-z*z;s=q-1;k=q+1
    M=n//2
    G=lambda j:p**(j//2)+p**((j+1)//2)
    D0=2*G(M)-2+2*s*(rho**(n//2)+rho**((n+1)//2))-(4*k-6)*rho**n
    if n%2==0 or n==1: return (D0,)
    C=2-z; D=C-z*z
    w1=s+z; w2=s*rho+z
    D1=-2+z+D*G(M-1)+w1*rho**(M+1)+w2*(rho**(M-1)+2*rho**M)+rho**(2*M)*((s-1)*(s-2)*rho+2*(s-1)-k*(k-1)*rho)
    return D0,D1

def boundary(q,n):
    z=F(1,q);rho=1-z;p=1-z*z;R=rho**n;k=q+1
    tests=0; pn=p**n
    for d in range(3,k+1):
        for j in range(q+1):
            U=0 if j==0 else (j-1)*d+1
            if U>min(n*min(d,k-d),d*q-1): continue
            x=F(U,d*q); target=(1+(d-1)*R-x)/d
            if target<=0:continue
            assert rho**(4*j)*pn>=target**4,(q,n,d,U)
            tests+=1
    for U in range(3,2*q):
        target=(1+R-F(U,2*q))/2
        assert rho**(2*U)*p**(n-(U+1)//2)>=target**4,(q,n,U)
        tests+=1
    target=(1+R-z)/2
    assert rho**4*p**(n-2)>=target**4,(q,n,"L=2")
    tests+=1
    if n%2==0:
        assert rho**4*p**(n-1)>=target**4,(q,n,"J=1")
        tests+=1
        assert ((2-z)*(1-z**3/2))**4*p**(n-1)>=(1+R-z/2)**4,(q,n,"L=1")
        tests+=1
    assert min(criterion(q,n))>=0,(q,n,"boundary")
    assert min(criterion(q,n+1))<0,(q,n,"witness")
    assert (1+z)**(n+1-q)>k*k,(q,n,"propagation")
    return tests

if __name__=="__main__":
    total=0
    for q,n in LASTS.items():
        tests=boundary(q,n); total+=tests
        print("k =",q+1,"last equality =",n,"AM-GM inequalities =",tests,
              "boundary equality / next failure / propagation: PASS")
    print("All",len(LASTS),"rows pass;",total,"exact AM-GM comparisons.")
