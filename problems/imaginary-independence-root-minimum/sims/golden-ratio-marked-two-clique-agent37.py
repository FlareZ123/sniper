#!/usr/bin/env python3
"""Order-22 marked two-clique profile exclusion.
Python 3, NumPy, SciPy (HiGHS/Qhull). Run without -O. Arguments r q a c [seconds].
All infeasibility leaves use integer Farkas certificates; timeout is not exclusion.
"""
from collections import defaultdict
from itertools import product
from functools import lru_cache
from math import comb, gcd, floor
import numpy as np
from scipy.sparse import csr_matrix, hstack
from scipy.optimize import linprog
from scipy.spatial import ConvexHull
import time,sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def powers(n):
    p=[(1,0,0,0)]
    for _ in range(n):
        a,b,c,d=p[-1]; p.append((-d,a,b-3*d,c))
    return p

def exact_check(S,w):
    if len(w)!=len(S.rows) or any(type(x)!=int or x<0 for x in w):return False
    if sum(a*b for a,b in zip(w,S.rhs))>=0:return False
    col=[0]*len(S.indices)
    for x,row in zip(w,S.rows):
        if x:
            for j,c in row.items():col[j]+=x*c
    return min(col,default=0)>=0

def solve(S):
    M=S.matrix();b=np.array(S.rhs,dtype=float);n=M.shape[1]
    if n==0:
        for i,y in enumerate(S.rhs):
            if y<0:
                w=[0]*len(S.rows);w[i]=1;assert exact_check(S,w);return w
        return None
    # Row scale to make LP numerical proposals more stable.
    sc=np.maximum(1,np.maximum(np.asarray(abs(M).max(axis=1).toarray()).ravel(),abs(b)))
    F=M.multiply(1/sc[:,None]).tocsr();bb=b/sc
    p=linprog(np.r_[np.zeros(n),1.],A_ub=hstack([F,-np.ones((len(b),1))],format='csr'),b_ub=bb,bounds=(0,None),method='highs')
    if not p.success or p.fun<1e-10:return None
    y=-p.ineqlin.marginals/sc
    # Each variable has its explicit positive coordinate upper bound;
    # restore nonnegative column sums after rounding a numerical ray.
    unit={next(iter(row)):i for i,row in enumerate(S.rows) if len(row)==1 and next(iter(row.values()))==1}
    for scale in [10**6,10**9,10**12,10**15,10**18,10**21]:
        w=[max(0,int(round(a*scale))) for a in y];col=[0]*n
        for x,row in zip(w,S.rows):
            if x:
                for j,c in row.items():col[j]+=x*c
        for j,c in enumerate(col):
            if c<0:w[unit[j]]-=c
        if exact_check(S,w):
            g=gcd(*w);return [x//g for x in w]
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
 points=[]
 for p in range(m+1):
  T=turan(p,q);e_max=T[2]if len(T)>2 else 0
  for e in range(e_max+1):
   u=up(p,e,q,s);l=lo(p,e,q,s,t)
   if l>u:continue
   points.append((p,e,u if upper else l))
 if len(points)<4 or np.linalg.matrix_rank(np.asarray(points,float)-points[0])<3:return []
 ch=ConvexHull(np.asarray(points,float));rows=set()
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

# Affine expression: dictionary keyed by variable index, constant in key -1.
def lin(*terms):
    z=defaultdict(int)
    for w,t in terms:
        if w:
            for k,v in t.items():z[k]+=w*v
    return {k:v for k,v in z.items() if v}
def constant(n):return {-1:n} if n else {}
class Sys:
    def __init__(self):self.indices=[];self.index={};self.rows=[];self.rhs=[];self.rules=[]
    def var(self,k):
        if k not in self.index:self.index[k]=len(self.indices);self.indices.append(k)
        return {self.index[k]:1}
    def add(self,v,b=0):
        b-=v.get(-1,0);v={k:c for k,c in v.items() if k>=0 and c}
        if v or b<0:self.rows.append(v);self.rhs.append(int(b))
    def eq(self,v,b=0):self.add(v,b);self.add(lin((-1,v)),-b)
    def rule(self,u,v,cap,lo,hi):
        if u.keys()=={-1} or not u:
            self.add(v,cap(u.get(-1,0)))
        else:
            self.rules.append((u,v,cap,lo,hi))
    def matrix(self):
        ptr=[0];ix=[];v=[]
        for row in self.rows:
            for k,c in sorted(row.items()):ix.append(k);v.append(c)
            ptr.append(len(ix))
        return csr_matrix((v,ix,ptr),shape=(len(self.rows),len(self.indices)),dtype=np.int64)

def bipartite_profile(S,name,p,q,cap):
    # X(s,k): subsets of q-clique of size s, with k common neighbors in p-clique.
    @lru_cache(None)
    def X(s,k):
        if s==0:return constant(int(k==p))
        if s<0 or s>q or k<0 or k>p or s+k>cap:return {}
        return S.var((name,s,k))
    @lru_cache(None)
    def F(s,j):return lin(*[(C(k,j),X(s,k)) for k in range(p+1)])
    @lru_cache(None)
    def Y(j,l):
        return lin(*[((-1)**(s-l)*C(s,l),F(s,j)) for s in range(l,q+1)])
    # All actual count variables must exist before solver runs.
    for s in range(1,q+1):
        for k in range(p+1):
            v=X(s,k)
            if v:S.add(v,C(q,s))
        S.eq(F(s,0),C(q,s))
    for j in range(p+1):
        for l in range(q+1):
            v=Y(j,l);S.add(lin((-1,v)))
            if j+l>cap:S.eq(v)
        S.eq(lin(*[(1,Y(j,l)) for l in range(q+1)]),C(p,j))
    def shape(Z,p,q):
        # Z(s,k) counts s-subsets of q with k common p-neighbors.
        @lru_cache(None)
        def T(s,k):return lin(*[(1,Z(s,l)) for l in range(k,p+1)])
        # Full threshold families are downward closed.
        for s in range(1,q+1):
            for k in range(1,p+1):
                S.add(lin((s,T(s,k)),(-(q-s+1),T(s-1,k))))
                S.add(lin((s,T(s,k)),(-C(q-1,s-1),T(1,k))))
                d=(k+(s-1)*p+s-1)//s
                # If every selected vertex has >=d neighbors, its common
                # neighborhood has >=k. Use supporting lines of binomial.
                if d<=p and s>=2:
                    for u in range(q):
                        z=C(u,s-1);S.add(lin((z,T(1,d)),(-1,T(s,k))),z*u-C(u,s))
                if s>=3:
                    d=((k-1)*(s-1)+p)//s+1
                    if d<=p:
                        S.add(lin((-1,T(s,k)),(q-s+1,T(s-1,d))), (q-s+1)*C(q,s-1)-C(q,s))
        # Exact two-threshold intersection overlap for pairs.
        for d1 in range(1,p+1):
            for d2 in range(d1,p+1):
                k=d1+d2-p
                if k<1:continue
                for u in range(q):
                    P=u*(u+1)//2;V=q*u-P;H=-q*P
                    assert all(P*x+V*y+H <= q*(x*y-y*(y+1)//2) for x in range(q+1) for y in range(x+1))
                    S.add(lin((P,T(1,d1)),(V,T(1,d2)),(-q,T(2,k))),-H)
        # Kruskal-Katona: the upper shadow size is bounded by the
        # number of s-subsets in the same hereditary threshold family.
        for s in range(1,q):
            for k in range(1,p+1):
                S.rule(T(s,k),T(s+1,k),lambda z,s=s:kk(s,z),0,C(q,s))
        return T
    T=shape(X,p,q);U=shape(Y,q,p)
    return X,F,Y,T,U

def build(r,q,a,c):
    S=Sys();m=q+1;n=r+m
    X,F,Y,T,U=bipartite_profile(S,'U',r,q,r)
    x,f,y,t,u=bipartite_profile(S,'M',a,c,r-1)
    # Inclusion and loss of at most the deleted part when passing to N(v).
    for z,zz,P,Q,P2,Q2 in [(T,t,r,q,a,c),(U,u,q,r,c,a)]:
        for s in range(1,Q2+1):
            for k in range(P2+1):
                S.add(lin((1,zz(s,k)),(-1,z(s,k))))
                S.add(lin((1,z(s,k+P-P2)),(-1,zz(s,k))),C(Q,s)-C(Q2,s))
            # Interval Hall inequalities for the exact degree histograms.
            for lo in range(P2+1):
                for hi in range(lo,P2+1):
                    # Marked common-neighbor degree h can arise only from
                    # full degree between h and h+(P-P2).
                    S.add(lin((1,zz(s,lo)),(-1,zz(s,hi+1)),(-1,z(s,lo)),(1,z(s,hi+P-P2+1))))
                    if lo+P-P2<=hi:
                        S.add(lin((1,z(s,lo+P-P2)),(-1,z(s,hi+1)),(-1,zz(s,lo)),(1,zz(s,hi+1))),C(Q,s)-C(Q2,s))
    # Each complete (j,s)-rectangle in the induced neighbor graph of v is
    # also a full rectangle in H-v.  At most all rectangles outside the
    # selected subrectangle may disappear.
    for s in range(c+1):
        for j in range(a+1):
            S.add(lin((1,f(s,j)),(-1,F(s,j))))
            S.add(lin((1,F(s,j)),(-1,f(s,j))),C(q,s)*C(r,j)-C(c,s)*C(a,j))
    # All exterior clique profile counts, marked and unmarked combined.
    @lru_cache(None)
    def A(s,k):return lin((1,X(s,k)),(1,x(s-1,k)))
    @lru_cache(None)
    def cl(s,k=0):return lin(*[(1,A(s,j)) for j in range(k,r-s+1)])
    @lru_cache(None)
    def moments(s,j):return lin(*[(C(k,j),A(s,k)) for k in range(r-s+1)])
    @lru_cache(None)
    def cc(j):return lin((1,constant(C(r,j))),*[(C(k,j-s),A(s,k)) for s in range(1,q+1) for k in range(r-s+1)])
    # r max clique, q max exterior clique, c<q so x(q,k)=0.
    P=powers(r)
    for h in range(4):S.eq(lin(*[(P[j][h],cc(j)) for j in range(r+1)]))
    z=turan(n,r)
    for j in range(2,r+1):S.add(cc(j),z[j])
    for j in range(1,r):S.add(lin((r*(j+1),cc(j+1)),(-n*(r-j),cc(j))))
    for p in range(n):S.add(lin((2*(2*p+1)-n,cc(2)),(-3,cc(3))),n*p*(p+1))
    for s in range(2,q+1):
        for k in range(r-s+1):
            S.add(lin((s,cl(s,k)),(-(m-s+1),cl(s-1,k))))
            S.add(lin((s,cl(s,k)),(-C(m-1,s-1),cl(1,k))))
            d=(k+(s-1)*r+s-1)//s
            if k and d<=r-1:
                for v in range(m):
                    z=C(v,s-1);b=C(v,s)-z*v
                    S.add(lin((z,cl(1,d)),(1,cl(s)),(-1,cl(s,k))),C(m,s)-b)
            if s>=3 and k:
                d=((k-1)*(s-1)+r)//s+1
                if d<=r-s+1:S.add(lin((1,cl(s)),(-1,cl(s,k)),(-(m-s+1),cl(s-1)),(m-s+1,cl(s-1,d))))
        if s>=3:
            z=C(m-2,s-2);S.add(lin((z,cl(2)),(-1,cl(s))),z*C(m,2)-C(m,s))
    for j in range(r):
        cap=min(q,r-j);z=turan(m,cap)
        for s in range(1,cap):S.add(lin((cap*(s+1),moments(s+1,j)),(-m*(cap-s),moments(s,j))))
        for s in range(2,cap+1):S.add(lin((m,moments(s,j)),(-z[s],moments(1,j))))
    for k in range(r-1):
        for s in range(2,min(q,r-k)+1):S.add(lin((m,cl(s,k)),(-turan(m,q)[s],cl(1,k))))
    for j in range(r):
        cap=min(q,r-j)
        for s in range(3,cap+1):
            for upper in (True,False):
                for v,w,y0,b in hull(m,cap,s,1,upper):
                    S.add(lin((v,moments(1,j)),(w,moments(2,j)),(y0,moments(s,j))),b*C(r,j))
    for k in range(r-2):
        for s in range(3,min(q,r-k)+1):
            for v,w,y0,b in hull(m,q,s,-1,True):
                S.add(lin((v,cl(1,k)),(w,cl(2,k)),(y0,cl(s,k))),b)
    tabs=colored_caps(n,r)
    for k in range(2,r):
        tab=tabs[k-1]
        S.rule(cc(k),cc(k+1),lambda z,tab=tab:tab[min(z,len(tab)-1)],C(r,k),turan(n,r)[k])
    for s in range(1,q):
        for k in range(r-s):
            S.rule(cl(s,k),cl(s+1,k),lambda z,s=s:kk(s,z),0,turan(m,q)[s])
    ext=colored_caps(m,q)
    for s in range(2,q+1):
        for k in range(r-s+1):
            S.rule(cl(1,k),cl(s,k),lambda z,s=s:turan(z,q)[s] if len(turan(z,q))>s else 0,0,m)
            if s>=3:
                def cap(z,s=s):
                    for k2 in range(2,s):
                        tab=ext[k2-1];z=tab[min(z,len(tab)-1)]
                    return z
                S.rule(cl(2,k),cl(s,k),cap,0,turan(m,q)[2])
    return S,cc,cl,moments


def cap_hull(cap,lo,hi):
    h=[]
    for x in range(lo,hi+1):
        y=cap(x)
        while len(h)>=2:
            a,b=h[-2];c,d=h[-1]
            if (d-b)*(x-c)>(y-d)*(c-a):break
            h.pop()
        h.append((x,y))
    assert all((d-b)*(e-c)>=(f-d)*(c-a) for (a,b),(c,d),(e,f) in zip(h,h[1:],h[2:]))
    assert all((c-a)*cap(x)<=(c-a)*b+(d-b)*(x-a) for (a,b),(c,d) in zip(h,h[1:]) for x in range(a,c+1))
    return h

def bounds_rows(S,u,v,cap,lo,hi):
    S.add(lin((-1,u)),-lo);S.add(u,hi)
    if lo==hi:S.add(v,cap(lo));return
    h=cap_hull(cap,lo,hi)
    for (x,y),(xx,yy) in zip(h,h[1:]):
        dx=xx-x;dy=yy-y
        S.add(lin((dx,v),(-dy,u)),dx*y-dy*x)

def val(expr,x):return expr.get(-1,0)+sum(c*x[j] for j,c in expr.items() if j>=0)

def branch(r,q,a,c,seconds=60):
    start=time.monotonic();S,*_=build(r,q,a,c)
    rules=S.rules;G=[];keys={};ri=[];bd=[]
    for i,(u,v,cap,lo,hi) in enumerate(rules):
        key=tuple(sorted(u.items()))
        if key not in keys:keys[key]=len(G);G.append([]);bd.append((lo,hi))
        g=keys[key];G[g].append(i);ri.append(g);bd[g]=(max(lo,bd[g][0]),min(hi,bd[g][1]))
    for i,(u,v,cap,*_) in enumerate(rules):bounds_rows(S,u,v,cap,*bd[ri[i]])
    baseR=S.rows[:];baseB=S.rhs[:];todo=[([],[],bd)];nodes=leaves=0
    print('ROOT',r,q,a,c,len(S.indices),len(baseR),len(rules),'seconds',round(time.monotonic()-start,2),flush=True)
    while todo:
        if time.monotonic()-start>seconds:
            print('TIMEOUT',r,q,a,c,nodes,leaves,len(todo),flush=True);return False
        R,B,bd=todo.pop();S.rows=baseR+R;S.rhs=baseB+B;nodes+=1
        M=S.matrix();b=np.array(S.rhs,float)
        sc=np.maximum(1,np.maximum(np.asarray(abs(M).max(axis=1).toarray()).ravel(),abs(b)))
        p=linprog(np.zeros(M.shape[1]),A_ub=M.multiply(1/sc[:,None]).tocsr(),b_ub=b/sc,bounds=(0,None),method='highs')
        if p.status==2:
            w=solve(S)
            if w is None:raise RuntimeError(('uncertified',r,q,a,c,nodes))
            assert exact_check(S,w);leaves+=1
            if leaves%100==0:print('LEAVES',nodes,leaves,len(todo),flush=True)
            continue
        if not p.success:raise RuntimeError(p.message)
        x=p.x;best=None
        for i,(u,v,cap,*_) in enumerate(rules):
            uu=val(u,x);vv=val(v,x);z=max(0,floor(uu+1e-8));target=cap(z)
            if vv>target+1e-7:
                lo,hi=bd[ri[i]]
                if z<lo or z>=hi:
                    if vv-target>1e-5:raise RuntimeError(('numerical hull violation',i,z,lo,hi,vv,target))
                    continue
                score=(vv-target)/max(1,vv)
                if best is None or score>best[0]:best=(score,i,z)
        if best:
            _,i,z=best;g=ri[i];lo,hi=bd[g]
            for l,h in [(z+1,hi),(lo,z)]:
                S.rows=R[:];S.rhs=B[:];newbd=bd[:];newbd[g]=(l,h)
                for j in G[g]:
                    u,v,cap,*_=rules[j];bounds_rows(S,u,v,cap,l,h)
                todo.append((S.rows,S.rhs,newbd))
        else:
            rounded=[round(z) for z in x];frac=max(abs(z-h) for z,h in zip(x,rounded))
            if frac<1e-7:
                if all(z>=0 for z in rounded) and all(sum(c*rounded[j] for j,c in row.items())<=b for row,b in zip(S.rows,S.rhs)) and all(val(v,rounded)<=cap(val(u,rounded)) for u,v,cap,*_ in rules):
                    print('INTEGER SURVIVOR',r,q,a,c,[(k,z) for k,z in zip(S.indices,rounded) if z],flush=True);return False
                raise RuntimeError('numerical ambiguity')
            j=max(range(len(x)),key=lambda j:abs(x[j]-rounded[j]));z=floor(x[j]);todo.append((R+[{j:-1}],B+[-z-1],bd));todo.append((R+[{j:1}],B+[z],bd))
    assert nodes==2*leaves-1
    print('EXACT PASS',r,q,a,c,nodes,leaves,'seconds',round(time.monotonic()-start,2),flush=True);return True

if __name__=='__main__':branch(*map(int,sys.argv[1:]))
