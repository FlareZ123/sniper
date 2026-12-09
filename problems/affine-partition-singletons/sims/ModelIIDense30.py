"""Linearized dense-model-II graph filter, no spatial assumptions."""
from itertools import combinations
from collections import Counter
from functools import reduce
from operator import xor
import sys
MOD={8:11,16:19,32:37,64:67,128:131,256:283}

def solve(q,defects):
 h=q.bit_length()-1;m=q//2;poly=MOD[q];E=range(q)
 def mul(a,b):
  r=0
  while b:
   if b&1:r^=a
   b>>=1;a<<=1
   if a&q:a^=poly
  return r
 M=[[mul(a,b) for b in E]for a in E];sq=[M[x][x]for x in E];inv=[0]+[next(y for y in range(1,q)if M[x][y]==1)for x in range(1,q)]
 def trace(x):
  r=0
  for _ in range(h):r^=x;x=sq[x]
  assert r in (0,1);return r
 T=list(map(trace,E));L=[[M[a][sq[1<<i]]for i in range(h)]for a in E]
 # Build the binary block rows for map v -> v + L_X(v^2).
 # Kernel is a vector space over F2. Solve the homogeneous system.
 def kernel(X):
  k=len(X);N=h*k;rows=[0]*N
  for i,x in enumerate(X):
   v=0
   for j,z in enumerate(X):
    if i==j:continue
    w=inv[x^z];v^=w
    for bit,c in enumerate(L[w]):
     while c:
      b=c&-c;c^=b;rows[i*h+b.bit_length()-1]^=1<<(j*h+bit)
   for bit,c in enumerate(L[v]):
    while c:
     b=c&-c;c^=b;rows[i*h+b.bit_length()-1]^=1<<(i*h+bit)
   for bit in range(h):rows[i*h+bit]^=1<<(i*h+bit)
  basis={}
  for x in rows:
   while x:
    p=x.bit_length()-1
    if p in basis:x^=basis[p]
    else:basis[p]=x;break
  out=[]
  for i in range(N):
   if i in basis:continue
   x=1<<i
   for p in sorted(basis):
    if (basis[p]&x).bit_count()%2:x|=1<<p
   out.append(x)
  return out
 def project(X,U):
  k=len(X);Y=[sq[x^u]for x,u in zip(X,U)]
  yc=Counter(Y);rho0=set(yc.values())
  if len(rho0)!=1:return False
  excess=rho0.pop()-1
  if excess>k-m-1:return False
  for a in range(1,q):
   C=Counter(y^M[a][x]for x,y in zip(X,Y));types={n-T[M[b][sq[inv[a]]]] for b,n in C.items()}
   if len(types)!=1:return False
   r=types.pop()
   if r<1:return False
   excess+=r-1
   if excess>k-m-1:return False
  return excess==k-m-1
 def canon(D):
  # canonical affine image with 0,1 in defect set
  d=tuple(D);return min(tuple(sorted(M[inv[x^y]][z^x]for z in d)) for x in d for y in d if x!=y)
 for e in defects:
  cc=Counter();sol=[];orbits=0;maxdim=0;attempt=0;k=q-e
  for Z in combinations(range(2,q),e-2):
   D=(0,1)+Z
   if canon(D)!=D:continue
   orbits+=1
   X=[x for x in E if x not in D];K=kernel(X);d=len(K);cc[d]+=1;maxdim=max(maxdim,d)
   vals=[0]
   for b in K:vals+=[x^b for x in vals]
   for v in vals:
    V=[v>>(i*h)&(q-1)for i in range(k)]
    for c in E:
     if c in V:continue
     U=[x^c for x in V];attempt+=1
     if project(X,U):sol.append((D,tuple(U)))
   if orbits%100==0:print('progress',q,e,orbits,dict(cc),len(sol),flush=True)
  print('q,e,k,orbits,kernel dimensions,candidates,valid projections:',q,e,k,orbits,dict(sorted(cc.items())),attempt,len(sol),flush=True)
  print('sample',sol[:4],flush=True)
if __name__=='__main__':solve(int(sys.argv[1]),list(map(int,sys.argv[2:])))
