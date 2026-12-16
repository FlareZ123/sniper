"""Exact graph-profile ingredients for small six-server orders.
All caps have total <= 0 in a hypothetical counterexample.
"""
from math import comb
from fractions import Fraction as F
from itertools import product
from functools import lru_cache as cache
from repaircuts115 import cuts as splitcuts
from greedy115 import cuts as greedycuts

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@cache(None)
def H(N,k,h):return F(C(N-h,k), C(N,k))
def K(x,M,B):
 assert 0<=x<=M and B>=1
 z=0
 while x:
  x-=(x*min(M,B)+M-1)//M;M-=1;z+=1
 return z

def dense(n,d,A):
 return min((F(k)+(n-k)*(H(n-1,k//2,d)+H(n-1,(k+1)//2,d)-H(n-1,k,d)),k) for k in range(2,A+1))
def threshold(n,d,A):
 M=n-2
 for m in range(3,M):
  for t in range(2,m):
   a=2+t+K(min(M-t,M-max(2*d-3,A-1)),M-t,max(1,d-t+1))
   V=M-m-1
   b=min(2+m+K(int(V*(H(m,r,t)+H(m,m-r,t))),V,max(1,d-max(r,m-r)+1)) for r in range(1,m))
   if min(a,b)>A:
    c=m+2
    return max(7,c) if n in (21,22) else c
 return M+2

def profiles(n,A,d,k,l,c,mode='S',variant=0):
 V=n-d-1;q=A-d
 M=(k,d-k,l,V-l) if mode=='S' else (d,V)
 a=d//2;b=d-a;D=C(d,a)
 cuts=splitcuts(n,A,d,1 if mode=="S" else 2,mode=="S")
 if not cuts:cuts=[(0,0,1)]
 for g,m in enumerate(M):
  if m==0:continue
  for s in product(*(range(v+1-(i==g)) for i,v in enumerate(M))):
   W=(g>=2 if mode=='S' else g==1)
   h=sum(s[:2]) if mode=='S' else s[0]
   j=sum(s[2:]) if mode=='S' else s[1]
   deg=h+j+int(not W)
   if h<(1 if mode=='S' else 2) or deg<d:continue
   if mode=='B':
    f=C(d-h,a-h)+C(d-h,b-h)
    yield (g,*s),[(D*rhs-V*u*f) if W else 0 for u,v,rhs in cuts]
    continue
   if ((g%2==0)!=(deg>=c)):continue
   if deg==d and s[0]+s[2]<k:continue
   if h==1 and (s[0]!=1 or j<q):continue
   if h==1 and j==q and k<d and ((not W) or s[3]>0):continue
   sing=h==1 and W;center=g==0;special=sing and j==q and s[3]>0
   if variant==1 and special:continue
   if variant==2 and k<d:continue
   wcap=(min(j,1) if j<=q else j) if center else 0
   lowcap=(min(s[3],1) if j<=q else s[3]) if center else 0
   highcap=(min(s[2],1) if j<=q else s[2]) if center else 0
   wsp=j*int(center and j>=min(2*q,q+3))
   row=[int(sing)-wcap,int(h==1 and not W)-h*int(center),int(special)-wsp,int(sing and g==3)-lowcap,int(sing and g==2)-highcap]
   f=C(d-h,a-h)+C(d-h,b-h)
   row.extend((D*rhs-V*(u*f-v*D*int(sing))) if W else 0 for u,v,rhs in cuts)
   if k<d:row.append(int(sing and j==q)-min(wcap,1))
   # Low-neighbor transfer eligibility; count only vertices of the
   # forced special degree q+1, in their proper degree region.
   low=q+1<c
   def elig(z):
    if not center or j<min(2*q,q+3):return False
    if j>=2*q:return True
    m=j-q-1;lo=max(z,q-s[2]+int(not low),1);hi=min(q,s[3]-int(low),m*(m-1))
    return any(all(C(t,r)<=(V-j)*C(t-2,r-2)+m*C(m-r,r) for r in range(1,t+1)) for t in range(lo,hi+1))
   for z in range(1,q+1):
    row.append(int(special and s[3]>=z)-int(elig(z))*min(wcap,s[3] if low else s[2]))
   # Triangle-free all-low special requires >=3 nonadjacent-to-v
   # singleton deficiencies. Hence its full W-neighborhood lies in N(x).
   m=d-1-h
   coef=max(((c-1-t)*min(t-1,m) for t in range(2,d+1)),default=0)
   full=max(((c-1-t)*(t-1) for t in range(2,d+1)),default=0)
   cap=min(wcap,s[3] if low else s[2]) if center and j>=q+3 and s[3]>=q+int(low) and elig(q) else 0
   if center:
    if m:cap=min(cap,coef*s[3]//(2*m+coef*int(low)))
    if d-1+m>0:cap=min(cap,full*s[3]//(d-1+m+full*int(low)))
   row.append(int(special and s[2]==0)-cap)
   if variant==2:
    row.append((d+1)-V*int(sing) if W else 0)
    row.append(1-V*int(special) if W else 0)
   if variant!=2:
    yield (g,*s),row
    continue
   # Actual singleton occupancy and special-count consistency.
   def occ():
    if not center:
     yield 0,0,0,0,tuple(0 for _ in range(q))
     return
    for ph in range(min(s[2],wcap)+1):
     for pl in range(min(s[3],wcap-ph)+1):
      p=ph+pl
      if p==0:continue
      def tgood(t):
       if p<2 or j<min(2*q,q+3):return False
       if p==2 and j>=2*q:return t<q
       if t>s[3]-int(low) or q-t>s[2]-int(not low):return False
       if t==q and (p<3 or j<q+3 or q-min(pl-int(low),p-3)>s[3]-pl):return False
       if j>=2*q:return True
       m0=j-q-1;v0=min(m0,p-1)
       for r in range(1,t+1):
        u0=(V-j)*C(t-2,r-2)
        if C(t,r)>u0 and (v0<r or C(t,r)>u0+v0*C(m0-r,r)):return False
       return True
      ok=[t for t in range(1,q+1) if tgood(t)]
      for sp in range(1+min((pl if low else ph),wcap) if ok else 1):
       if sp and p>=3:
        m0=d-1-h
        cl=max((min(sp,c-1-t)*(t-1) for t in range(2,d+1)),default=0)
        cm=max((min(sp,c-1-t)*min(t-1,m0) for t in range(2,d+1)),default=0)
        if (d-1)*sp>cl*(s[3]-pl)+(d-1)*sp*(s[2]-ph):continue
        if 2*m0*sp>cm*(s[3]-pl)+2*m0*sp*(s[2]-ph):continue
       for al in range(sp+1 if q in ok else 1):
        if sp>al and not any(t<q for t in ok):continue
        if al:
         m0=d-1-h
         cl=max((min(al,c-1-t)*(t-1) for t in range(2,d+1)),default=0)
         cm=max((min(al,c-1-t)*min(t-1,m0) for t in range(2,d+1)),default=0)
         if (d-1+m0)*al>cl*(s[3]-pl) or 2*m0*al>cm*(s[3]-pl):continue
        capz=tuple((al if z==q else al+(sp-al)*int(any(z<=t<q for t in ok))) for z in range(1,q+1))
        yield ph,pl,sp,al,capz
   for ph,pl,sp,al,capz in occ():
    rr=list(row)
    vals=(int(sing and g==2)-ph,int(sing and g==3)-pl,int(special)-sp,int(special and s[2]==0)-al)
    rr.extend(vals);rr.extend(-v for v in vals)
    rr.extend(int(special and s[3]>=z)-v for z,v in enumerate(capz,1))
    yield (g,*s),rr

def cross(p):
 g,*s=p;I=len(s)
 return [s[j]*(g==i)-s[i]*(g==j) for i in range(I) for j in range(i+1,I)]
def value(M,p,a,A):
 g,*s=p;I=len(M);u=a[0];r=a[1:1+I];b=a[1+I:1+2*I];alpha,beta,rhs=a[-3:];S=[x+y for x,y in zip(r,b)]
 if S[g]==M[g]:return F(0 if rhs>0 else 1)
 R=B=Z=F(1)
 for i,m in enumerate(M):
  if not m:continue
  N=m-(i==g);R*=H(N,r[i],s[i]);B*=H(N,b[i],s[i]);Z*=H(N,S[i],s[i])
 if u and g<(2 if I==4 else 1):R=Z=F(0)
 if rhs>0:return F(M[g]-S[g],M[g])*F(A+1,rhs)*(alpha*R+beta*B)
 raw=F(S[g],M[g])+F(M[g]-S[g],M[g])*(R+B-Z)
 if rhs in (-1,-2) and g>=2 and I==4 and sum(s[:2])==1:
  raw-=F(M[g]-S[g],2*M[g])*((R-Z) if rhs==-1 else (B-Z))
 return raw
def fixedsave(M,a):
 I=len(M);r=a[1:1+I];b=a[1+I:1+2*I];J=M[2:];S=[r[i]+b[i] for i in (2,3)]
 # choose any pair of singleton partners of one color at occupied
 # centers. If exactly one center is selected, the guaranteed special
 # center has probability 1/d of being that center. The pair and one
 # common W neighbor must remain white.
 prob=min((H(J[0],S[0],t)*H(J[1],S[1],3-t) for t in range(4) if t<=J[0] and 3-t<=J[1]),default=F(0))
 d=sum(M[:2]);rr=sum(r[:2]);bb=sum(b[:2])
 # if both color events could work, choose one fixed pair or one side
 # adaptively. Events for r=1,b=1 and special center distinct colors disjoint.
 pr=F(0) if sum(b[2:]) else F(1) if rr>=2 else F(rr,d)
 pb=F(0) if sum(r[2:]) else F(1) if bb>=2 else F(bb,d)
 return prob*min(F(1),pr+pb) if pr<1 and pb<1 else prob

def ucost(a,A,M=None):
 I=(len(a)-4)//2;T=2 if I==4 else 1
 nr=not sum(a[1:1+T]);nb=not sum(a[1+I:1+I+T]);alpha,beta,rhs=a[-3:]
 if rhs>0:return F(0) if a[0] else F((A+1)*(alpha*nr+beta*nb),rhs)
 return int(a[0] or nr or nb)+(F(1,2) if rhs in (-1,-2) else 0)-(fixedsave(M,a) if rhs==-3 else 0)
def bound(M,ps,aa,ww,th,la,D,n,A,d,mode,variant=0):
 I=len(M);assert len(th)==I*(I-1)//2 and all(type(t)==int for t in th);assert all(type(t)==int and t>=0 for t in la)
 assert len(aa)==len(ww) and all(type(w)==int and w>0 for w in ww)
 if aa:assert sum(ww)==D>0
 else:assert D==1
 u=0
 for a,w in zip(aa,ww):
  assert len(a)==4+2*I and a[0] in (0,1) and all(type(x)==int and x>=0 for x in a[:-1]) and type(a[-1])==int
  r=a[1:1+I];b=a[1+I:1+2*I];assert all(r[i]+b[i]<=M[i] for i in range(I)) and sum(r)+a[0]>0 and sum(b)>0
  rr=sum(r)+a[0];bb=sum(b);assert rr+bb<=A
  assert (tuple(a[-3:])==(0,0,0) or tuple(a[-3:]) in greedycuts(n,A,d,1 if mode=="S" else 2,rr,bb)
   or mode=="S" and ((tuple(a[-3:])==(0,0,-1) and sum(b[2:])==0) or (tuple(a[-3:])==(0,0,-2) and sum(r[2:])==0) or (tuple(a[-3:])==(0,0,-3) and variant==2)))
  u+=w*ucost(a,A,M)
 mx={}
 for p,cc in ps:
  assert len(cc)==len(la);g=p[0]
  val=sum((w*value(M,p,a,A) for a,w in zip(aa,ww)),F(0))+sum(t*x for t,x in zip(th,cross(p)))-sum(t*x for t,x in zip(la,cc))
  mx[g]=max(mx.get(g,val),val)
 assert set(mx)=={i for i,m in enumerate(M) if m}
 return F(u+sum(M[g]*x for g,x in mx.items()),D)
