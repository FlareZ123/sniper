#!/usr/bin/env python3
from HigherPowerFast53 import rows, extraction, short_cost
from collections import Counter
from math import isqrt
# m>=1600 is handled analytically.
assert 2*708**2>1000**2
# 7*(.27m-1)(.27m-2)/2+21 > (m+1)^2/4+1
# scaled polynomial positive coefficients in m=1600+u
A=14*27*27-10000;B=-14*27*300-20000;C=14*20000+84*10000-10000-40000
assert min(A,2*A*1600+B,A*1600**2+B*1600+C)>0
# kLz lower for a<=m/6: 2+[(.73m+1)^2-(m/6+1)^2]/2 > (m+1)^2/4+1
from fractions import Fraction as R
assert (R(73,100)**2-R(1,6)**2)/2>R(1,4)
assert R(73,100)-R(1,6)>R(1,2)
assert (R(73,100)-R(708,1000))*1600+2-R(708,1000)>36
assert (R(1600,6)+1)**2*9>(1601**2)/4+1

def main():
 c=Counter();bad=[]
 for k in range(2,21):
  for r,m,M in rows(k,1600):
   if r[0]<3 or m>M//(1<<r[0])-1:continue
   x=(r,m,M,(0,)*(k+1),0);Q=M//(1<<r[0]);c['profiles']+=1
   for j in range(1,k):
    cost=short_cost(r,m,M,j)
    if cost is not None and extraction(x,cost,1):c['short'+str(j)]+=1;break
   else:
    ell=2
    while ell*(ell-1)//2+3<=Q:ell+=1
    if ell<=m//2 and extraction(x,ell,1):c['antisymmetric']+=1;continue
    ell=isqrt(4*Q-1)
    if F(ell)<=Q:ell+=1
    if ell<m and extraction(x,ell,1):c['general']+=1;continue
    bad.append(x)
  print('k',k,c,'bad',len(bad),flush=True)
 assert c==Counter({'profiles':21533,'short2':9450,'short1':7798,'short3':2913,'antisymmetric':1210,'short4':162})
 assert not bad
 print('BAD',bad)
if __name__=='__main__':
 from Exponent16Complete53 import F
 main()
