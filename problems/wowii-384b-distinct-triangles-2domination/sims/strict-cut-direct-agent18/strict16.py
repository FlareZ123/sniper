from itertools import product,combinations
from functools import lru_cache
from math import comb,prod
import json,sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def profiles(K):
 for a in range(4):
  for b in range(4-a):
   for s in range(min(2*b,K-a)+1):
    for t in range(min(2*a,K-b)+1):
     if (a,b,s,t)<=(b,a,t,s):yield (a,b,s,t)

def sizes(K,p):
 a,b,s,t=p;return (a,s,K-a-s,b,t,K-b-t)

def opts(K,p,case=()):
 a,b,s,t=p;N=sizes(K,p)
 for j,n in enumerate(N):
  if not n:continue
  side=j//3;kind=j%3
  X=slice(3*side,3*side+3);Y=slice(3*(1-side),3*(1-side)+3)
  A=N[X];B=N[Y];cap=list(N);cap[j]-=1
  for d in product(*(range(v+1) for v in cap)):
   iT,iH,iO=d[X];cT,cH,cO=d[Y];i=iT+iH+iO;c=cT+cH+cO
   if c<=i or (kind!=1 and i>1):continue
   if kind==0 and (i!=1 or c!=2 or (iT and B[1]==2*A[0] and A[0]>=2)):continue
   if kind==1 and not cT:continue
   if A[1]==2*B[0] and B[0] and cT!=int(kind==1):continue
   if kind==0 and B[1]==2*A[0] and A[0] and (cT or cO):continue
   if kind==0 and cH<max(0,B[1]-2*(A[0]-1)):continue
   if kind==0 and A[0]==1 and cH!=B[1]:continue
   # Tight triple cut: if z has margin <=2, all its tight cross-neighbors form a clique.
   if c-i<=2 and cT>2:continue
   eo=C(iH,2);ec=C(cH,2)+(cT+cO if cH else (cT+cO)//2)
   em=cT*min(1,iH if A[1]==2*B[0] and B[0] else i)+(iH+iO)*(cH+cO)+iT*(min(2,cH) if B[1]==2*A[0] and A[0] else min(2,cH+cO))
   for l in range(3):
    if kind==0:
     if l:continue
    elif i+c+l<3 or c+l<3 or (i+l>=2)!=(kind==1):continue
    el=int(l>0 and c-i>=2)
    U=min(2*K,max(1,min(C(i+c,2),eo+ec+em)+el))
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
    if a+b==3 and kind!=0 and U<4:continue
    yield j,d,l,U,(eo,ec,em,el)

@lru_cache(None)
def distribution(N,d,q):
 z=[1]
 for n,r,k in zip(N,d,q):
  y=[C(r,h)*C(n-r,k-h) for h in range(min(r,k)+1)]
  zz=[0]*(len(z)+len(y)-1)
  for i,a in enumerate(z):
   for j,b in enumerate(y):zz[i+j]+=a*b
  z=zz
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

def row(K,p,case,key,o):
 N=sizes(K,p);j,d,l,U,(eo,ec,em,el)=o;typ,*a=key;s=j//3;own=d[3*s:3*s+3];other=d[3*(1-s):3*(1-s)+3]
 if typ=='inc':
  x,y,sgn=a;return sgn*(d[y] if j==x else -d[x] if j==y else 0),0
 if typ=='shared':return a[0]*int(j==1 and d[3]==2),a[0]
 if typ=='hall':return int(U>=a[0]),2*K+1-a[0]
 if typ=='flex':
  side,z=a;assert side in (0,1) and z>=1
  f=int(j%3==2 and sum(own)+l==1 and not other[0] and 2*sum(other)>K)
  cap=C(other[2],2) if j%3!=0 and sum(other)+l==3 else 0
  return (cap if s==1-side else 0)-(4*z*f if s==side else 0),-4*z*(z+1)
 if typ=='guard':
  side=a[0]; aa,bb,ss,tt=p
  return int(s==side and j%3!=0 and sum(other)+l==3 and other[1]>=2),max(0,aa-2*(2*aa-tt)) if side==0 else max(0,bb-2*(2*bb-ss))
 if typ=='tribudget':
  aa,bb,ll=a;assert all(x in (0,1) for x in a)
  return 2*eo+3*em*int((s==0 and aa==0) or (s==1 and bb==0))+6*ec*int((s==1 and aa==1) or (s==0 and bb==1))+4*el*int(s==ll),2*(K*(2*K+1)-1)
 if typ=='sample':
  q=tuple(a[0]);assert len(q)==6 and all(0<=x<=n for x,n in zip(q,N))
  return -sample(N,j,d,l,q),-K*prod(C(n,x) for n,x in zip(N,q))
 if typ=='adapt':
  side,r,w=a;r=tuple(r);w=tuple(w);assert side in (0,1) and len(r)==len(w)==3
  assert all(0<=x<=n for x,n in zip(r,N[3*side:3*side+3])) and all(0<=x<=n for x,n in zip(w,N[3*(1-side):3*(1-side)+3]))
  return adapt(N,j,d,l,side,r,w),0
 raise ValueError(key)

def verify(K,p,case,cert):
 N=sizes(K,p);mx=[None]*6;rhs=None;n=0
 for o in opts(K,p,case):
  j=o[0];L=R=0;n+=1
  for k,z in cert:
   assert type(z)==int and z>0
   x,y=row(K,p,case,k,o);L+=z*x;R+=z*y
  if rhs is None:rhs=R
  assert rhs==R
  mx[j]=L if mx[j] is None else max(mx[j],L)
 if any(N[j] and mx[j] is None for j in range(6)):return n,None
 bound=sum(N[j]*mx[j] for j in range(6) if N[j])
 assert rhs>bound,(K,p,case,rhs,bound)
 return n,rhs-bound

if __name__=='__main__':
 path=sys.argv[1];certs=json.load(open(path));seen=set();total=0
 for K,p,case,cert in certs:
  p=tuple(p);case=tuple(case);assert p in set(profiles(K)) and (K,p,case) not in seen;seen.add((K,p,case));n,gap=verify(K,p,case,cert);total+=n
  print(K,p,case,n,gap)
 print('PASS',len(seen),'branches',total,'options')
