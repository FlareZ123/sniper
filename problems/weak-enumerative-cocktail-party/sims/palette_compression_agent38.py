"""Exact scalar replay for Agent38 palette compression and matching bound."""
from fractions import Fraction as F
from math import comb, factorial, prod

def P(m,k):
    if k<m: return 0
    return sum(comb(m,j)*factorial(k)//factorial(k-2*m+j)
               for j in range(max(0,2*m-k),m+1))

def bound(m,k,d,h):
    return ((k-d)*P(m-1,k-1)*F(k,k-1)**h
        +(k*k-k+d)*P(m-1,k-2)*F(k,k-2)**(h-1))

expected={(6,7):F(97,90),(7,8):F(1853,1764),(7,9):F(38781,34048),
          (8,9):F(1623,1568),(9,10):F(216865,186624),
          (10,11):F(207493,182250),(10,12):F(3221208,2708585),
          (11,12):F(74601,66550)}
for s in (1,2,3):
    found={}
    for k in range(1,2*s*(s-1)+1):
        for m in range(6,k):
            if k>=2*m-4: continue
            h=(k+s-1)//s
            if h>2*m*s//(k+s): continue
            z=bound(m,k,s,h)/P(m,k)
            assert z>1,(m,k,s,h,z)
            found[m,k]=z
    assert found==(expected if s==3 else {}),(s,found)
print("palette surplus <=3: eight exact ratios PASS")

for m in range(2,8):
    k=m if m>=4 else m+1
    L=F(k**(2*m))*F(k-1,k)**(2*m*(k-1))
    if k>m: L/=F(k-m,k)**(2*(k-m))
    U=prod(range(k-m+1,k+1))*(k-m+1)**m
    assert L>U,(m,k,L,U)
print("stable matching endpoint inequalities: six exact comparisons PASS")
