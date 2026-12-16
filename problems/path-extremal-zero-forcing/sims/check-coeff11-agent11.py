"""Exact coefficient-11 certificate; Python standard library. Run with arguments 11 11."""
from math import comb,gcd
from functools import lru_cache
from fractions import Fraction as F

@lru_cache(None)
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def force_gap(n,k):return C(n,k)-C(n-k-1,k)-3*n*C(n-4,k-3)
def tail_check(n0,k):
 a=[force_gap(n0+i,k) for i in range(k)]
 while a:
  assert a[0]>=0
  a=[y-x for x,y in zip(a,a[1:])]

@lru_cache(None)
def P(n,k):return tuple(C(n-i+1,i) for i in range(k+1))
@lru_cache(None)
def cyc(n,k):return tuple(1 if i==0 else C(n-i,i)+C(n-i-1,i-1) for i in range(k+1))
def mul(a,b,k):return tuple(sum(a[j]*b[i-j] for j in range(i+1)) for i in range(k+1))
@lru_cache(None)
def edges_pol(p,k):return tuple(C(p,i)*2**i for i in range(k+1))
@lru_cache(None)
def paths_pol(n,p,k):
 assert 0<=p<=n and (p>0 or n==0)
 if p==0:return P(0,k)
 if n>=2*p:return mul(edges_pol(p-1,k),P(n-2*p+2,k),k)
 return mul(edges_pol(n-p,k),tuple(C(2*p-n,i) for i in range(k+1)),k)

@lru_cache(None)
def low(x,m,k):
 assert x>=0 and m>=0
 if m>=x: m=x
 p=max(1,x-m)
 best=None
 for s in [0]+list(range(4,x+1,2)):
  if s==x:
   if m<x:continue
   a=cyc(s,k) if s else P(0,k)
  elif x-s<p:continue
  else:
   a=paths_pol(x-s,p,k)
   if s:a=mul(a,cyc(s,k),k)
  best=a if best is None else tuple(map(min,best,a))
 assert best is not None,(x,m,k)
 return best

def hull(points):
 pts=[]
 for x,y in sorted(points.items()):
  while len(pts)>=2:
   x1,y1=pts[-2];x2,y2=pts[-1]
   if (y-y2)*(x2-x1)<=(y2-y1)*(x-x2):pts.pop()
   else:break
  pts.append((x,y))
 return pts
def interp(pts,num,den):
 assert pts[0][0]*den<=num<=pts[-1][0]*den
 for (x,y),(xx,yy) in zip(pts,pts[1:]):
  if num<=xx*den:return y*den+((num-x*den)*(yy-y))//(xx-x)
 return pts[-1][1]*den

@lru_cache(None)
def low_hull(L,m,k):
 points={};best=0
 for x in range(L+1):
  best=max(best,low(x,m,k)[k] if x>=k else 0);points[x]=best
 return hull(points)

def highlow(n,h,m,k):
 L=n-h;D=2*m-2*L;mlow=m-D
 assert D==2*L-2*mlow and 0<=mlow<=L
 l2=max(0,D-L);l1=D-2*l2;l0=L-l1-l2
 out=0
 for q in range(min(k,h)+1):
  den=C(h,q)
  num=l0*den+l1*C(h-1,q)+l2*C(h-2,q)
  if h==0:num=L
  out+=interp(low_hull(L,mlow,k-q),num,den)
 return out

@lru_cache(50000)
def after(l0,l1,l2,r1,r2,k,single=False):
 L=l0+l1-r1;I=l2-r2
 if single:
  m=l0+l1//2-r1
  isolated=max(0,r1-2*l0)
  L-=isolated;I+=isolated
 else:m=l0+l1//2-(r1+1)//2
 p=low(L,m,k)
 return sum(C(I,i)*p[k-i] for i in range(max(0,k-L),min(I,k)+1))

@lru_cache(4000)
def after_hull(l0,l1,l2,k,w1,w2,q,h):
 points={}
 for r1 in range(l1+1):
  for r2 in range(l2+1):
   D=l1+2*l2
   if r1+r2>D-3*(h-q) or r1+2*r2<3*q:continue
   if q==1 and (r1>l0+l1//2 or r1+r2<3):continue
   if h-q==1 and r2!=l2:continue
   if q==h and (r1!=l1 or r2!=l2):continue
   x=w1*r1+w2*r2;y=after(l0,l1,l2,r1,r2,k,q==1)
   points[x]=min(points.get(x,y),y)
 return hull(points)

def highlow_refined(n,h,m,k,a,ha,goal):
 L=n-h;D=2*m-2*L;mlow=m-D
 best=None
 for l1 in range(0,min(D,2*mlow)+1,2):
  l2=(D-l1)//2;l0=L-l1-l2
  if min(l0,l1,l2)<0 or (h==0 and l1) or (h<2 and l2):continue
  total=0
  for q in range(min(k,h)+1):
   den=C(h,q)
   if q==0:
    total+=after(l0,l1,l2,0,0,k);continue
   num1=l1*(den-C(h-1,q));num2=l2*(den-C(h-2,q))
   total+=max(interp(after_hull(l0,l1,l2,k-q,w1,w2,q,h),w1*num1+w2*num2,den)
       for w1,w2 in [(0,1),(1,0),(1,1),(1,2),(2,3),(3,4),(1,3),(2,1)])
  if total<goal:
   total=max(total,side_path_bound(n,k,h,m,a,ha,l0,l1,l2,goal))
  best=total if best is None else min(best,total)
 return best if best is not None else C(n,k)

@lru_cache(20000)
def edge_iso_pol(e,i,k):return tuple(sum(C(e,j)*2**j*C(i,t-j) for j in range(t+1)) for t in range(k+1))
@lru_cache(50000)
def long_val(e,i,r,X,M,k):
 return sum(edge_iso_pol(e,i,k)[j]*low(X-r,M-r,k)[k-j] for j in range(k+1))

WEIGHTS3=[(a,b,c) for a in range(6) for b in range(6) for c in range(6) if a+b+c and gcd(gcd(a,b),c)==1]
WEIGHTS2=[(a,b,0) for a in range(6) for b in range(6) if a+b and gcd(a,b)==1]

@lru_cache(300)
def grid_points(e2,l2,X,M,k,minr,maxr,flags,minD,maxD,q,h):
 no_both,all_one,both_all,no_sel=flags
 pts=[]
 for e in range(e2+1):
  if all_one and e:continue
  if no_sel and e!=e2:continue
  for i in range(e2-e+l2+1):
   if no_both and i<e2-e:continue
   if both_all and i:continue
   if no_sel and i!=l2:continue
   for r in range(minr,maxr+1):
    if r>M or r>X:continue
    lower=max(0,i-l2)
    upper=min(e2-e,i)
    if no_both:lower=max(lower,e2-e)
    if h-q==1:lower=max(lower,i)
    if lower>upper:continue
    rsum=2*e2-2*e+r+l2-i
    if rsum>maxD:continue
    if q==1 and rsum<minD:continue
    if 2*e2-2*e+upper+r+2*l2-2*i<minD:continue
    pts.append((e,i,r,long_val(e,i,r,X,M,k)))
 return tuple(pts)

def grid_hull(grid,w1,w2,w3):
 pts={}
 for e,i,r,v in grid:
  x=w1*e+w2*i-w3*r
  pts[x]=min(pts.get(x,v),v)
 return hull(pts)

def side_path_bound(n,k,h,m,a,ha,l0,l1,l2,goal):
 b=n-a;hb=h-ha;L=n-h;D=2*m-2*L;mlow=m-D;la=a-ha;lb=b-hb
 DA=m-2*la;DB=m-2*lb
 best=None
 for l0a in range(l0+1):
  l0b=l0-l0a;l1a=mlow-2*l0a;l1b=mlow-2*l0b;l2a=la-l0a-l1a;l2b=lb-l0b-l1b
  if min(l1a,l1b,l2a,l2b)<0 or l1a+l1b!=l1 or l2a+l2b!=l2:continue
  if (l2a and hb<2) or (l2b and ha<2) or (l1a and hb<1) or (l1b and ha<1):continue
  for e2 in range(max(0,l1//2-l0),min(l1a,l1b)+1):
   X=l0+l1-2*e2;M=mlow-e2
   if X<0 or M<0:continue
   total=0
   feasible=True
   for qa in range(min(k,ha)+1):
    for qb in range(min(k-qa,hb)+1):
     q=qa+qb
     da=C(ha,qa);db=C(hb,qb);den=da*db;p=F(qa,ha) if ha else F(0);t=F(qb,hb) if hb else F(0)
     E=e2*(1-p)*(1-t);I=e2*(p*(1-t)+(1-p)*t)+l2a*F(C(hb-2,qb),db)+l2b*F(C(ha-2,qa),da)
     R=(l1a-e2)*t+(l1b-e2)*p
     ne,ni,nr=(int(z*den) for z in (E,I,R));assert (ne,ni,nr)==(E*den,I*den,R*den)
     flags=(qa==0 or qb==0,(ha>0 and qa==ha) or (hb>0 and qb==hb),qa==ha and qb==hb,qa==qb==0)
     minr=((l1a-e2) if qb==hb and hb else 0)+((l1b-e2) if qa==ha and ha else 0)
     maxr=((l1a-e2) if qb else 0)+((l1b-e2) if qa else 0)
     minD=(DA if qa==ha else 3*qa)+(DB if qb==hb else 3*qb)
     maxD=(DA-3*(ha-qa) if qa else 0)+(DB-3*(hb-qb) if qb else 0)
     grid=grid_points(e2,l2,X,M,k-q,minr,maxr,flags,minD,maxD,q,h)
     if not grid:feasible=False;break
     val=0
     weights=WEIGHTS2 if minr==maxr else WEIGHTS3
     for w1,w2,w3 in weights:
      H=grid_hull(grid,w1,w2,w3);N=w1*ne+w2*ni-w3*nr
      if not H[0][0]*den<=N<=H[-1][0]*den:feasible=False;break
      val=max(val,interp(H,N,den))
     if not feasible:break
     total+=val
    if not feasible:break
   if feasible:
    best=total if best is None else min(best,total)
    if total<goal:return total
 return best if best is not None else C(n,k)

def degrees(a,cap,h,q,m):
 d=m-2*(a-h)-3*(h-q)
 if q==0:return [(2,a-h),(3,h)] if d==0 and (h==0 or cap>=3) else None
 u,r=divmod(d,q)
 if u<4 or u+bool(r)>cap:return None
 return [(2,a-h),(3,h-q),(u,q-r),(u+1,r)]
def side(a,b,k,r,ds):
 den=C(b,r)
 if not den:return 0
 num=sum(c*C(b-d,r) for d,c in ds);u,v=divmod(num,den)
 return (den-v)*C(u,k-r)+v*C(u+1,k-r)
def side_bound(a,b,k,da,db):
 return sum(max(side(a,b,k,r,da),side(b,a,k,k-r,db)) for r in range(k+1))

def certify(n,k):
 goal=C(n-k-1,k);target=C(n,k)-goal
 p=3*C(n-4,k-3);q=4*C(n-5,k-4)
 if n*p<=target:return (0,0,0,0,0)
 hmax=min(n,(n*p-target-1)//(p-q))
 aggs=coarse=profiles=sidepass=refined=0
 for h in range(0,2*n//5+1):
  L=n-h
  for m in range(max(n,L+(3*h+1)//2),2*L+1):
   if h==0 and m!=n:continue
   if hmax==0 and 2*m-2*L!=3*h:continue
   aggs+=1
   if highlow(n,h,m,k)>=goal:
    coarse+=1;continue
   remaining=[]
   for a in range(2,n//2+1):
    b=n-a
    if m<2*b:continue
    for ha in range(max(0,h-b),min(a,h)+1):
     hb=h-ha
     if m-2*(a-ha)>2*(b-hb) or m-2*(b-hb)>2*(a-ha):continue
     for qa in range(min(ha,hmax)+1):
      da=degrees(a,b-hb,ha,qa,m)
      if da is None:continue
      for qb in range(min(hb,hmax-qa)+1):
       db=degrees(b,a-ha,hb,qb,m)
       if db is None:continue
       profiles+=1
       if side_bound(a,b,k,da,db)>=goal:sidepass+=1
       else:remaining.append((a,ha,hb,qa,qb))
   if remaining:
    for a,ha in set((a,ha) for a,ha,hb,qa,qb in remaining):
     v=highlow_refined(n,h,m,k,a,ha,goal)
     if v<goal:
      print('RESIDUAL',n,k,h,m,'v',v,'goal',goal,'profiles',len(remaining),'example',remaining[:5],flush=True)
      return None
    refined+=len(remaining)
 assert profiles==sidepass+refined
 return aggs,coarse,profiles,sidepass,refined

if __name__=='__main__':
 import sys,time
 start=int(sys.argv[1]) if len(sys.argv)>1 else 11
 end=int(sys.argv[2]) if len(sys.argv)>2 else 11
 for k in range(start,end+1):
  t=time.time();n0=2*k+1
  while force_gap(n0,k)<0:n0+=1
  tail_check(n0,k)
  rows=[]
  for n in range(2*k+1,n0):
   ans=certify(n,k)
   if ans is None:sys.exit(1)
   rows.append(ans)
   print("n",n,"k",k,"stats",ans,flush=True)
   grid_points.cache_clear();long_val.cache_clear();after_hull.cache_clear();after.cache_clear()
  totals=tuple(map(sum,zip(*rows)))
  if k==11:assert n0==53 and totals==(8166,6714,94837,84706,10131)
  print('PASS',k,n0,totals,time.time()-t,flush=True)
