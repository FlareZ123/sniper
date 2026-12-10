from fractions import Fraction as FQ
from math import gcd,lcm,prod,comb
from functools import lru_cache
from orderfive70 import divisors,C,factor,group_types,rootcount,exactord
from review_mixed_three70 import mu

def binom(m,s):return 1 if m==1 else C(m-2,s)
@lru_cache(None)
def M(H,d):return sum(abs(mu(d//t))*rootcount(H,t) for t in divisors(d))
@lru_cache(None)
def phi(n):return prod((p-1)*p**(a-1) for p,a in factor(n))

def bound(m,s,F,H):
 e=lcm(*H);js=FQ(0)
 for f in divisors(F):
  for d in divisors(e):
   if f*d==1:continue
   js+=min(FQ(4*f,5),FQ(s+1,d))*M(H,d)*binom(m//(f*d),s//(f*d))
 ks=2*e*min(FQ(4*F*phi(e),5),s+1)*binom(m//(F*e),s//(F*e))
 return js,ks

def sieve():
 ct=0;rr=[];cttypes=0
 for m in range(7,3072,2):
  if m%3==0:continue
  F=1;H=m
  while H%5==0:H//=5;F*=5
  if H==1:continue
  for s in range(2,min((m-1)//2,7 if m>=64 else m)+1):
   ct+=1;A,B=C(m-2,s),C(m-2,s-1)
   for hs in group_types(H):
    cttypes+=1;j,k=bound(m,s,F,hs)
    fi=A+B<=50*j;fo=A<=5*(j+k)
    if fi or fo:rr.append((m,s,F,hs,fi,fo))
 print('sieve',ct,cttypes,len(rr),'interior',sum(x[-2] for x in rr),'outer',sum(x[-1] for x in rr));print(rr)
 return rr
if __name__=='__main__':sieve()
