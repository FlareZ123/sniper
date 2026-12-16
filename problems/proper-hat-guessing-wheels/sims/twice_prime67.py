#!/usr/bin/env python3
"""Constructive exact checks for the twice-prime template theorem.
No search: a matching change and the telescoping carry permutation suffice.
"""
from math import gcd,isqrt

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def templates(p):
 q=2*p;U=(1<<q)-1
 F=[None]*q;order=[None]*q
 for r in range(0,q,2):
  # row label ell(s)=s for even start; s+r for odd start
  ell=[(s+(r if s%2 else 0))%q for s in range(q)]
  C=[0]*q
  for s,x in enumerate(ell):C[x]=sum(1<<((s+j)%q) for j in range(r+1))
  F[r]=[C[x]^(1<<x) for x in range(q)]
  F[q-1-r]=[U^sum(1<<x for x in range(q) if C[x]>>y&1) for y in range(q)]
  # Even support intervals are aligned to blocks (1,2),(3,4),...,(q-1,0).
  order[r]=[(j+1)%q for j in range(q)]
  order[q-1-r]=ell
 return F,order

def permutation(p,r,d,order):
 q=2*p
 if r==0 or d==0:return list(range(q))
 if r%2==0:
  k=r//2;assert gcd(k,p)==1
  # Domain positions j, target block k*j mod p, within-block bit j//p.
  out=[0]*q
  for j,x in enumerate(order[d]):out[x]=order[r][2*(k*j%p)+j//p]
  return out
 if d%2==0:
  v=permutation(p,d,r,order);return [v.index(x) for x in range(q)]
 if gcd(r,q)==1:
  out=[0]*q
  for j,x in enumerate(order[d]):out[x]=order[r][r*j%q]
  return out
 assert gcd(d,q)==1,(p,r,d)
 v=permutation(p,d,r,order);return [v.index(x) for x in range(q)]

def check(p):
 assert prime(p);q=2*p;F,O=templates(p);U=(1<<q)-1
 for r in range(q):
  assert all(m.bit_count()==r and not m>>i&1 for i,m in enumerate(F[r]))
  assert all(sum(m>>j&1 for m in F[r])==r for j in range(q))
  assert all(F[q-1-r][j]==(U^(1<<j)^sum(1<<i for i in range(q) if F[r][i]>>j&1)) for j in range(q))
  pos={x:j for j,x in enumerate(O[r])}
  for m in F[r]:
   z=sum(1<<pos[x] for x in range(q) if m>>x&1)
   assert any(z==sum(1<<((s+j)%q) for j in range(r)) for s in range(q))
 for r in range(q):
  for a in range(q):
   d=q-1 if r==0 else min(q-1,q*a//r)
   if a>=min(r,d):continue
   v=permutation(p,r,d,O);assert sorted(v)==list(range(q))
   rows=[sum(1<<v[x] for x in range(q) if m>>x&1) for m in F[d]]
   assert max((x&y).bit_count() for x in F[r] for y in rows)<=a,(p,r,d,a)
 print('PASS q=',q)
if __name__=='__main__':
 import sys
 for p in (list(map(int,sys.argv[1:])) or [2,3,5,7,11,13,17,19]):check(p)
