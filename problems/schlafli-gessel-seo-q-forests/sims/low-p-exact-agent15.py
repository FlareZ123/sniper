#!/usr/bin/env python3
"""Exact rational constants and permanent-exclusion polynomials for p in [5/8,3/4]."""
from fractions import Fraction as F
from math import comb
from functools import reduce
import sympy as s
p,L=s.symbols('p L')
a,b=F(5,8),F(3,4)
M=2**30; dmax=8; Z=8
S=1+2/a+2+2*b**3/(1-b)
for N in (56,64,88):
 r=2*Z*(2*N+3)*b**(2*N-5)*S+4*M*b**((N//2+1)**2)
 rp=2*(2*N+3)*b**(2*N-5)*S+4*M*dmax*b**((N//2+1)**2)
 assert Z*(2*N+3)*b**(N-5)<F(1,2)
 if N==56: assert r<F(1,10**9)
 if N==64: assert r<F(1,2**36)
 if N==88: assert r<F(1,2**56) and rp<F(1,2**59)
C=reduce(lambda x,j:x*(1-b**(2*j)),range(1,121),F(1))*(1-b**242/(1-b*b))
D=reduce(lambda x,j:x*(1-b**(2*j+1)),range(120),F(1))*(1-b**241/(1-b*b))
assert C>F(1,8) and C*D*D>F(1,1024)
assert 1+2*(b+b**4/(1-b**5))<4
assert 64*b**338/(1-b**54)<F(1,2**120)
for n in range(2,10):
 x=max(a**(n-5),b**(n-5)); assert (1+Z*x)**(n-1)<M and (n-1)*x<=8
assert 9*8*b**5<20 # log(2)>2/3 gives log M>20
assert F(1,2**12)*F(1,1024)>F(1,10**9)
assert F(1,2**9)*F(1,1024)-F(1,10**9)>F(1,2**20)
assert F(1,2**20)*F(1,1024)>F(1,2**36)
print('tail and Gaussian constants PASS')

def poly_det(m):
 d=max(0,2*m-6)
 v=[s.Poly(p**((d-max(k-4,0))*k)*(L*p**max(k-4,0)+p**max(4-k,0))**k,L,p) for k in range(2*m-1)]
 dp={0:s.Poly(1,L,p)}
 for i in range(m):
  nxt={}
  for mask,h in dp.items():
   for j in range(m):
    if mask>>j&1:continue
    z=mask|1<<j
    term=h*v[i+j]*(-1 if (mask>>(j+1)).bit_count()&1 else 1)
    nxt[z]=nxt.get(z,s.Poly(0,L,p))+term
  dp=nxt
 f=dp[(1<<m)-1]
 k=min(j for (i,j),c in f.terms());f=s.Poly.from_dict({(i,j-k):c for (i,j),c in f.terms()},L,p)
 g=s.Poly(1-p,L,p);r=0
 while True:
  q,rem=f.div(g)
  if rem:break
  f=q;r+=1
 print('normalized',m,k,r,f.degree(L),f.degree(p),len(f.terms()))
 return f

def basis(n,a,b):
 return [[sum(F(comb(i,j)*comb(k,j),comb(n,j))*a**(k-j)*(b-a)**j for j in range(min(i,k)+1)) for k in range(n+1)] for i in range(n+1)]

def bern(cs,degree,a,b):
 B=basis(degree,a,b)
 return [sum(F(c)*B[i][k] for k,c in cs.items()) for i in range(degree+1)]

def check_ray(f,z,a=a,b=b):
 D,E=f.degree(L),f.degree(p);f=f.as_dict();count=0
 for k in range(D+1):
  cs={}
  for (i,j),c in f.items():
   if i>=k:cs[j]=cs.get(j,0)+c*comb(i,k)*z**(i-k)
  v=bern(cs,E,a,b);assert max(v)<0;count+=len(v)
 print('ray',z,'negative coefficients',count,'PASS')

def check_box(f,l,h,a=a,b=b):
 D,E=f.degree(L),f.degree(p);B=basis(E,a,b);A=basis(D,F(l),F(h))
 U=[[F(0)]*(E+1) for i in range(D+1)]
 for (i,j),c in f.terms():
  for k in range(D+1): U[k][j]+=int(c)*A[k][i]
 W=[[sum(U[k][j]*B[m][j] for j in range(E+1)) for m in range(E+1)] for k in range(D+1)]
 assert max(max(r) for r in W)<0
 print('box',l,h,'negative coefficients',(D+1)*(E+1),'PASS')

D4,D5=poly_det(4),poly_det(5)
check_ray(D4,16)
check_box(D5,10,16)

# Positive-coefficient Taylor band: raw Gaussian-normalized moments, z<=26.
a,b=F(3,4),F(13,16);Z=26;M=2**60;dmax=2
C=reduce(lambda x,j:x*(1-b**(2*j)),range(1,257),F(1))*(1-b**514/(1-b*b))
D=reduce(lambda x,j:x*(1-b**(2*j+1)),range(256),F(1))*(1-b**513/(1-b*b))
assert C>F(1,16) and C*D*D>F(1,2**15)
assert 1+2*(b+b**4/(1-b**5))<4
assert 256*b**578/(1-b**70)<F(1,2**160)
assert all((n-1)*b**n<=F(3,2) for n in range(2,8))
assert F(7,6)*b<1 and Z*F(3,2)<40
S=3+2*b*b/(1-b**4)
for N in (88,104,160):
 assert Z*(2*N+3)*b**(3*N//2)<F(1,2)
 assert b**(N+3)<F(1,2)
 r=2*Z*(2*N+3)*b**(2*N)*S+4*M*b**((N//2+1)**2)
 rp=2*(2*N+3)*b**(2*N)*S+4*M*dmax*b**((N//2+1)**2)
 if N==88:
  assert F(1,2**27)>r and F(1,2**21)-r>F(1,2**22)
 if N==104:assert F(1,2**35)>r
 if N==160:assert 16*r<F(1,2**75) and 16*rp<F(1,2**80)
assert b*b<F(3,4)
print('high-p tail and Gaussian constants PASS')
check_ray(D4,20,a,b)
check_box(D5,10,20,a,b)
