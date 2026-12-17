#!/usr/bin/env python3
"""Exact all-order height-two record-PGF reconstruction regression.
Input is the distribution alone; independent counts use maximum-label peeling.
"""
from collections import Counter
from fractions import Fraction as F
from math import comb, factorial, prod
from functools import lru_cache
from check import parts, shallow
from factors import counts

@lru_cache(None)
def lam(n,k):
 return F(factorial(k),prod(range(n-k,n+1)))

def elementary_after_delete(e,selected,j):
 # Recover truncated coefficients after removing the chosen factors.
 a=list(e[:j+1])
 for s in selected:
  for i in range(1,len(a)):a[i]-=s*a[i-1]
 return a[j]

def known_term(n,k,c,e):
 # All nonempty subsets of corrections -z^s of total size <= k,
 # only using previously recovered s<k. Choose indistinguishable copies
 # with binomial multiplicity. Their remaining linear factors contribute
 # e_{k-a} after deletion of the selected branches.
 ss=[s for s in sorted(c) if c[s]]
 def go(i,a,q,sel,w):
  if i==len(ss):
   if not q:return F(0)
   return (-1)**q*w*elementary_after_delete(e,sel,k-a)*lam(n-a,k-a)
  s=ss[i];v=F(0)
  for j in range(min(c[s],(k-a)//s)+1):
   v+=go(i+1,a+s*j,q+j,sel+[s]*j,w*comb(c[s],j))
  return v
 return go(0,0,0,[],1)

def decode(pgf):
 n=len(pgf)-1
 assert pgf[n]>0 and sum(pgf)==1
 if n==1:return ()
 mean=sum(i*p for i,p in enumerate(pgf))
 d=6*mean-2*(n+2)
 assert d.denominator==1 and 1<=d<n
 d=int(d)
 # R(v)=product(s_i)*v^n P(1/v); leading coefficient identifies product.
 R=[F(x,n*pgf[n]) for x in reversed(pgf)]
 c=Counter();e=[1]
 for k in range(1,n):
  lhs=sum((-1)**j*comb(d+1,j)*R[k-j] for j in range(min(k,d+1)+1))
  q=(lhs-known_term(n,k,c,e))/lam(n,k)
  assert q.denominator==1,(n,k,q)
  negc,ek=divmod(int(q),comb(n,k))
  assert negc<=0 and ek<=comb(n-1,k),(n,k,q,negc,ek)
  c[k]=-negc;e.append(ek)
  if sum(c.values())==d:break
 assert sum(s*m for s,m in c.items())==n-1 and sum(c.values())==d
 return tuple(s for s in sorted(c) for _ in range(c[s]))

def main():
 import argparse
 pa=argparse.ArgumentParser();pa.add_argument('--n',type=int,default=22);a=pa.parse_args()
 tested=0
 for n in range(1,a.n+1):
  for q in parts(n-1):
   pgf=[F(x,factorial(n)) for x in counts(shallow(q))]
   got=decode(pgf);assert got==q,(q,got)
   tested+=1
  print('through',n,'decoded',tested,flush=True)
 print('PASS: independent peeling/decoder',tested)
if __name__=='__main__':main()
