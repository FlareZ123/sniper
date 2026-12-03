"""Exact small degree-pattern and constant checks for unrestricted lower bound 31."""
from fractions import Fraction as F
from itertools import product

survivors=[]
tested=0
for c in product(range(11),repeat=4):
    if sum(c)!=10 or c[3]==0:
        continue
    tested+=1
    K=sum((j+1)*v for j,v in enumerate(c))
    L=sum((j+1)**2*c[j] for j in range(3))
    h=c[3]
    lo=max(F(9), F(K*K,100))
    hi=min(F(16),F(2*K,5))
    if hi<=9 or hi<lo:
        continue
    B=54+L+18*h
    C=-6*L-144*h
    z=min(hi,max(lo,F(B,18)))
    if -9*z*z+B*z+C>=0:
        survivors.append(c)
assert survivors==[(0,0,0,10),(0,0,9,1),(0,1,8,1)]
assert tested==220
assert F(179,63)**2>8
assert F(14,5)**4-6*F(14,5)**2-3>0
print("PASS", tested, "patterns; exact survivors:", survivors)
