#!/usr/bin/env python3
"""Exact r=11 necessary-condition sieve; standard library only."""
from fractions import Fraction as F
from math import comb,isqrt
from functools import lru_cache
R=11
primes=[p for p in range(2,1372) if all(p%d for d in range(2,isqrt(p)+1))]
def smooth(m):
 h=m
 for p in (2,3,5,7,11):
  while h%p==0:h//=p
 return m//h
def roots2(m):
 return [b for b in range(m//2+1) if sum((-1)**j*comb(b,j)*comb(m-b,R-j) for j in range(R+1))==0]
@lru_cache(None)
def roots3(m):
 out=[]
 for c in range(m//3+1):
  for b in range(c,(m-c)//2+1):
   a=m-b-c;res=[0,0]
   for k in range(R//3+1):
    n=R-3*k
    for j in range(n+1):
     x=comb(c,k)*comb(a-c,n-j)*comb(b-c,j)
     if j%3==0:res[0]+=x
     elif j%3==1:res[1]+=x
     else:res[0]-=x;res[1]-=x
   if res==[0,0]:out.append((a,b,c))
 return out
def cutoff():
 c=[F(1)]
 for n in range(1,R+1):c.append(F(37,n)*(c[-1]-sum(c[:-1])))
 assert min(c)>0
 for m in range(397,1372):
  k=10;C=comb(m,k)
  beta=F(4*k,m)+sum(F(4**d*comb(m,2*d-R)*comb(m-2*d,k-d),comb(2*d,2*d-R)*C) for d in range(R//2+1,k+1))
  assert (1-beta)*C>comb(46,10)**2,m
 print('Newton/packing cutoff m<397')
def order(g,p):
 x=g;n=1
 while x!=1:x=x*g%p;n+=1
 return n
def resonance(m):
 for p in primes:
  if p<=R or m%p!=1:continue
  c=m//p
  if not 1<=c<=min(p-2,R//2):continue
  L=order(R*pow(R-1,-1,p)%p,p);d=(p-1)//L
  if L>=3 and (d==1 or (L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1))):return p
def mixed_nr(m,p,q):
 assert m%q==0 and R%q and p>R
 return all(sum((-1)**l*comb(m//q,l)*pow(R-l*q,k-1,p) for l in range(R//q+1))%p for k in range(1,p))
def scalar_nr_through(m,p,K):
 j=m%p
 return all(sum((-1)**l*comb(j,l)*pow(R-l,k-1,p) for l in range(j+1))%p for k in range(j+1,K+1))
def sparse(m,p,q):
 c,j=divmod(m,p);K=m//q+j-1
 return 1<=c<p and 1<=j<R and K<p-1 and comb(m,R)%(p*p)!=0 and mixed_nr(m,p,q) and scalar_nr_through(m,p,K)
def main():
 cutoff();small=[];large=[];res=[]
 for m in range(22,397):
  N=comb(m,R);d=smooth(m)
  if d<m and (d<=R//2 or any(smooth(m-j)!=m-j for j in range(1,R))):continue
  if N%2==0 and not roots2(m):continue
  if N%3==0 and not roots3(m):continue
  small.append(m)
  if resonance(m):continue
  large.append(m)
  for q in (2,3):
   if m%q or N%q:continue
   if q==2 and roots2(m)!=[m//2]:continue
   if q==3 and roots3(m)!=[(m//3,)*3]:continue
   for p in primes:
    if p>R and N%p==0 and sparse(m,p,q):
     res.append((m,p,q));break
   else:continue
   break
 print('small-prime and smoothness survivors',len(small),small)
 print('one-exception resonance survivors',len(large),large)
 print('mixed sparse exclusions',res)
 remaining=[m for m in large if m not in {a for a,_,_ in res}]
 assert remaining==[22,25,28,40,50,100,112,126,128,144,154,175,176,200,210,256,280,288,308,324,330,352,392]
 print('residual',remaining)
 return large,res
if __name__=='__main__':main()
