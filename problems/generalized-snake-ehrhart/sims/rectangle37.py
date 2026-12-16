#!/usr/bin/env python3
"""Exact replay of weighted Legendre expansion and linear-coefficient consequences."""
from fractions import Fraction as F
from math import comb, factorial as f
from itertools import product

def mul(p,q):
 r=[F(0)]*(len(p)+len(q)-1)
 for i,x in enumerate(p):
  for j,y in enumerate(q):r[i+j]+=x*y
 return r

def H(a,b):return [comb(a,j)*comb(b,j) for j in range(min(a,b)+1)]
def power1minus(n):return [(-1)**j*comb(n,j) for j in range(n+1)]
def c(a,b,k):
 if not a<=k<=b:return F(0)
 return F((2*k+1)*f(k+a)*f(b-a)*f(b),f(a)*f(k-a)*f(b-k)*f(k+b+1))
def expansion(a,b):
 r=[F(0)]*(b+1)
 for k in range(a,b+1):
  for j,x in enumerate(mul(power1minus(b-k),H(k,k))):r[j]+=c(a,b,k)*x
 return r

def gaunt(m,n,k):
 if not abs(m-n)<=k<=m+n or (m+n+k)%2:return F(0)
 s=(m+n+k)//2
 return F((2*k+1)*f(2*s-2*m)*f(2*s-2*n)*f(2*s-2*k)*f(s)**2,f(2*s+1)*(f(s-m)*f(s-n)*f(s-k))**2)
def legmul(p,q):
 r=[F(0)]*(len(p)+len(q)-1)
 for m,x in enumerate(p):
  for n,y in enumerate(q):
   if x and y:
    for k in range(abs(m-n),m+n+1,2):r[k]+=x*y*gaunt(m,n,k)
 return r

def linear(blocks):
 A=sum(a for a,b in blocks);B=sum(b for a,b in blocks);N=A+B
 assert N
 h=[F(1)]
 for a,b in blocks:h=mul(h,H(a,b))
 direct=sum(F((-1)**j)*v/comb(N-1,j) for j,v in enumerate(h) if v)
 if A==0:return direct
 q=[F(1)]
 for a,b in blocks:q=legmul(q,[c(a,b,k) for k in range(b+1)])
 w=[c(0,A-1,k) for k in range(A)]
 integral=N*sum(q[k]*w[k]/(2*k+1) for k in range(min(len(q),len(w))))
 assert direct==integral>=0,(blocks,direct,integral)
 assert (direct==0)==(len(blocks)==1 and blocks[0][0]>0),blocks
 return direct

if __name__=='__main__':
 n=0
 for b in range(15):
  for a in range(b+1):
   p=H(a,b)+[0]*(b-a)
   assert expansion(a,b)==p and sum(c(a,b,k) for k in range(b+1))==1
   n+=1
 choices=[(a,b) for b in range(1,5) for a in range(b+1)]
 t=0
 for r in range(1,4):
  for blocks in product(choices,repeat=r):
   if sum(a+b for a,b in blocks)>14:continue
   linear(blocks);t+=1
 print('weighted expansions:',n,'ordinal sums:',t,'PASS')
