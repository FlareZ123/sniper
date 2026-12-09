"""Independent exact pair-compatibility check in a normalized common-generator star.
No external solver. Exhausts all pairs of distinct admissible imaginary-shift spaces
for p=3,5. A matrix encodes its constant and slope columns. Counts search nodes.
"""
from itertools import product,combinations
import sys

def check(p,d):
 A=list(product(range(p),repeat=4));n=len(A);index={a:i for i,a in enumerate(A)}
 V=(1,0,0,1)
 def det(a):return (a[0]*a[3]-a[1]*a[2])%p
 def B(a,b):return (a[0]*b[3]+a[3]*b[0]-a[1]*b[2]-a[2]*b[1])%p
 def lin(u,a,v,b):return tuple((u*x+v*y)%p for x,y in zip(a,b))
 def poly(a):
  f=(a[1],(a[3]-a[0])%p,-a[2]%p)
  s=next((x for x in f if x),0)
  return tuple(x*pow(s,-1,p)%p for x in f) if s else None
 W={}
 for a in A:
  f=poly(a)
  if f and all((f[0]+t*f[1]+t*t*f[2])%p for t in range(p)):W[f]=a
 W=[W[f] for f in sorted(W)];k=len(W)
 # valid real differences are nonzero constants or invertible matrices.
 valid=[det(a)!=0 or (a[:2]!=(0,0) and a[2:]==(0,0)) for a in A]
 C={};adj={}
 for i,j in combinations(range(k),2):
  S={lin(1,lin(u,V,v,W[i]),w,W[j]) for u,v,w in product(range(p),repeat=3)}
  C[i,j]=[ok and all((det(a)+d*det(m))%p!=0 or B(a,m)!=0 or a[2:]==m[2:]==(0,0) for m in S) for a,ok in zip(A,valid)]
 for i in range(k):
  S={lin(u,V,v,W[i]) for u,v in product(range(p),repeat=2)}
  C[i,i]=[ok and all((det(a)+d*det(m))%p!=0 or B(a,m)!=0 or a[2:]==m[2:]==(0,0) for m in S) for a,ok in zip(A,valid)]
 def mask(seq):return sum(1<<i for i in seq)
 def bits(x):
  while x:
   m=x&-x;yield m.bit_length()-1;x^=m
 # For each difference set, create translated neighbor masks.
 for pair,vals in C.items():
  allowed=[a for a,ok in zip(A,vals) if ok];adj[pair]=[mask(index[lin(1,a,1,b)] for b in allowed) for a in A]
 def clique(B,need,G):
  if not need:return True
  while B.bit_count()>=need:
   low=B&-B;v=low.bit_length()-1;B^=low
   if clique(B&G[v],need-1,G):return True
  return False
 nodes=0
 for i,j in combinations(range(k),2):
  G=adj[i,j];I=adj[i,i];J=adj[j,j]
  def dfs(B,U,need):
   nonlocal nodes
   nodes+=1
   if U.bit_count()<p-1:return False
   if not need:return clique(U,p-1,I)
   while B.bit_count()>=need:
    low=B&-B;v=low.bit_length()-1;B^=low
    if dfs(B&J[v],U&G[v],need-1):return True
   return False
  # translation sets the first i-family real matrix equal to zero
  assert not dfs(G[0],I[0],p), (p,i,j)
 print('p',p,'types',k,'mixed pairs',k*(k-1)//2,'nodes',nodes,'all excluded')
for p,d in [(3,2),(5,2)]:check(p,d)
