"""Exact leading-chain recurrence and centered coefficient transfer.
Requires Python 3 and sympy only for symbolic zeta output.
"""
from fractions import Fraction as Q
from math import factorial,comb,prod
import sys

def norm(a):
 a=list(a)
 while len(a)>1 and a[-1]==0:a.pop()
 return tuple(a)
def add(a,b):return norm([(a[i]if i<len(a)else 0)+(b[i]if i<len(b)else 0)for i in range(max(len(a),len(b)))])
def mul(a,b):
 c=[Q(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return norm(c)
def scale(a,c):return norm([c*x for x in a])
def diff(a):return norm([i*a[i]for i in range(1,len(a))]or [Q(0)])
def dop(a,h):return add(diff(a),scale(a,h))
def inv(a,h):
 assert h!=0
 res=(Q(0),);v=scale(a,Q(1)/h)
 while v!=(Q(0),):res=add(res,v);v=scale(diff(v),-Q(1)/h)
 return res

def singular(N):
 s=[(Q(1),),(Q(0),Q(1,4))]
 for n in range(2,N+1):
  a=(Q(0),)
  for i in range(1,n):a=add(a,mul(s[i],s[n-i]))
  for e in range(1,n+1):
   def D(i):
    p=s[i]
    for r in range(e):p=dop(p,Q(1,2)-i-r)
    return p
   b=(Q(0),)
   for i in range(n-e+1):b=add(b,mul(D(i),D(n-e-i)))
   for r in range(1,e+1):b=inv(b,1-n-e+r)
   a=add(a,scale(b,Q((-4)**e,factorial(e+1))))
  s.append(scale(a,Q(-1,2)))
 return s[:N+1]

def transfer(S):
 import sympy as sp
 F=[sp.S.One]
 for c,s in enumerate(S[1:],1):
  k=[0,2*sum(sp.Rational(1,2*j+1)for j in range(c-1))]
  for r in range(2,c+1):
   k.append(-factorial(r-1)*((2**r-1)*sp.zeta(r)-2**r*sum(sp.Rational(1,(2*j+1)**r)for j in range(c-1))))
  mu=[sp.S.One]
  for n in range(1,c+1):mu.append(sp.expand(sum(comb(n-1,j-1)*k[j]*mu[n-j]for j in range(1,n+1))))
  F.append(sp.expand(-sp.Rational(2**c,prod(range(1,2*c-2,2)))*sum(sp.Rational(v.numerator,v.denominator)*x for v,x in zip(s,mu))))
 L=[sp.S.Zero]
 for n in range(1,len(F)):
  L.append(sp.expand(F[n]-sum(j*L[j]*F[n-j]for j in range(1,n))/n))
  print('F',n,F[n],'logF',L[n])
  if n>=2:
   rational=sp.simplify(L[n]-(-1)**(n+1)*(1-sp.Rational(1,2**n))*sp.zeta(n)/n)
   assert rational.is_Rational
 if len(F)>2:assert sp.simplify(F[2]-(sp.Rational(2,3)-sp.pi**2/16))==0
 if len(F)>3:assert sp.simplify(F[3]-(7*sp.zeta(3)/24-sp.Rational(151,432)))==0
 if len(F)>4:assert sp.simplify(F[4]-(sp.Rational(30833,64800)-sp.pi**2/24-sp.pi**4/1536))==0
 return F,L

if __name__=='__main__':
 N=int(sys.argv[1])if len(sys.argv)>1 else 8
 S=singular(N)
 for n,s in enumerate(S):print('s',n,[str(v)for v in s])
 transfer(S)
