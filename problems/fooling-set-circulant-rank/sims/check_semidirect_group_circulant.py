#!/usr/bin/env python3
"""Exact finite regression for the nonabelian C7 semidirect C6 example."""
p,q=7,6
S={1,2,4}
V=[(x,b) for x in range(p) for b in range(q)]
def mul(u,v):
 x,b=u; y,c=v
 return ((x+pow(2,b,p)*y)%p,(b+c)%q)
def inv(u):
 x,b=u
 return ((-pow(pow(2,b,p),-1,p)*x)%p,(-b)%q)
def f(z):
 x,b=z
 return (1 if b==0 else 0)-(1 if x in S else 0)
M=[[f(mul(inv(u),v)) for v in V] for u in V]
assert all(M[i][i]==1 for i in range(len(V)))
assert all(M[i][j]*M[j][i]==0 for i in range(len(V)) for j in range(len(V)) if i!=j)
def rank_mod(A,mod):
 a=[row[:] for row in A]; n=len(a); r=0
 for c in range(n):
  pivot=next((i for i in range(r,n) if a[i][c]%mod),None)
  if pivot is None: continue
  a[r],a[pivot]=a[pivot],a[r]
  z=pow(a[r][c]%mod,-1,mod); a[r]=[(v*z)%mod for v in a[r]]
  for i in range(n):
   if i!=r and a[i][c]%mod:
    z=a[i][c]%mod; a[i]=[(u-z*v)%mod for u,v in zip(a[i],a[r])]
  r+=1
 return r
ranks={ell:rank_mod(M,ell) for ell in (101,103,107)}
assert all(v==12 for v in ranks.values()),ranks
print(f"PASS: nonabelian C7 semidirect C6, order 42, rank 12; modular ranks {ranks}")
