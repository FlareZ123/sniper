"""Independent exact hull census using Caratheodory, not facets."""
from itertools import combinations, permutations,product
from fractions import Fraction as Q
import numpy as np

def det(a):
 a=[list(r) for r in a];n=len(a);sign=1;p=1
 for k in range(n-1):
  if a[k][k]==0:
   i=next((i for i in range(k+1,n) if a[i][k]),None)
   if i is None:return 0
   a[k],a[i]=a[i],a[k];sign=-sign
  v=a[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    z=v*a[i][j]-a[i][k]*a[k][j]; assert z%p==0;a[i][j]=z//p
   a[i][k]=0
  p=v
 return sign*a[-1][-1]

def families(d):
 n=1<<d;req=1+sum(1<<(1<<i) for i in range(d));seen=set();out=[]
 pms=[[sum(((x>>i)&1)<<p[i] for i in range(d)) for x in range(n)] for p in permutations(range(d))]
 for f in range(1<<n):
  if f&req!=req or f in seen:continue
  vs=[x for x in range(n) if f>>x&1]
  if any(not(f>>(x^(1<<i))&1) for x in vs for i in range(d) if x>>i&1):continue
  seen.update(sum(1<<p[x] for x in vs) for p in pms);out.append((f,vs))
 return out

def poly_newton(vals):
 d=len(vals)-1;p=[Q(0)]*(d+1);base=[Q(1)];f=1
 for j in range(d+1):
  for i,x in enumerate(base):p[i]+=x*vals[0]/f
  vals=[b-a for a,b in zip(vals,vals[1:])];out=[Q(0)]*(len(base)+1)
  for i,x in enumerate(base):out[i]-=j*x;out[i+1]+=x
  base=out;f*=j+1
 return p

def check(d):
 fs=families(d);n=1<<d;vs=[tuple((v>>i)&1 for i in range(d)) for v in range(n)]
 pts=[];ranges=[]
 for s in range(d+1):
  start=len(pts);pts.extend((s,)+x for x in product(range(s+1),repeat=d));ranges.append((start,len(pts)))
 arr=np.array(pts,dtype=np.int64);covers=[np.zeros(len(pts),dtype=bool) for _ in fs];simplices=0
 for S in combinations(range(n),d+1):
  mask=sum(1<<v for v in S);targets=[i for i,(f,_) in enumerate(fs) if f&mask==mask]
  if not targets:continue
  M=[list(a) for a in zip(*[(1,)+vs[v] for v in S])];D=det(M)
  if D==0:continue
  adj=[[(-1)**(i+j)*det([row[:i]+row[i+1:] for k,row in enumerate(M) if k!=j]) for j in range(d+1)] for i in range(d+1)]
  AA=np.array(adj,dtype=np.int64); assert np.array_equal(AA@np.array(M,dtype=np.int64),D*np.eye(d+1,dtype=np.int64))
  inside=np.all(arr@AA.T*(1 if D>0 else -1)>=0,axis=1);simplices+=1
  for i in targets:covers[i]|=inside
 bad=[];amb=[]
 for (_,vert),cover in zip(fs,covers):
  vals=[int(cover[a:b].sum()) for a,b in ranges];p=poly_newton(vals)
  D=[(j-d)*p[j]+(j+1)*p[j+1] if j<d else Q(0) for j in range(d+1)]
  if max(D)<=0:continue
  if d>=2 and vals[1]*3**d<vals[2]*2**d:bad.append((vert,vals))
  else:amb.append((vert,vals,D))
 print('DIM',d,'TOTAL',len(fs),'SIMPLICES',simplices,'BAD',bad,'AMB',amb,flush=True)
 assert len(fs)==[1,2,5,20][d-1]
 assert not amb and (len(bad)==int(d==4))
 if d==4:assert bad==[(list(range(15)),[1,15,76,241,590])]
if __name__=='__main__':
 for d in range(1,5):check(d)
