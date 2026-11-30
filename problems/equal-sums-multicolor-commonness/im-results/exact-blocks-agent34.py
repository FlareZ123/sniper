"""Exact PSD certificates for n divisible by t^2, t=7,...,13.
All decisions use integer/Fraction arithmetic. NumPy int64 products
are guarded by explicit magnitude bounds.
"""
from fractions import Fraction as Q
from math import isqrt
import numpy as np

ROWS=[
(7,78986,23806,[1243,3623,4083,4190,4042,3725,2010,2997,2756,2105,714,773]),
(8,95205,21579,366),
(9,108064,21929,266),
(10,121284,22217,199),
(11,134732,22535,152),
(12,148471,22869,119),
(13,162675,23141,95),
]

def mat(t,b0,b1,storage):
 c0=16/b0;c2=(16/b0-16/(b0+4*b1))/4
 n=2*t*t+1;M=[[Q(0) for _ in range(n)] for _ in range(n)]
 def add(v,w,c):
  for i,a in v.items():
   for j,b in w.items():M[i][j]+=c*a*b
 def sq(v,c):add(v,v,c)
 def diff(v,w):
  z=v.copy()
  for i,a in w.items():z[i]=z.get(i,0)-a
  return {i:a for i,a in z.items() if a}
 def f(j,r):return {2*t*j+i:Q(1) for i in list(range(r,t))+list(range(t,t+r))}
 for i in range(n-1):M[i][i]+=1
 for j in range(t):
  a,b=f(j,0),f(j,t);sq(a,-c0/2);sq(b,-c0/2);sq(diff(b,a),c2)
 for r in range(t+1):
  w=Q(1,2) if r in (0,t) else Q(1)
  for j in range(1,t):sq(diff(f(j,r),f(j-1,r)),t*w)
  a=f(0,r);a[n-1]=Q(1,2);b=f(t-1,r);b[n-1]=-Q(1,2)
  sq(a,(t-b0/2)*w);sq(b,(t-b0/2)*w)
 for j in (0,t-1):
  for r in range(t):sq(diff(f(j,r+1),f(j,r)),-b1/2)
 M[-1][-1]+=t*(5-Q(1,2*t)-c0/4)
 X=[[Q(0)]*t for _ in range(t)]
 if isinstance(storage,list):
  k=0
  for i in range(t):
   for j in range(i,t):
    p=(i,j);q=(t-1-j,t-1-i)
    if p>=q:continue
    v=Q(storage[k],10000);k+=1;X[i][j]=X[j][i]=v;X[q[0]][q[1]]=X[q[1]][q[0]]=-v
  assert k==len(storage)
 else:
  for i in range(t):
   for j in range(t):X[i][j]=Q(storage,10000)*(t-1-i-j)
 for j in range(t):
  for a in range(t):
   for b in range(t):
    M[2*t*j+a][2*t*j+b]+=X[a][b];M[2*t*j+t+a][2*t*j+t+b]-=X[a][b]
 return M

def verify(H,delta=Q(1,100),scale=10**6):
 n=len(H);s=scale*scale;lim=2**63-1
 entries=[[round((v-(delta if i==j else 0))*s) for j,v in enumerate(row)] for i,row in enumerate(H)]
 assert max(abs(v) for row in entries for v in row)<lim
 K=np.array(entries,dtype=np.int64);assert np.array_equal(K,K.T)
 R=K.copy();W=np.zeros_like(R)
 for j in range(n):
  assert R[j,j]>0
  p=isqrt(int(R[j,j]));assert p>0;W[j,j]=p
  tail0=[round(Q(int(v),p)) for v in R[j+1:,j]]
  assert all(abs(v)<lim for v in tail0)
  tail=np.array(tail0,dtype=np.int64);W[j+1:,j]=tail
  if j+1<n:
   m=max(map(abs,tail0));assert int(np.max(np.abs(R[j+1:,j+1:])))+m*m<lim
   R[j+1:,j+1:]-=np.outer(tail,tail)
 m=max(abs(int(v)) for v in W.flat);assert n*m*m+int(np.max(np.abs(K)))<lim
 R=K-W@W.T
 # Rounding error of each entry is <=1/2. Strict diagonal dominance
 # of H-WW^T/scale^2 follows from the following stronger integral test.
 margin=min(delta*s+int(R[i,i])-sum(abs(int(R[i,j])) for j in range(n) if i!=j)-n for i in range(n))
 assert margin>0
 return n,margin

if __name__=='__main__':
 for t,b0,b1,X in ROWS:
  H=mat(t,Q(b0,10000),Q(b1,10000),X)
  n,m=verify(H);print('PASS',t,n,m,flush=True)
