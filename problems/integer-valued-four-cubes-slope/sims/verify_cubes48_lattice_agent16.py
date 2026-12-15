#!/usr/bin/env python3
"""Exact degree-48 3-adic Mahler-lattice reduction (stdlib only)."""
from fractions import Fraction as F
from math import comb,ceil,factorial
from itertools import product
D=48; INF=10**9
def vp(n):
 if n==0:return INF
 n=abs(n);v=0
 while n%3==0:n//=3;v+=1
 return v
def val(a):return INF if not a else vp(a.numerator)-vp(a.denominator)
B=[[F(1)]]
for j in range(1,D+1):
 f=[F(0)]*(j+1)
 for k,a in enumerate(B[-1]):f[k]-=a*(j-1)/j;f[k+1]+=a/j
 B.append(f)
B=[f+[F(0)]*(D+1-len(f)) for f in B]
def block_basis(t,strong):
 J=list(range(9*t,min(D+1,9*t+9)))
 residues=[] if t==0 else [0,1]
 if strong and t>=3:residues += [2,8]
 rows=[[int(i==j) for i in J] for j in J]
 for a in residues:
  z=[sum(comb(a,j-9*t)*c for j,c in zip(J,row))%3 for row in rows]
  p=next((i for i,x in enumerate(z) if x),None)
  if p is None:continue
  for i in range(len(rows)):
   if i!=p:
    c=z[i]*z[p]%3;rows[i]=[x-c*y for x,y in zip(rows[i],rows[p])]
  rows[p]=[3*x for x in rows[p]]
 for row in rows:
  assert all(sum(comb(a,j-9*t)*c for j,c in zip(J,row))%3==0 for a in residues)
  yield [sum((c*B[j][k] for j,c in zip(J,row)),F(0)) for k in range(D+1)]
strong=[f for t in range(D//9+1) for f in block_basis(t,True)]
weak=[f for t in range(D//9+1) for f in block_basis(t,False)]
assert len(strong)==len(weak)==D+1
v=[min(val(f[k]) for f in strong) for k in range(D+1)]
w=[min(val(F(int(k==1))+3*B[9][k]),*(1+val(f[k]) for f in weak)) for k in range(D+1)]
candidates=sorted({F(a,k) for k in range(3,D+1) for a in range(1,-v[k]+1) if F(a,k)>F(4,3) and F(a,k).denominator%3==0})
remaining=[]
for s in candidates:
 e=s.denominator;m=ceil(s)
 U={k//e for k in range(e,D+1,e) if v[k]+s*k<=0}
 M={a+b for a in U for b in U}|{a+b+c for a in U for b in U for c in U}
 V={3*k//e for k in range(1,D+1) if (s*k-F(1,3)).denominator==1 and max(w[k],-1 if k==1 and m==2 else 2-m*k)+s*k<=F(1,3)}
 if M&V:remaining.append((s,sorted(U),sorted(M&V)))
assert remaining == [(F(17,12),[1],[2]),(F(14,9),[1],[2]),(F(5,3),[1,2],[5])], remaining
T=vp(factorial(D)); mod=3**(T+1)
def encode(f):
 return [a.numerator*3**(T-vp(a.denominator))*pow(a.denominator//3**vp(a.denominator),-1,mod)%mod for a in f]
def leading_support(s):
 rows=[encode(f) for f in strong]
 for k in range(1,D+1):
  b=T+ceil(-s*k)
  if b<=0:continue
  q=3**b
  p=min(range(len(rows)),key=lambda i:vp(rows[i][k]%q))
  z=vp(rows[p][k]%q)
  if z>=b:continue
  d=3**z;scale=q//d;pivot=rows[p];inv=pow(pivot[k]//d,-1,scale)
  for i,r in enumerate(rows):
   if i!=p:
    assert r[k]%d==0
    c=r[k]//d*inv%scale
    if c:rows[i]=[(a-c*x)%mod for a,x in zip(r,pivot)]
  rows[p]=[a*scale%mod for a in pivot]
 out=[]
 for k in range(1,D+1):
  b=T+ceil(-s*k)
  if b<0:continue
  assert all(r[k]%3**b==0 for r in rows)
  if any(r[k]//3**b%3 for r in rows):out.append(k)
 return out
assert leading_support(F(17,12)) == list(range(1,11))
assert leading_support(F(14,9)) == list(range(1,9))
assert leading_support(F(5,3)) == list(range(1,9))
print('PASS: degree-48 exact Mahler lattice leaves only slope 5/3')
for s in (F(17,12),F(14,9),F(5,3)):
 print('simultaneous',s,leading_support(s))
