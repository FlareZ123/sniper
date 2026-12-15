"""Exact lower quotient and upper route for one forced four-cut port profile."""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache

def inverse(M):
 n=len(M);a=[list(map(F,row))+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
 for i in range(n):
  p=next(j for j in range(i,n) if a[j][i]);a[i],a[p]=a[p],a[i];d=a[i][i];a[i]=[x/d for x in a[i]]
  for j in range(n):
   if j!=i:
    x=a[j][i];a[j]=[y-x*z for y,z in zip(a[j],a[i])]
 return [r[n:] for r in a]
@lru_cache(None)
def quot(uv,wz):
 # u,v, alpha bulk A, w,z, beta bulk B, root r(ground)
 e=[(0,3,1),(0,4,1),(1,3,1),(6,3,1),(6,0,1),(0,1,uv),(3,4,wz),
    (0,2,5-uv),(1,2,7-uv),(3,5,5-wz),(4,5,7-wz)]
 def res(root,delete=False):
  idx=[i for i in range(7) if i!=root and (not delete or i!=6)];m=len(idx);L=[[0]*m for _ in range(m)]
  for i,j,c in e:
   if delete and 6 in (i,j):continue
   if i!=root:L[idx.index(i)][idx.index(i)]+=c
   if j!=root:L[idx.index(j)][idx.index(j)]+=c
   if root not in (i,j):L[idx.index(i)][idx.index(j)]-=c;L[idx.index(j)][idx.index(i)]-=c
  G=inverse(L)
  def r(i,j):
   return (G[idx.index(i)][idx.index(i)] if i!=root else 0)+(G[idx.index(j)][idx.index(j)] if j!=root else 0)-(2*G[idx.index(i)][idx.index(j)] if root not in (i,j) else 0)
  return r
 r=res(6);z=res(3,True)
 return (z(0,3),tuple(r(i,j) for i,j in [(0,3),(0,4),(1,3),(6,3)]))
if __name__=='__main__':
 for uv,wz in product((0,1),repeat=2):
  print(uv,wz,quot(uv,wz),[float(x) for x in (quot(uv,wz)[0],)+quot(uv,wz)[1]])
