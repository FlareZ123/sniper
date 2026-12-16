"""Exact standard-library replay. Usage: python verify_even18.py certs.json.
No solver, float arithmetic, or prior numerical search is used."""
from itertools import product, combinations
from math import comb, prod
from functools import lru_cache
import json,sys
K=9

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def opts(p,case):
 a,b,s,t=p;N=(a,s,9-a-s,b,t,9-b-t)
 for j,n in enumerate(N):
  if not n:continue
  side=j//3;kind=j%3
  X=slice(3*side,3*side+3);Y=slice(3*(1-side),3*(1-side)+3)
  A=N[X];B=N[Y];cap=list(N);cap[j]-=1
  for d in product(*(range(v+1) for v in cap)):
   iT,iH,iO=d[X];cT,cH,cO=d[Y];i=iT+iH+iO;c=cT+cH+cO
   if c<=i or (kind!=1 and i>1):continue
   if kind==0 and (i!=1 or c!=2):continue
   if kind==1 and not cT:continue
   if kind==0 and cH<max(0,B[1]-2*(A[0]-1)):continue
   if kind==0 and A[0]==1 and cH!=B[1]:continue
   eo=C(iH,2);ec=C(cH,2)+(cT+cO if cH else (cT+cO)//2)
   em=cT*min(1,i)+(iH+iO)*(cH+cO)+iT*min(2,cH+cO)
   for l in range(3):
    if kind==0:
     if l:continue
    elif i+c+l<3 or c+l<3 or (i+l>=2)!=(kind==1):continue
    el=int(l>0 and c-i>=2)
    U=min(18,max(1,min(C(i+c,2),eo+ec+em)+el))
    if case:
     typ,partner=case
     if j==0 and d[1]!=(partner=='H'):continue
     if typ=='R':
      if j==0 and d[3]:continue
      if j==1 and not d[3]:continue
      if j==2 and d[3]:continue
      if j==3 and (d[3]!=1 or d[1]!=2):continue
      if j in (4,5) and d[3]:continue
      if j==3:U=min(U,2)
      if j<3:
       ec=min(ec,C(d[4],2)+(d[5] if d[4] else d[5]//2)+int(d[3]==2))
       U=min(U,max(1,eo+ec+em+el))
      if j==5 and d[0] and (d[4]!=t or sum(d[3:])!=1):continue
      if j==4 and d[0] and d[5]<1:continue
      if j in (1,2) and d[0] and (d[4]<t or d[5]<2-t):continue
     else:
      if j==0 and d[3]!=(typ=='A'):continue
      if j==1 and d[3]!=1:continue
      if j==2 and d[3]>int(typ=='O'):continue
      if j==3 and (d[3] or d[1] not in (1,2) or d[0]>int(typ=='A') or d[2]>int(typ=='O') or (d[0] and d[2])):continue
    if kind!=0 and U<4:continue
    yield j,d,l,U,(eo,ec,em,el)

@lru_cache(None)
def distribution(N,d,q):
 z=[0]*(sum(d)+1)
 for hit in product(*(range(min(r,k)+1) for r,k in zip(d,q))):
  z[sum(hit)]+=prod(C(r,h)*C(n-r,k-h) for n,r,k,h in zip(N,d,q,hit))
 return z

def sample(N,j,d,l,q):
 if q[j]==N[j]:return 0
 M=list(N);M[j]-=1
 return sum(distribution(tuple(M),d,q)[max(0,2-l):])

def adapt(N,j,d,l,side,r,w):
 X=slice(3*side,3*side+3);Y=slice(3*(1-side),3*(1-side)+3)
 NX=N[X];NY=N[Y];dx=d[X];dy=d[Y];k=j%3
 if j//3==side:
  if r[k]==0:return 0
  nx=list(NX);nx[k]-=1;rr=list(r);rr[k]-=1
  a=distribution(tuple(nx),dx,tuple(rr));b=distribution(NY,(0,dy[1],dy[2]),w)
  return -sum(x*y for i,x in enumerate(a) for m,y in enumerate(b) if sum(dx)-i+l+dy[0]+m>=2)
 ny=list(NY);ny[k]-=1
 ww=list(w);ww[k]-=1
 inside=prod(C(n,q) for n,q in zip(NX,r))*prod(C(n,q) for n,q in zip(ny,ww))
 if w[k]==NY[k]:return inside
 z=distribution(NX,dx,r)
 return inside+sum(z[max(0,sum(dx)+l-1):])*prod(C(n,q) for n,q in zip(ny,w))

def row(N,p,case,key,o,eq):
 j,d,l,U,(eo,ec,em,el)=o;typ,*a=key;s=j//3
 own=d[3*s:3*s+3];other=d[3*(1-s):3*(1-s)+3]
 if eq:
  if typ=='class':return int(j==a[0]),N[a[0]]
  if typ=='inc':
   x,y=a;return d[y] if j==x else -d[x] if j==y else 0,0
  if typ=='shared':
   assert case[0]=='R';return int(j==1 and d[3]==2),1
  raise ValueError(key)
 if typ=='hall':return int(U>=a[0]),19-a[0]
 if typ=='flex':
  side,z=a;assert side in (0,1) and z>=1
  f=int(j%3==2 and sum(own)+l==1 and not other[0] and 2*sum(other)>9)
  cap=C(other[2],2) if j%3!=0 and sum(other)+l==3 else 0
  return (cap if s==1-side else 0)-(4*z*f if s==side else 0),-4*z*(z+1)
 if typ=='tribudget':
  aa,bb,ll=a;assert all(x in (0,1) for x in a)
  return (2*eo+3*em*int((s==0 and aa==0) or (s==1 and bb==0))+6*ec*int((s==1 and aa==1) or (s==0 and bb==1))+4*el*int(s==ll)),340
 if typ=='sample':
  q=tuple(a[0]);assert len(q)==6 and all(0<=x<=n for x,n in zip(q,N))
  return -sample(N,j,d,l,q),-9*prod(C(n,x) for n,x in zip(N,q))
 if typ=='adapt':
  side,r,w=a;r=tuple(r);w=tuple(w);assert side in (0,1) and len(r)==len(w)==3
  assert all(0<=x<=n for x,n in zip(r,N[3*side:3*side+3])) and all(0<=x<=n for x,n in zip(w,N[3*(1-side):3*(1-side)+3]))
  return adapt(N,j,d,l,side,r,w),0
 raise ValueError(key)

def verify(cert):
 p=tuple(cert['profile']);case=tuple(cert.get('case',()));a,b,s,t=p;N=(a,s,9-a-s,b,t,9-b-t)
 assert all(type(z)==int and z>0 for k,z in cert['ineq'])
 assert all(type(z)==int for k,z in cert['eq'])
 mx=[None]*6;rhs=None;n=0
 for o in opts(p,case):
  j=o[0];L=R=0;n+=1
  for eq,rows in [(False,cert['ineq']),(True,cert['eq'])]:
   for k,z in rows:
    x,y=row(N,p,case,k,o,eq);L+=z*x;R+=z*y
  if rhs is None:rhs=R
  assert rhs==R
  mx[j]=L if mx[j] is None else max(mx[j],L)
 bound=sum(N[j]*mx[j] for j in range(6) if N[j])
 assert rhs>bound,(p,case,rhs,bound)
 print(p,''.join(case) or '-',n,rhs,bound,rhs-bound)
 return p,case,n

def main(path):
 rows=json.load(open(path));seen=set();n=0
 for row in rows:
  p,c,m=verify(row);assert (p,c) not in seen;seen.add((p,c));n+=m
 assert seen=={((1,2,2,1),())}|{(p,c) for p in [(1,2,3,0),(1,2,3,1)] for c in product('RAO','HO')}
 print('PASS:',len(seen),'profile branches;',n,'options; exact integer arithmetic')
if __name__=='__main__':main(sys.argv[1])
