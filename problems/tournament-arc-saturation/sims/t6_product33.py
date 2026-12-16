#!/usr/bin/env python3
"""Exact sufficient lex-product strong saturation certificates, order six."""
from t6_strong33 import *
from itertools import product

def circle_age():
 A={}
 for k in range(1,N+1):
  A[k]={C[k][sum((c[i]==c[j])<<l for l,(i,j) in enumerate(P[k]))] for c in product(range(2),repeat=k)}
 return A

def circle_strong(A):
 return {k:{C[k][x^(1<<l)] for x in A[k] for l in range(len(P[k]))}-A[k] for k in range(1,N+1)}

def tower_age(kind,n,code):
 pres=present(kind,n,code)
 @lru_cache(None)
 def emb(k,x):
  if k==1:return True
  return any(C[q][r] in pres[q] and all(emb(*b) for b in blocks) for q,r,blocks,single,pp in decompositions(k,x))
 return {k:{x for x in REPS[k] if emb(k,x)} for k in range(1,N+1)}

def prime(k,x):return all(len(pp)==k for q,r,b,si,pp in decompositions(k,x))

def host_for(x):
 for kind,n,code,targets in CASES:
  if x in targets:return kind,n,code
 raise ValueError(x)

def pfree(x,F,A):
 pres=present(*F)
 if x in A[N]:return False
 return not any(C[q][r] in pres[q] and all(b in A[k] for k,b in blocks) for q,r,blocks,single,pp in decompositions(N,x))

def rooted_quotient(F,q,r,j):
 kind,n,code=F;f=host_arc(kind,n,code)
 if kind=='c':
  ss=((0,)+s for s in combinations(range(1,n),q-1))
  for s in ss:
   z=sum(1<<l for l,(i,jj) in enumerate(P[q]) if f(s[i],s[jj]))
   if C[q][z]!=C[q][r]:continue
   for p in PERM[q]:
    if p[j]==0 and sub(q,z,p)==r:return True
  return False
 hit=set()
 for s in combinations(range(n),q):
  z=sum(1<<l for l,(i,jj) in enumerate(P[q]) if f(s[i],s[jj]))
  if C[q][z]!=C[q][r]:continue
  for p in PERM[q]:
   if sub(q,z,p)==r:hit.add(s[p[j]])
  if len(hit)==n:return True
 return False

def internal(x,F,A,S):
 # S[k] are targets known strongly saturated by the fiber.
 for q,r,blocks,single,pp in decompositions(N,x):
  for j,(k,b) in enumerate(blocks):
   if b not in S[k] or not all(i==j or y in A[t] for i,(t,y) in enumerate(blocks)):continue
   if rooted_quotient(F,q,r,j):return (q,r,blocks,j,pp)
 return None

def main():
 circle=circle_age(); cstrong=circle_strong(circle)
 dense={k:{0} for k in range(1,N+1)}
 dstrong={k:{x for x in REPS[k] if x and feedback_one(k,x)} for k in range(1,N+1)}
 fibers=[('dense',dense,dstrong),('circle',circle,cstrong)]
 # Paley7 and the three finite five-prime witness hosts; only prime targets
 # absent from a base and certified as normal may be called strong here.
 for F5,targets in [(('c',7,3),[4,9,10,12,40,76]),(('c',9,9),[8]),(('c',11,29),[2,5,11])]:
  S={k:set() for k in range(1,N+1)};S[5]={x for x in targets if prime(5,x)}
  if S[5]:fibers.append((('tower',F5),tower_age(*F5),S))
 covered=tower_coverage()|cstrong[N]
 residual=sorted(set(REPS[N])-{0}-covered)
 print('CIRCLE',sorted(cstrong[N]),flush=True)
 for x in residual:
  F=host_for(x);found=False
  for name,A,S in fibers:
   if not pfree(x,F,A):continue
   w=internal(x,F,A,S)
   if w:print('PRODUCT',x,F,name,w,flush=True);found=True;covered.add(x);break
  if not found:print('RESIDUAL',x,flush=True)
 assert len(covered)==52 and set(REPS[N])-{0}-covered=={24,28,408}
 print('PASS 52 of 55 nontransitive six-vertex types; residual 24,28,408',flush=True)
if __name__=='__main__':main()
