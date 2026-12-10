#!/usr/bin/env python3
"""All-rank modular sieve for centered elementary complement scalar equation."""
from math import isqrt,gcd
from functools import lru_cache
from time import time
import sys

def prime(n):
 return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def primes(n):
 s=bytearray(b'\1')*(n+1);s[:2]=b'\0\0'
 for a in range(2,isqrt(n)+1):
  if s[a]:s[a*a::a]=b'\0'*((n-a*a)//a+1)
 return [i for i in range(3,n+1,2) if s[i]]
def valuation(n,d):
 v=0
 while n%d==0:n//=d;v+=1
 return v
def qs(M):
 divs=[]
 for i in range(1,isqrt(M)+1):
  if M%i==0:divs.extend({i,M//i})
 return sorted(q for i in divs if (q:=i+1)>2 and prime(q))

def power_table(p,q):
 x=p%q;out=[1];a=x
 while a!=1:out.append(a);a=a*x%q
 return out
@lru_cache(None)
def QR(q):
 return {i*i%q for i in range((q+1)//2)}

class Sieve:
 def __init__(self,M):
  self.M=M;self.full=(1<<M)-1;self.qs=qs(M);self.rep={}
 def repeated(self,t):
  if t not in self.rep:self.rep[t]=self.full//((1<<t)-1)
  return self.rep[t]
 def prep(self,p):
  return sorted((len(a),q,a,QR(q)) for q in self.qs if p%q not in (0,1) for a in [power_table(p,q)])
 def test(self,p,d,u,tables):
  mask=self.full;used=0
  for t,q,a,qr in tables:
   pp=(p-1)%q;v=(p+2*u)%q;w=(-4*u)%q;c=8*p*pp*u*(u-1)%q
   A=(pp*pp*v*v-c)*d*d%q;B=(2*pp*pp*v*w+3*c)*d%q;C=(pp*pp*w*w-2*c)%q
   pat=bytearray((t+7)//8)
   for h,x in enumerate(a):
    if (A*x*x+B*x+C)%q in qr:pat[h//8]|=1<<(h%8)
   b=int.from_bytes(pat,'little')
   if b==(1<<t)-1:continue
   mask &= b*self.repeated(t);used+=1
   if not mask:return 0,used
  return mask.bit_count(),used

def run(P,M):
 S=Sieve(M);ps=primes(P);n=zero=0;surv=[];start=time()
 for p in ps:
  if p<5:continue
  tables=S.prep(p)
  for d in ps:
   if d*d>=p-1:break
   mod=d**(2+valuation(p-1,d))
   for u in range(mod,p-1,mod):
    if u*(u-1)*(d-1)*(d-2)%(p-1):continue
    n+=1;res,used=S.test(p,d,u,tables)
    if res==0:zero+=1
    else:surv.append((p,d,u,res,used))
 print('pass',P,M,'profiles',n,'excluded',zero,'survivors',len(surv),'seconds',round(time()-start,3),flush=True)
 return n,zero,surv

def main(P=100000):
 n,zero,surv=run(P,5040)
 for M in [55440]:
  if not surv:break
  S=Sieve(M);nexts=[];p0=0
  for p,d,u,*_ in surv:
   if p!=p0:tables=S.prep(p);p0=p
   res,used=S.test(p,d,u,tables)
   if res:nexts.append((p,d,u,res,used))
  print('pass',M,'entering',len(surv),'excluded',len(surv)-len(nexts),'remaining',len(nexts),'survivors',nexts[:20],flush=True)
  surv=nexts
 assert not surv
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 100000)
