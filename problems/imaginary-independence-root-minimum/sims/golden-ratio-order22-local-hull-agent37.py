#!/usr/bin/env python3
"""Exact order-22 fixed-exterior-clique exclusions via local clique hulls.
NumPy/SciPy generate candidate LP rays and supporting planes; all accepted
planes, hull rows, and contradictory leaves are checked with Python integers.
Run without -O. Use arguments n r q [seconds] (default 35-second checkpoints).
For long proofs rerun until EXACT PASS; delete any stale /tmp checkpoint first.
"""
from math import comb,gcd,floor
from functools import lru_cache
import numpy as np
from scipy.spatial import ConvexHull
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
import time,pickle,os,sys
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def mx(v):a,b,c,d=v;return(-d,a,b-3*d,c)
@lru_cache(None)
def res(s,k):
 if s:return mx(res(s-1,k))
 if k:
  v=res(0,k-1);return tuple(a+b for a,b in zip(v,mx(v)))
 return (1,0,0,0)
def check(A,B,w):
 assert len(w)==len(B) and all(type(x)==int and x>=0 for x in w)
 assert sum(a*b for a,b in zip(w,B))<0
 nz=[(a,row) for a,row in zip(w,A) if a]
 assert all(sum(a*row[j]for a,row in nz)>=0 for j in range(len(A[0])))

def farkas(A,B):
 M=np.array(A,float);b=np.array(B,float);sc=np.maximum(1,np.maximum(np.max(abs(M),axis=1),abs(b)));M=M/sc[:,None];b=b/sc
 p=linprog(np.r_[np.zeros(M.shape[1]),1.],A_ub=csr_matrix(np.c_[M,-np.ones(len(B))]),b_ub=b,bounds=(0,None),method='highs')
 if not p.success or p.fun<1e-10:return None
 y=-p.ineqlin.marginals/sc
 for scale in [10**6,10**9,10**12,10**15,10**18,10**21]:
  w=[max(0,int(round(a*scale)))for a in y];nonzero=[(a,row)for a,row in zip(w,A)if a]
  c=[sum(a*row[j]for a,row in nonzero)for j in range(len(A[0]))]
  w[0]+=max(0,-min(c))
  if sum(a*b for a,b in zip(w,B))<0:
   g=gcd(*w);w=[a//g for a in w];check(A,B,w);return w
 return None


@lru_cache(None)
def turan(n,r):
 if r<=0:return (1,)
 r=min(n,r) if n else r
 a=[1]+[0]*r
 for i in range(r):
  for j in range(i+1,0,-1):a[j]+=(n//r+(i<n%r))*a[j-1]
 return tuple(a)
@lru_cache(None)
def colored_caps(n,r):
 r=min(n,r);hi=turan(n,r);masks=[[]for _ in range(r+1)]
 def gen(limit,k,mask,col):
  if k:masks[k].append(mask)
  for i in range(limit):
   c=1<<(i%r)
   if not col&c:gen(i,k+1,mask|(1<<i),col|c)
 gen(n,0,0,0);tabs=[]
 for k in range(1,r):
  a=masks[k];a.sort();ffk=[0]
  for z in a:
   t=z;col=0
   while t:
    b=t&-t;t-=b;col|=1<<((b.bit_length()-1)%r)
   least=(z&-z).bit_length()-1
   ffk.append(ffk[-1]+sum(not(col>>(i%r)&1)for i in range(least)))
  assert len(a)==hi[k] and ffk[-1]==hi[k+1]
  q=0;T=[];D=C(r,k+1)**k;U=C(r,k)**(k+1)
  for i,b in enumerate(ffk):
   rhs=i**(k+1)*D
   while q<b and (k+1)*(q+1)<=(n-k)*i and (q+1)**k*U<=rhs:q+=1
   T.append(q)
  tabs.append(T)
 return tabs
@lru_cache(None)
def kk(k,a):
 if a<=0:return 0
 if k==1:return C(a,2)
 v=0
 while k>0 and a>0:
  t=k
  while C(t+1,k)<=a:t+=1
  a-=C(t,k);v+=C(t,k+1);k-=1
 assert a==0
 return v
@lru_cache(None)
def up(p,e,q,s):
 if s==2:return e
 if s>min(p,q):return 0
 tabs=colored_caps(p,q);a=e
 for k in range(2,s):
  T=tabs[k-1];a=T[min(a,len(T)-1)]
 return a
@lru_cache(None)
def lo(p,e,q,s,t):
 if s>p:return 0
 lb=max(0,C(p,s)-(C(p,2)-e)*C(p-2,s-2))
 if s==3 and p:
  a,b=divmod(2*e,p);lb=max(lb,((p-b)*a*a+b*(a+1)**2-p*e+2)//3)
 # Contains a fixed clique of size z>=p-t; z may be zero.
 if t>=0:
  vals=[]
  for z in range(max(0,p-t),min(p,q)+1):
   if C(z,2)>e:continue
   d=p-z
   if d==0:vals.append(C(z,s));continue
   E=max(0,e-C(z,2)-C(d,2))
   if E>d*z:continue
   a,b=divmod(E,d)
   vals.append(C(z,s)+(d-b)*C(a,s-1)+b*C(a+1,s-1))
  if not vals:return 10**9
  lb=max(lb,min(vals))
 return lb

def cross(a,b):return(a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
@lru_cache(None)
def hull(m,q,s,t,upper):
 # upper/lower boundary points. Use Qhull only to propose supporting planes;
 # each plane is reconstructed and checked exactly against all finite points.
 points=[]
 for p in range(m+1):
  T=turan(p,q);e_max=T[2]if len(T)>2 else 0
  for e in range(e_max+1):
   u=up(p,e,q,s);l=lo(p,e,q,s,t)
   if l>u:continue
   points.append((p,e,u if upper else l))
 if len(points)<4 or np.linalg.matrix_rank(np.asarray(points,float)-points[0])<3:return []
 P=np.asarray(points,float);ch=ConvexHull(P);rows=set()
 for tri in ch.simplices:
  a,b,c=(points[i]for i in tri)
  n=cross(tuple(b[i]-a[i]for i in range(3)),tuple(c[i]-a[i]for i in range(3)))
  if not any(n):continue
  d=sum(x*y for x,y in zip(n,a));v=[sum(x*y for x,y in zip(n,p))-d for p in points]
  if max(v)<=0:pass
  elif min(v)>=0:n=tuple(-x for x in n);d=-d
  else:continue
  if (upper and n[2]<=0)or(not upper and n[2]>=0):continue
  g=gcd(*n,d);n=tuple(x//g for x in n);d//=g
  assert all(sum(x*y for x,y in zip(n,p))<=d for p in points)
  rows.add((*n,d))
 return sorted(rows)

def make(n,r,q,new=True):
 m=n-r;t=m-q;sk=[(s,k)for s in range(1,q+1)for k in range(r-s+1)];L=len(sk);A=[];B=[]
 def add(v,b=0):
  v=tuple(map(int,v));b=int(b)
  if any(v)or b<0:A.append(v);B.append(b)
 def eq(v,b=0):add(v,b);add([-z for z in v],-b)
 @lru_cache(None)
 def cl(s,k=0):return tuple(int(ss==s and j>=k)for ss,j in sk)
 @lru_cache(None)
 def F(s,j):return tuple(C(k,j)*(ss==s)for ss,k in sk)
 @lru_cache(None)
 def cc(j):return tuple(C(k,j-s)for s,k in sk)
 def lin(*terms):return tuple(sum(c*v[i]for c,v in terms)for i in range(L))
 add([1]*L,2**m-1)
 for i in range(4):eq([res(s,k)[i]for s,k in sk],-res(0,r)[i])
 eq(cl(1),m)
 z=turan(n,r)
 for j in range(2,r+1):add(cc(j),z[j]-C(r,j))
 for j in range(1,r):add(lin((r*(j+1),cc(j+1)),(-n*(r-j),cc(j))),n*(r-j)*C(r,j)-r*(j+1)*C(r,j+1))
 for p in range(n):
  a=2*(2*p+1)-n;add(lin((a,cc(2)),(-3,cc(3))),n*p*(p+1)-a*C(r,2)+3*C(r,3))
 for s in range(2,q+1):
  for k in range(r-s+1):
   add(lin((s,cl(s,k)),(-(m-s+1),cl(s-1,k))))
   add(lin((s,cl(s,k)),(-C(m-1,s-1),cl(1,k))))
   if k:
    d=(k+(s-1)*r+s-1)//s
    if d<=r-1:
     for u in range(m):
      z=C(u,s-1);b=C(u,s)-z*u
      add(lin((z,cl(1,d)),(1,cl(s)),(-1,cl(s,k))),C(m,s)-b)
    if s>=3:
     d=((k-1)*(s-1)+r)//s+1
     if d<=r-s+1:add(lin((1,cl(s)),(-1,cl(s,k)),(-(m-s+1),cl(s-1)),(m-s+1,cl(s-1,d))))
  if s>=3:
   z=C(m-2,s-2);add(lin((z,cl(2)),(-1,cl(s))),z*C(m,2)-C(m,s))
 for p in range(m):add(lin((2*(2*p+1)-m,cl(2)),(-3,cl(3))),m*p*(p+1))
 for j in range(r):
  a=min(q,r-j);z=turan(m,a)
  for s in range(1,a):add(lin((a*(s+1),F(s+1,j)),(-m*(a-s),F(s,j))))
  for s in range(2,a+1):add(lin((m,F(s,j)),(-z[s],F(1,j))))
  if a>=3:
   for p in range(m):add(lin((2*(2*p+1)-m,F(2,j)),(-3,F(3,j))),C(r,j)*m*p*(p+1))
 for k in range(r-1):
  for s in range(2,min(q,r-k)+1):add(lin((m,cl(s,k)),(-turan(m,q)[s],cl(1,k))))
 for s in range(2,q+1):add(lin((-1,cl(s))),-C(q,s))
 for s in range(3,q+1):
  for a in range(s-2,q):
   z=C(a,s-2);const=C(q,s)+t*(C(a,s-1)-a*z)-z*(C(q,2)+C(t,2))
   add(lin((z,cl(2)),(-1,cl(s))),-const)
 for j in range(1,r):
  N=C(r,j);maxmean=q*C(r-1,j)//N;levels=sorted({C(k,j)for k in range(r)})
  for s in range(2,min(q,r-j)+1):
   for a in range(s-1,min(q-1,maxmean)+1):
    z=C(a,s-1)
    for b in levels:
     if z*q*b+N*(C(a,s)-a*z)<=0:continue
     v=tuple(max(0,b-C(k,j))*(ss==1)for ss,k in sk)
     add(lin((-z,v),(-1,F(s,j))),-z*q*b-N*(C(a,s)-a*z))
 for d1 in range(1,r):
  for d2 in range(d1,r):
   k=d1+d2-r
   if not 1<=k<=r-2:continue
   for z in range(m):
    p=z*(z+1)//2;v=m*z-p;h=-m*p
    assert all(p*x+v*y+h<=m*(x*y-y*(y+1)//2)for x in range(m+1)for y in range(x+1))
    add(lin((p,cl(1,d1)),(v,cl(1,d2)),(m,cl(2)),(-m,cl(2,k))),m*C(m,2)-h)
 if new:
  before=len(A)
  # Local common-neighbor graphs: contain a clique of size >=p-t, since Q is fixed.
  for j in range(r):
   a=min(q,r-j)
   for s in range(3,a+1):
    for upper in (True,False):
     for u,v,w,b in hull(m,a,s,t,upper):add(lin((u,F(1,j)),(v,F(2,j)),(w,F(s,j))),b*C(r,j))
  # Threshold graphs: exact vertex/edge counts, counted higher faces are a subset.
  for k in range(r-2):
   for s in range(3,min(q,r-k)+1):
    for u,v,w,b in hull(m,q,s,-1,True):add(lin((u,cl(1,k)),(v,cl(2,k)),(w,cl(s,k))),b)
  print('new hull rows',len(A)-before,flush=True)
 if t==0:
  # Both parts are complete. Exact binomial inversion in the other direction.
  @lru_cache(None)
  def bt(j,l):
   row=lin(*[((-1)**(s-l)*C(s,l),F(s,j)) for s in range(max(1,l),q+1)])
   return row,C(r,j) if l==0 else 0
  @lru_cache(None)
  def bc(j,l):
   terms=[bt(j,z) for z in range(l,q+1)];return lin(*[(1,v) for v,c in terms]),sum(c for v,c in terms)
  def affine(*terms):
   return lin(*[(a,v)for a,(v,c) in terms]),sum(a*c for a,(v,c) in terms)
  def ar(*terms,rhs=0):
   row,c=affine(*terms);add(row,rhs-c)
  before=len(A)
  for s in range(1,q+1):eq(cl(s),C(q,s))
  for j in range(1,r+1):
   for l in range(q+1):
    ar((-1,bt(j,l)))
    if l>r-j:ar((1,bt(j,l)))
    if j>1:
     ar((j,bc(j,l)),(-(r-j+1),bc(j-1,l)))
     ar((j,bc(j,l)),(-C(r-1,j-1),bc(1,l)))
     if l:
      d=(l+(j-1)*q+j-1)//j
      if d<=q:
       for u in range(r):
        z=C(u,j-1);ar((z,bc(1,d)),(-1,bc(j,l)),rhs=z*u-C(u,j))
      if j>=3:
       d=((l-1)*(j-1)+q)//j+1
       if d<=q:ar((-1,bc(j,l)),(-(r-j+1),bc(j-1,0)),(r-j+1,bc(j-1,d)),rhs=-C(r,j))
  for d1 in range(1,q+1):
   for d2 in range(d1,q+1):
    l=d1+d2-q
    if not 1<=l<=q:continue
    for z in range(r):
     p=z*(z+1)//2;v=r*z-p;h=-r*p
     assert all(p*x+v*y+h<=r*(x*y-y*(y+1)//2) for x in range(r+1)for y in range(x+1))
     ar((p,bc(1,d1)),(v,bc(1,d2)),(-r,bc(2,l)),rhs=-h)
  print('transpose rows',len(A)-before,flush=True)
 for i,(s,k) in enumerate(sk):
  v=[0]*L;v[i]=1;add(v,C(m,s))
 return sk,A,B


def rules_for(n,r,q,sk):
 m=n-r;rules=[];cl=lambda s,k=0:tuple(int(ss==s and j>=k)for ss,j in sk)
 for s in range(1,q):
  for k in range(r-s):
   rules.append((cl(s,k),0,cl(s+1,k),0,lambda a,s=s:kk(s,a)))
 ext=colored_caps(m,q)
 for s,T in enumerate(ext,1):rules.append((cl(s),0,cl(s+1),0,lambda a,T=T:T[min(max(0,a),len(T)-1)]))
 tabs=colored_caps(n,r)
 for k in range(2,r):
  u=tuple(C(j,k-s)for s,j in sk);v=tuple(C(j,k+1-s)for s,j in sk);T=tabs[k-1]
  rules.append((u,C(r,k),v,C(r,k+1),lambda a,T=T:T[min(max(0,a),len(T)-1)]))
 for s in range(2,q+1):
  for k in range(r-s+1):
   rules.append((cl(1,k),0,cl(s,k),0,lambda a,s=s:turan(a,q)[s]if len(turan(a,q))>s else 0))
   if s>=3:
    def cap(a,s=s):
     for t in range(2,s):
      T=ext[t-1];a=T[min(max(0,a),len(T)-1)]
     return a
    rules.append((cl(2,k),0,cl(s,k),0,cap))
 return rules

def hullpts(lo,hi,cap):
 h=[]
 for x in range(lo,hi+1):
  y=cap(x)
  while len(h)>=2:
   a,b=h[-2];c,d=h[-1]
   if (d-b)*(x-c)>(y-d)*(c-a):break
   h.pop()
  h.append((x,y))
 return h

def hullrows(rule,lo,hi):
 u,u0,v,v0,cap=rule
 if lo==hi:return [v],[cap(lo)-v0]
 h=hullpts(lo,hi,cap);A=[];B=[]
 assert h[0][0]==lo and h[-1][0]==hi
 for (a,b),(c,d),(e,f) in zip(h,h[1:],h[2:]):assert (d-b)*(e-c)>=(f-d)*(c-a)
 for (a,b),(c,d) in zip(h,h[1:]):assert all((c-a)*cap(x)<=(c-a)*b+(d-b)*(x-a)for x in range(a,c+1))
 for (x,y),(xx,yy) in zip(h,h[1:]):
  dx=xx-x;dy=yy-y;A.append(tuple(dx*b-dy*a for a,b in zip(u,v)));B.append(dx*(y-v0)-dy*(x-u0))
 return A,B

def branch(n,r,q,seconds=35):
 sk,A0,B0=make(n,r,q);L=len(sk);rules=rules_for(n,r,q,sk);m=n-r;z=turan(n,r)
 key_to_group={};groups=[];rg=[];bounds=[]
 for i,(u,u0,v,v0,cap) in enumerate(rules):
  key=(u,u0)
  if key not in key_to_group:
   g=len(groups);key_to_group[key]=g;groups.append([])
   if u0:
    j=next(j for j in range(2,r)if C(r,j)==u0 and tuple(C(k,j-s)for s,k in sk)==u);lo=u0;hi=z[j]
   else:
    s=next(s for (s,k),a in zip(sk,u)if a);lo=0;hi=turan(m,q)[s]
   bounds.append((lo,hi))
  g=key_to_group[key];groups[g].append(i);rg.append(g)
 for i,rule in enumerate(rules):
  a,b=hullrows(rule,*bounds[rg[i]]);A0.extend(a);B0.extend(b)
 U=np.asarray([u for u,u0,v,v0,cap in rules],float);V=np.asarray([v for u,u0,v,v0,cap in rules],float)
 U0=np.array([u0 for u,u0,v,v0,cap in rules]);V0=np.array([v0 for u,u0,v,v0,cap in rules])
 # Store only additional rows per node; replay always rebuilds root system.
 todo=[([],[],bounds)];nodes=0;leaves=0;t=time.monotonic();state=f'/tmp/golden-branch-transpose-{n}-{r}-{q}.pkl'
 if os.path.exists(state):
  todo,nodes,leaves=pickle.load(open(state,'rb'));print('RESUME',nodes,leaves,len(todo),flush=True)
 M0=np.asarray(A0,float);b0=np.asarray(B0,float);sc=np.maximum(1,np.maximum(np.max(abs(M0),axis=1),abs(b0)));M0=M0/sc[:,None];b0=b0/sc
 while todo:
  if time.monotonic()-t>seconds:
   pickle.dump((todo,nodes,leaves),open(state,'wb'));print('CHECKPOINT',n,r,q,nodes,leaves,len(todo),flush=True);return False
  A,B,bd=todo.pop();nodes+=1
  if A:
   M=np.asarray(A,float);b=np.asarray(B,float);sc=np.maximum(1,np.maximum(np.max(abs(M),axis=1),abs(b)));M=np.vstack((M0,M/sc[:,None]));b=np.concatenate((b0,b/sc))
  else:M=M0;b=b0
  p=linprog(np.zeros(L),A_ub=csr_matrix(M),b_ub=b,bounds=(0,None),method='highs')
  if p.status==2:
   w=farkas(A0+A,B0+B)
   if w is None:raise RuntimeError(('uncertified',n,r,q,nodes))
   leaves+=1
   if leaves%100==0:print('LEAVES',nodes,leaves,len(todo),flush=True)
   continue
  if not p.success:raise RuntimeError(p.message)
  x=p.x;rounded=[int(round(a))for a in x];uu=U@x+U0;vv=V@x+V0;best=None
  for i,(u,u0,v,v0,cap) in enumerate(rules):
   a=max(0,floor(uu[i]+1e-8));b=cap(a)
   if vv[i]>b+1e-7:
    lo,hi=bd[rg[i]]
    if a<lo or a>=hi:
     if vv[i]-b>1e-5:raise RuntimeError(('hull violated',i,a,lo,hi,vv[i],b))
     continue
    score=(vv[i]-b)/max(1,vv[i])
    if best is None or score>best[0]:best=(score,i,a)
  if best is not None:
   _,i,a=best;g=rg[i];u,u0,*_=rules[i];lo,hi=bd[g]
   for l,h in [(a+1,hi),(lo,a)]:
    ad=A+[tuple(-z for z in u),u];bs=B+[u0-l,h-u0];newbd=bd.copy();newbd[g]=(l,h)
    for j in groups[g]:
     aa,bb=hullrows(rules[j],l,h);ad.extend(aa);bs.extend(bb)
    todo.append((ad,bs,newbd))
  else:
   frac=max(abs(a-b)for a,b in zip(x,rounded))
   if frac<1e-7:
    if all(a>=0 for a in rounded)and all(sum(a*b for a,b in zip(row,rounded))<=c for row,c in zip(A0+A,B0+B)):
     print('INTEGER SURVIVOR',n,r,q,[(s,k,a)for(s,k),a in zip(sk,rounded)if a],flush=True);return False
    raise RuntimeError('Numerical ambiguity; no claim.')
   j=max(range(L),key=lambda j:abs(x[j]-rounded[j]));a=floor(x[j]);u=tuple(int(i==j)for i in range(L));todo.append((A+[tuple(-z for z in u)],B+[-a-1],bd));todo.append((A+[u],B+[a],bd))
 assert nodes==2*leaves-1
 if os.path.exists(state):os.remove(state)
 print('EXACT PASS',n,r,q,'nodes',nodes,'leaves',leaves,flush=True);return True
if __name__=='__main__':branch(*map(int,sys.argv[1:]))
