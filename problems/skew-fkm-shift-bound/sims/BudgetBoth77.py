#!/usr/bin/env python3
"""Finite part of normalized-budget extension of AllSeparatedBoth77."""
from collections import Counter
from fractions import Fraction
from AllSeparatedBoth77 import data,transport

def verify(z,i,j,u,v):
 products,e,A,al,be=data(z,i,j,u,v)
 def pay(src,targets,m):
  return e[src][m]>=sum(transport(products[src],products[t],max(0,-e[t][m])) for t in targets if e[t][m]<0)
 assert all(e[t][m]>=0 for t,m in [(0,0),(0,1),(1,2),(2,2),(3,1),(4,0),(4,2),(5,0),(5,3)])
 assert all(e[t][3]>=0 for t in range(6))
 if not pay(0,[1,2],0) or not pay(5,[3],0) or not pay(0,[1,2,4,5],1):return False
 return pay(1 if al>=be else 2,[3,5],2)

def analytic():
 assert 4*2880<=11**4
 assert 6*24<=7*11**2
 assert 6*24<=2*40**2
 assert 30*(720+1872*40)<=40**4
 # Upper bounds on kappa(2 delta + 1 + 6/A) for A>=40, a<=3q.
 for delta,kappa in [(Fraction(5,21),1),(Fraction(3,7),Fraction(83,100)),(Fraction(5,7),Fraction(29,40)),(Fraction(45,49),Fraction(16,25)),(1,Fraction(61,100))]:
  assert kappa*(2*delta+1+Fraction(3,20))<=Fraction(29,15)
 assert 10*(2880+16*40**2)<=40**4
 assert 3*(720+32*120**3)<=120**4
 assert 18*(720+240*80**2)<=80**4
 assert 18*(720+1440*40)<=40**4

def finite():
 n=0;bad=[];ways=Counter()
 for q in range(4,42):
  cap=120 if q==4 else (80 if q==5 else 40)
  for z in range(2,q-1):
   for i in range(1,q-z):
    j=q-z-i
    for u in range(1,cap-q):
     for v in range(max(1,u+j-i),cap-q-u+1):
      a=q+u+v;P=q+u;R=q+v;p=P-i;r=R-j
      al=Fraction(p*q,P*(P+1));be=Fraction(q*r,R*(R+1))
      if al+be>1-Fraction(4,3*a):continue
      ok=verify(z,i,j,u,v);ways['hyperbolic' if u*v>=q*q else ('a>=3q' if a>=3*q else 'dense')]+=1;n+=1
      if not ok:bad.append((q,z,i,j,u,v))
 print('finite',n,'ways',dict(ways),'bad',len(bad));print(bad[:50]);assert not bad
if __name__=='__main__':analytic();finite()
