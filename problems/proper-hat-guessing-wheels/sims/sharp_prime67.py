#!/usr/bin/env python3
"""Explicit sharp uniform paths for an odd prime guess budget; no search."""
from twice_prime67 import templates,prime
from math import gcd

def inverse(p):return [p.index(x) for x in range(len(p))]
def image(mask,p):return sum(1<<p[x] for x in range(len(p)) if mask>>x&1)
def conjugate(M,p):return [image(M[x],p) for x in inverse(p)]
def permutation(s,r,d,O):
 q=4*s;m=2*s
 if not r or not d:return list(range(q))
 if r%2 and gcd(r,q)==1:
  out=[0]*q
  for j,x in enumerate(O[d]):out[x]=O[r][r*j%q]
  return out
 if r%2==0 and gcd(r//2,m)==1:
  k=r//2;out=[0]*q
  for j,x in enumerate(O[d]):out[x]=O[r][2*(k*j%m)+j//m]
  return out
 if d%2 and gcd(d,q)==1 or d%2==0 and gcd(d//2,m)==1:
  return inverse(permutation(s,d,r,O))
 # Two tracks, one in each parity of source block indices.
 assert r%4==0 and d%2==0 and gcd(r//4,s)==1 and s%2==1,(s,r,d)
 k=r//4;h=(s-1)//2;out=[0]*q
 for j in range(m):
  for b in (0,1):
   source_block=2*((k*j+h*b)%s)+b
   out[O[d][2*j+b]]=O[r][2*source_block+j//s]
 return out

def chain(s):
 assert s%2 and prime(s);q=4*s;F,O=templates(2*s)
 r=3*s-1;L=[F[r]];perm=list(range(q));widths=[r]
 while r>2*s:
  d=q*s//r;t=q-1-d
  p=permutation(s,r,d,O)
  assert sorted(p)==list(range(q)),(s,r,d,p)
  pd=[perm[x] for x in p];A=conjugate(F[t],pd)
  U=(1<<q)-1
  # Matrix product A_old (J-I-A_new), checked in actual labels.
  cols=[U^(1<<z)^sum(1<<y for y in range(q) if A[y]>>z&1) for z in range(q)]
  assert max((x&y).bit_count() for x in L[-1] for y in cols)<=s,(s,r,d,t)
  L.append(A);r=t;perm=pd;widths.append(r)
 assert r==2*s
 # Orthogonal final row families via pairing opposite source blocks.
 pi=[0]*q
 for j in range(2*s):
  for b in (0,1):
   source_block=(j+b*s)%(2*s)
   pi[O[r][2*j+b]]=O[r][2*source_block+b]
 assert sorted(pi)==list(range(q))
 # In actual labels, conjugate by perm pi perm^{-1}.
 ip=inverse(perm);pi_actual=[perm[pi[ip[x]]] for x in range(q)]
 R=[conjugate(A,pi_actual) for A in L]
 assert all((x&y).bit_count()==s for x in L[-1] for y in R[-1])
 # Check caps and regularity for both actual half chains.
 for C in (L,R):
  for w,A in zip(widths,C):
   assert all(x.bit_count()==w and not x>>i&1 for i,x in enumerate(A))
   assert all(sum(x>>j&1 for x in A)==w for j in range(q))
  for A,B in zip(C,C[1:]):
   cols=[((1<<q)-1)^(1<<z)^sum(1<<y for y in range(q) if B[y]>>z&1) for z in range(q)]
   assert max((x&y).bit_count() for x in A for y in cols)<=s
 print('PASS s=',s,'p_s=',2*len(L)+1,'widths=',widths)
 return L,R
if __name__=='__main__':
 import sys
 for s in (list(map(int,sys.argv[1:])) or [3,5,7,11,13,17,19,23,29,31]):chain(s)
