"""Exact replay of two n=5 trace-product bounds.
Requires Python 3.10+ and NumPy. No optimization solver or floating point in the proof.
Usage: python verify_n5_agent117.py A [case indices...]
       python verify_n5_agent117.py B [case indices...]
A: pure diagonal trace <= 15/2 (562 representatives).
B: R + (3/2) sum binary variances <= 37/5 (142 representatives).
See ../im-results/trace_product_n5_117.md for the mathematical reduction.
"""
from fractions import Fraction as F
import itertools as I
import numpy as np
import sys,time
n=5
E=list(I.combinations(range(n),2)); idx={e:i for i,e in enumerate(E)}
T=[tuple(idx[e] for e in I.combinations(t,2)) for t in I.combinations(range(n),3)]
P=list(I.permutations(range(3))); V=list(I.permutations(range(n)))
VP=[tuple(idx[tuple(sorted((v[a],v[b])))] for a,b in E) for v in V]
S=40
# masks: pure 1<<c, binary 7^(1<<missing)
def transform(m,p):return sum(1<<p[c] for c in range(3) if m>>c&1)
MT={p:{m:transform(m,p) for m in (1,2,4,3,5,6)} for p in P}

def casesA():
 for d in [(0,0,0,0,0),(0,0,0,0,1),(0,0,0,1,1),(0,0,0,1,2),(0,0,1,1,2)]:
  choices=[(1<<d[a],7^(1<<d[a])) if d[a]==d[b] else (7^(1<<d[a]),7^(1<<d[b])) for a,b in E]
  group=[(vp,MT[p]) for v,vp in zip(V,VP) for p in P if all(p[d[a]]==d[v[a]] for a in range(n))]
  seen=set()
  for masks in I.product(*choices):
   if masks in seen:continue
   for vp,mt in group:
    out=[0]*10
    for e,f in enumerate(vp):out[f]=mt[masks[e]]
    seen.add(tuple(out))
   w=tuple(0 if m.bit_count()==1 else 4 if d[a]==d[b] else 2 for m,(a,b) in zip(masks,E))
   yield d,masks,w
  if seen!=set(I.product(*choices)):raise AssertionError((d,len(seen)))

def casesB():
 seen=set()
 for masks in I.product((3,5,6),repeat=10):
  if masks in seen:continue
  for vp in VP:
   for p in P:
    mt=MT[p];out=[0]*10
    for e,f in enumerate(vp):out[f]=mt[masks[e]]
    seen.add(tuple(out))
  yield None,masks,(3,)*10
 if seen!=set(I.product((3,5,6),repeat=10)):raise AssertionError(len(seen))

def init(masks,weights):
 m=sum(x.bit_count()==2 for x in masks);shape=(3,)*m
 c=[];a=-1
 for mask in masks:
  cc=[k for k in range(3) if mask>>k&1]
  if len(cc)==1:
   c.append([np.int64(2*(k==cc[0])) for k in range(3)])
  else:
   a+=1; dims=(1,)*a+(3,)+(1,)*(m-a-1)
   c.append([np.array([2,1,0] if k==cc[0] else [0,1,2] if k==cc[1] else [0,0,0],dtype=np.int64).reshape(dims) for k in range(3)])
 b=np.zeros(shape,dtype=np.int64)
 for i,j,k in T:
  for p,q,r in P:b+=c[i][p]*c[j][q]*c[k][r]*(S//8)
 a=-1
 for mask,w in zip(masks,weights):
  if mask.bit_count()==2:
   a+=1;dims=(1,)*a+(3,)+(1,)*(m-a-1)
   b+=np.array([0,w*S//4,0],dtype=np.int64).reshape(dims)
 return b

# Exact degree-2 de Casteljau subdivision; each child has scale 4 times the parent.
def split(x,i):
 y=np.moveaxis(x,i,0);a,b,c=y
 l=2*(a+b);r=2*(b+c);mid=a+2*b+c
 return np.moveaxis(np.stack([4*a,l,mid]),0,i),np.moveaxis(np.stack([mid,r,4*c]),0,i)

def psd(A):
 A=[[F(v) for v in row] for row in A]
 while A:
  if any(A[i][i]<0 for i in range(len(A))):return False
  k=next((i for i in range(len(A)) if A[i][i]>0),None)
  if k is None:return not any(any(row) for row in A)
  z=A[k][k];ii=[i for i in range(len(A)) if i!=k]
  A=[[A[i][j]-A[i][k]*A[j][k]/z for j in ii] for i in ii]
 return True

def stationary(A,b):
 n=len(b);a=[[F(v) for v in row]+[F(b[i])] for i,row in enumerate(A)];piv=[];k=0
 for j in range(n):
  u=next((i for i in range(k,n) if a[i][j]),None)
  if u is None:continue
  a[k],a[u]=a[u],a[k];p=a[k][j];a[k]=[v/p for v in a[k]]
  for i in range(n):
   if i!=k and a[i][j]:
    p=a[i][j];a[i]=[x-p*y for x,y in zip(a[i],a[k])]
  piv.append(j);k+=1
 if any(row[-1] for row in a[k:]):return None
 out=[F(0)]*n
 for i,j in enumerate(piv):out[j]=a[i][-1]
 return out

def quadcheck(x,target):
 n=x.ndim
 if n<1:return False
 # coefficients of actual total-degree <=3 polynomial, all cubic terms squarefree
 def b(*inds):
  q=[0]*n
  for i in inds:q[i]+=1
  return int(x[tuple(q)])
 z=b();u=[b(i) for i in range(n)];v={(i,j):b(i,j) for i in range(n) for j in range(i,n)}
 for i,j,k in I.combinations(range(n),3):
  if b(i,j,k)-v[i,j]-v[i,k]-v[j,k]+u[i]+u[j]+u[k]-z:return False
 g=[2*(a-z) for a in u]
 A=[[2*(v[i,i]-2*u[i]+z) if i==j else 4*(v[min(i,j),max(i,j)]-u[i]-u[j]+z) for j in range(n)] for i in range(n)]
 if psd([[-v for v in row] for row in A]):
  p=stationary(A,[-v for v in g])
  if p is not None and z+sum(a*b for a,b in zip(g,p))/2<=target:return True
 # At a cube corner, bound in inward nonnegative coordinates.  Drop
 # favorable cross terms, then check positive semidefiniteness exactly.
 for bits in I.product((0,1),repeat=n):
  value=z+sum(g[i]*bits[i] for i in range(n))+F(sum(A[i][j]*bits[i]*bits[j] for i in range(n) for j in range(n)),2)
  if value>target:continue
  # only need this test when the corner is a KKT point
  signs=[1-2*v for v in bits]
  gg=[signs[i]*(g[i]+sum(A[i][j]*bits[j] for j in range(n))) for i in range(n)]
  if any(v>0 for v in gg):continue
  Q=[[-A[i][i] if i==j else min(0,-signs[i]*signs[j]*A[i][j]) for j in range(n)] for i in range(n)]
  if psd(Q):return True
 return False

# exact dyadic, adding quadratic global certificate and monotone elimination.
def prove(x,target,stats,depth=0,limit=100,levels=None):
 stats[0]+=1;stats[1]=max(stats[1],depth)
 if levels is None:levels=(0,)*x.ndim
 if x.max()<=target:return True
 if depth>=limit:return False
 for i in range(x.ndim):
  a,b,d=np.moveaxis(x,i,0)
  if np.all(a<=b) and np.all(b<=d):
   stats[2]+=1;return prove(d,target,stats,depth+1,limit,levels[:i]+levels[i+1:])
  if np.all(a>=b) and np.all(b>=d):
   stats[2]+=1;return prove(a,target,stats,depth+1,limit,levels[:i]+levels[i+1:])
 if x.ndim==0:return False
 if quadcheck(x,target):stats[3]+=1;return True
 if x.dtype!=object and int(x.max())>=(1<<59):x=x.astype(object)
 best=None; bestscore=None
 for i in range(x.ndim):
  if levels[i]!=min(levels):continue
  a,b=split(x,i);u=int(a.max());v=int(b.max());score=(levels[i],max(u,v),min(u,v))
  if bestscore is None or score<bestscore:bestscore=score;best=(i,a,b)
 i,a,b=best;levels=levels[:i]+(levels[i]+1,)+levels[i+1:]
 return prove(a,target*4,stats,depth+1,limit,levels) and prove(b,target*4,stats,depth+1,limit,levels)

if __name__=='__main__':
 kind=sys.argv[1];cases=list(casesA() if kind=='A' else casesB());indices=list(map(int,sys.argv[2:])) or list(range(len(cases)));t=time.time();tot=[0]*4;bad=[];target=300 if kind=='A' else 296
 for i in indices:
  d,m,w=cases[i];x=init(m,w);stats=[0]*4;ok=prove(x,target,stats)
  if not ok:bad.append(i)
  print('PASS' if ok else 'FAIL',i,stats,'time',round(time.time()-t,2),flush=True)
  tot=[tot[0]+stats[0],max(tot[1],stats[1]),tot[2]+stats[2],tot[3]+stats[3]]
 print('DONE',bad,tot,flush=True)
 if bad:raise SystemExit(1)
