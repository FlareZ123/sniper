#!/usr/bin/env python3
"""Independent exact replays for residue, multiplicative forest, Schur results."""
from collections import Counter, defaultdict
from functools import lru_cache
from math import factorial, gcd, comb, prod, lcm, isqrt
from fractions import Fraction as F
import argparse
from check import size, trees, profile, record_poly, parts, star
from stem import stem
from factors import counts, factors, mul, check_relation, pruned
from brooms import residual, primitive, y_parameters
from schur import joint, partitions, char, coeff
from broom_schur import p1, p_times_h, S


def prime_mean(t,p):
 a=[int(0)]*(p+1)
 for i,v in enumerate(profile(t)):
  x=p*v;a[i]=x.numerator*pow(x.denominator,-1,p)%p
 v=t;ell=1
 while len(v)==1:v=v[0];ell+=1
 if v==():b=[0]*p+[1]
 else:
  def leaves(u):return 1 if not u else sum(map(leaves,u))
  L=leaves(t);b=[0]*(p+1)
  for d in range(ell):
   for j in range(L+1):b[p-d-j]+=(-1)**j*comb(L,j)
  b=[v%p for v in b]
 assert a==b,(t,p,a,b)

def check_small():
 # Prime-mean residue: independently computed beta-profile.
 nres=0
 for p in (2,3,5,7,11):
  for t in trees(p):prime_mean(t,p);nres+=1
 # Pruning recurrence cross-check against threshold recursion.
 nrec=0
 for n in range(1,9):
  for t in trees(n):
   a=[F(0)]*(n+1)
   for (i,j),v in record_poly(t):
    if i==0:a[j]=v
   assert tuple(a)==tuple(F(v,factorial(n)) for v in counts(t));nrec+=1
 # Long-arm residual formula, including b=1 quadratic.
 ny=0
 for k in range(1,5):
  for r in range(1,7):
   for b in range(1,min(3,r)+1):
    t=stem(tuple(sorted((stem((),r-1),)+((),)*b)),k-1)
    q=residual(k,r,b)
    for i in range(k):q=mul(q,[i,1])
    for i in range(b,r):q=mul(q,[k+i,1])
    assert tuple(q)==counts(t),(k,r,b,q,counts(t))
    if b==1:
     assert residual(k,r,1)==(k*(k+r),2*k,r+1)
     assert y_parameters(primitive(residual(k,r,1)))==(k,r)
    ny+=1
 # Schur coefficients, independent peeling/Murnaghan-Nakayama vs explicit
 # stem-star formula. Also validate all border-strip generation used by S.
 ns=0; nb=0
 for n in range(2,11):
  for b in range(n):
   a=n-b
   expected={mu:sum(s*int(nu==((b,) if b else ())) for nu,s in __import__('schur').strips(mu,a)) for mu in partitions(n)}
   assert all(p_times_h(a,b).get(mu,0)==v for mu,v in expected.items());nb+=1
  for k in range(1,n):
   m=n-k;t=stem(star(m+1),k-1);c=Counter()
   for q in range(m+1):
    d=Counter(S(k,q))
    for _ in range(m-q):d=p1(d)
    for mu,v in d.items():c[mu]+=comb(k+q-1,q)*v
   assert all(coeff(t,mu)==factorial(k-1)*factorial(m)*c[mu] for mu in partitions(n));ns+=1
 print('PASS prime-mean residues',nres,'pruning/threshold PGFs',nrec,'long-arm residuals',ny,'Schur stem formulas',ns,'border-strip checks',nb)


def verify_broom(nmax):
 # Independent all-partition recurrence, all possible stem-stars to nmax.
 good=[];checked=0
 for k in range(1,nmax):
  c=S(k,0)
  for m in range(1,nmax-k+1):
   c=p1(c)
   for mu,v in S(k,m).items():c[mu]+=comb(k+m-1,m)*v
   pos=all(v>=0 for v in c.values())
   want=(k==1 or m==1 or (k==2 and m>=8 and m%2==0))
   assert pos==want,(k,m,pos,min(c.values()))
   if pos:good.append((k,m))
   # Explicit negative hook formulas for the general proof.
   if k>=2 and m>=3 and m%2:
    h=(k,)+(1,)*m
    v=(k-1)+sum((-1)**q*comb(k+q-1,q) for q in range(m+1))
    assert c[h]==v<0
   if k>=3 and m%2==0 and m>=4:
    h=m//2
    C=lambda n,r:comb(n,r) if 0<=r<=n else 0
    v=1+(k-1)*m+k*(k-1)-sum((C(k-2,2*j)+2*C(k-2,2*j-1))*comb(k+h-j-1,h-j) for j in range(h+1))
    assert c[(k+1,)+(1,)*(m-1)]==v
    if k>=4 or m>=6:assert v<0
   checked+=1
 print('PASS stem-star classification',checked,'parameter pairs through order',nmax,'including',len(good),'positive')

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--schur-order',type=int,default=24);a=p.parse_args()
 check_small();verify_broom(a.schur_order)
