#!/usr/bin/env python3
"""Exact identity diagnostics for the all-integer base-change theorem."""
from functools import lru_cache
import sympy as s
q,X,B,r=s.symbols('q X B r')
@lru_cache(None)
def N(k,d=1):return s.prod(X-q**(d*h) for h in range(k))
@lru_cache(None)
def g(k,d=1):return q**(d*k*(k-1)//2)*s.prod(q**(d*h)-1 for h in range(1,k+1))
@lru_cache(None)
def P(i,k,d=1):
 if not 0<=k<=i:return s.S.Zero
 if i==0:return s.S.One
 return s.expand(q**(d*k)*P(i-1,k,d)+P(i-1,k-1,d))
def expand_basis(p,degree,d):
 p=s.Poly(p,X); a=[0]*(degree+1)
 for k in range(degree,-1,-1):
  a[k]=s.expand(p.nth(k));p-=s.Poly(a[k]*N(k,d),X)
 assert p.is_zero
 return a
def check(a,b):assert s.expand(a-b)==0
n=7; count=0
for d in range(1,6):
 T=[expand_basis(N(k),k,d)+[s.S.Zero]*(n-k) for k in range(n+1)]
 for i in range(n+1):
  for k in range(i+1):
   check(P(i,k,d),sum(P(i,j)*T[j][k] for j in range(i+1)));count+=1
 for k in range(1,4):
  U=expand_basis(N(k,d).subs(X,X**d),d*k,1)
  for j in range(min(n,d*k)+1):
   check(U[j]*g(j),g(k,d)*T[j][k]);count+=1
 for q0 in (2,3):
  t=s.Matrix([[v.subs(q,q0) for v in row] for row in T]);p=s.Matrix([[P(i,j).subs(q,q0) for j in range(n+1)] for i in range(n+1)])
  m=t*s.diag(*[g(k,d).subs(q,q0) for k in range(n+1)])*t.T
  assert p*m*p.T==s.Matrix([[(q0**d)**(i*j) for j in range(n+1)] for i in range(n+1)]);count+=1
 rows=[s.expand(N(k)) for k in range(n+1)]
 for i in range(n+1):
  check(rows[i],N(i,d));count+=1
  unmatched=[h for h in range(d*i) if h%d]
  for k in range(min(n,i+len(unmatched)),i,-1):
   h=unmatched[k-i-1];w=q**(d*i)-q**h
   rows[k]=s.expand(rows[k]-w*rows[k-1])
   assert all(v>=0 for v in s.Poly(s.expand((w*(1+B*(q**(k-1)-1))).subs(q,1+r)),B,r).coeffs());count+=1
print('all-power duality, Gram, and weighted elimination:',count)
N0=7; A=s.zeros(N0);C=s.zeros(N0)
for i in range(N0):
 A[i,i]=C[i,i]=q**i
 if i:A[i,i-1]=q**(i-1)*(q**i-1)
 if i+1<N0:C[i,i+1]=1
D=C*A-q*A*C
assert all(s.expand(D[i,j])==0 for i in range(N0-1) for j in range(N0-1))
print('q-commutation identities:',(N0-1)**2)
check(6+15*q+10*q*q+q**5,(1+q)**3*(q*q-3*q+6))
check((q*q-3*q+6).subs(q,1+r),4-r+r*r)
print('normalization obstruction: PASS')
