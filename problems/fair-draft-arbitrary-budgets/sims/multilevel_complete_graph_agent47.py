#!/usr/bin/env python3
"""Exact diagnostics for Agent 47's split-deleted-tail budget theorem.

The finite sufficient bounds and all word defects use integers/Fraction.
Floating-point radicals appear only in the printed asymptotic constants.
The diagnostic is not a finite premise of the analytic theorem.
"""
from math import sqrt
from fractions import Fraction

def constants(n):
 D=(n-2)*(n+1);A=n*n-3*n+4;B=n*n-n+4
 z=(n+4)/(B+sqrt(B*B-A*(n+4)))
 C=(n+2)*(n+2-4*z+z*z)/(2*D)
 return z,C

def bounds(n,h,k):
 D=(n-2)*(n+1)
 a2=(n+3)*h*h+2*(n-3)*h*k-(n-2)*k*k+(3-n)*h+(n-2)*k
 b2=2*h+(n-1)*k*(k-1)
 c2=(n+2)*h*h-4*h*k+k*k+(4-n)*h-k
 T=min((n*a2+2*b2-4*n)//(2*D),(n+2)*(c2-4)//(2*D))
 return T,Fraction(a2,2),Fraction(b2,2),Fraction(c2,2)

def tail(n,h,k):
 B=list(range(n-1));I=n-1
 return (B+[I])*(h-k)+[I]*h+B*k

def word(n,h,k,T,Bh):
 B=list(range(n-1));I=n-1
 a=(T+Bh)//n;b=n*T//(n+2)
 assert 0<a<T and 0<b<T
 W=[]
 for r in range(1,T+1):
  block=B[::-1] if r<=b else B
  W.extend([I]+block if r<=a else block+[I])
 return W+tail(n,h,k)

def defect(W,i,j,h):
 cnt=W.count(j);ret=max(0,cnt-h);seen=0;H=0;Hs=[]
 for w in W:
  if w==i:H-=1
  elif w==j:
   seen+=1
   if seen<=ret:H+=1
  Hs.append(H)
 J=-10**20;v=0
 for w,H in zip(reversed(W),reversed(Hs)):
  J=max(J,H)
  v+=H if w==i or w==j else J
 return v,max(Hs)

def verify_tail(n,h,k):
 U=tail(n,h,k);T,A,B,C=bounds(n,h,k)
 for i in range(n):
  for j in range(n):
   if i==j:continue
   d,mx=defect(U,i,j,h)
   assert mx<=0,(n,h,k,i,j,mx)
   if i==n-1:
    assert d==-A,(n,h,k,i,j,d,A)
   elif j==n-1:
    exact=h-k+Fraction((n-1)*k*(k+1),2)-k*i
    assert d==-exact,(n,h,k,i,j,d,exact)
    assert -d>=B
   else:
    Fi=Fraction((n+2)*h*h-4*h*k+k*k,2)+h*(Fraction(n+2,2)-(i+1))-Fraction(k,2)
    assert d==-Fi,(n,h,k,i,j,d,Fi)
    assert -d>=C
 return n*(n-1)

if __name__=='__main__':
 cnt=0;words=0;maxdef=-10**20
 for n in range(3,13):
  z,C=constants(n)
  print('CONSTANT',n,'z',z,'T/h2',C,'normalized_budget_squared',1/C,flush=True)
  for h in [1,2,3,7,13,31]:
   for k in range(h+1):cnt+=verify_tail(n,h,k)
  for h in [13,31,61]:
   k=min(range(h+1),key=lambda k:-bounds(n,h,k)[0])
   T,A,B,Cx=bounds(n,h,k)
   if T<=2:continue
   W=word(n,h,k,T,B)
   for i in range(n):
    for j in range(n):
     if i==j:continue
     d,mx=defect(W,i,j,h);maxdef=max(maxdef,d)
     assert d<=0,(n,h,k,T,i,j,d)
   words+=1
   print('WORD',n,h,k,T,len(W),flush=True)
 print('PASS tail arcs',cnt,'full words',words,'max full defect',maxdef)
