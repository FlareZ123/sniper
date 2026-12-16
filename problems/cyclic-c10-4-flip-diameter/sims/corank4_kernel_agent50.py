from itertools import combinations, product
from math import comb
import numpy as np
import sys

def gap_key(d,n):
 s=sum(d)%n
 j=(sum(d)-s)//n
 x=tuple(t-n for t in d[3-j:])+d[:3-j] if j else d
 assert sum(x)==s and x[0]<x[1]<x[2]<x[0]+n
 g=((x[1]-x[0]-1)//2,(x[2]-x[1]-1)//2,(x[0]+n-x[2]-1)//2)
 if n%3:g=min(g,g[1:]+g[:1],g[2:]+g[:2])
 return s,g

def data(m):
 n=2*m+1;L=m-1
 D=[d for d in combinations(range(n),3) if all((d[(i+1)%3]-d[i])%n%2 for i in range(3))]
 A=[d for d in D if sum(d)%n>=3 and sum(d)%n%2];B=[d for d in D if sum(d)%n>=3 and not sum(d)%n%2]
 ak=[gap_key(d,n) for d in A];bk=[gap_key(d,n) for d in B];assert len(set(ak))==len(A) and len(set(bk))==len(B)
 bi={g:i for i,g in enumerate(bk)};bd={d:i for i,d in enumerate(B)}
 if L%3:
  r=2*L%3;N=L-r;scale=-1;mult=1;t=(L+N)//3;expected=comb(L+2,2)//3-comb(L-t+1,2)
 else:
  q=L//3;r=1 if q%3==1 else 2;N=L-r;scale=-1;mult=3;s0=(q-r)%3;expected=comb(q-s0+2,2)//3
 M=np.zeros((len(B),len(A)),dtype=np.int64)
 for i,(s,g) in enumerate(ak):
  a=(s-3)//2
  def canon(h):
   h=tuple(h);return min(h,h[1:]+h[:1],h[2:]+h[:2]) if n%3 else h
  def add(t,h,w):
   j=bi.get((t,canon(h)))
   if j is not None:M[j,i]+=w
  add(s+3,g,mult);add(s-3,g,mult*a*(a-1)*(N-a+2))
  for v in range(3):
   if not g[v]:continue
   for step,delta,w in [(1,1,scale),(-1,-1,scale*a)]:
    h=list(g);h[v]-=1;h[(v+step)%3]+=1;add(s+delta,h,w*g[v])
  ns=set()
  for es in product([-1,1],repeat=3):
   x,y,z=[v+e for v,e in zip(A[i],es)]
   if x<y<z<x+n:
    j=bd.get(tuple(sorted((x%n,y%n,z%n))))
    if j is not None:ns.add(j)
  assert ns==set(np.flatnonzero(M[:,i])),(m,A[i],ns,set(np.flatnonzero(M[:,i])))
 return M,expected

def rankmod(A,p=1000003):
 A=A.copy()%p;r=0
 for j in range(A.shape[1]):
  k=np.flatnonzero(A[r:,j])
  if not len(k):continue
  k=int(k[0])+r;A[[r,k]]=A[[k,r]];A[r,j:]=A[r,j:]*pow(int(A[r,j]),-1,p)%p
  idx=np.flatnonzero(A[r+1:,j])+r+1
  if len(idx):A[idx,j:]=(A[idx,j:]-A[idx,j,None]*A[r,None,j:])%p
  r+=1
  if r==A.shape[0]:break
 return r
if __name__=='__main__':
 for m in map(int,sys.argv[1:]):
  M,b=data(m);z=len(M)-rankmod(M);print(m,len(M),b,z,flush=True);assert z>=b
