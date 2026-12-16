#!/usr/bin/env python3
from two_tangent_check import Field,prime_factors
from math import gcd
import sys
for q in map(int,sys.argv[1:]):
 p=prime_factors(q)[0];e=0;n=q
 while n%p==0:n//=p;e+=1
 K=Field(p,e);a=K.add;m=K.mul;s=K.sub;d=K.div;neg=K.neg
 n0=n1=n2=0
 for w in K.proj[1:]:
  E,D,C,B,A,_=K.minpoly(w)
  for b in K.F[1:]:
   u=d(b,E); aa=a(A,m(b,u)); rr=K.sum(B,neg(K.inv(u)),neg(m(u,D)),m(m(b,u),A))
   nroot=len(K.roots([rr,neg(aa),1]))
   if nroot==0:n0+=1
   elif nroot==1:n1+=1
   elif nroot==2:n2+=1
   else:raise AssertionError(nroot)
 h=int(p==5);T=q**5-q*q-q-2+h+(gcd(5,q-1)+gcd(5,q+1))//2
 assert n0+n1+n2==q**5-q
 assert n1==q**4-1+h
 assert n1+2*n2==T,(q,n0,n1,n2,T)
 print(q,n0,n1,n2,'T',T,'PASS',flush=True)
