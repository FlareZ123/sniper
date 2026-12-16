#!/usr/bin/env python3
"""Exact order-20 golden-ratio imaginary-root exclusion, with interval hull cuts.
SciPy/HiGHS proposes branches and dual rays; integer checks certify every leaf.
Requires Agent42's adjacent golden-ratio-vectors-agent42.cpp; see manuscript.
"""
from math import comb
from functools import lru_cache
import numpy as np
from scipy.optimize import linprog
import time
from math import gcd,floor
from pathlib import Path

def C(n,k):return comb(n,k)if 0<=k<=n else 0
def mx(v):a,b,c,d=v;return(-d,a,b-3*d,c)
@lru_cache(None)
def res(s,k):
 if s:return mx(res(s-1,k))
 if k:
  v=res(0,k-1);return tuple(a+b for a,b in zip(v,mx(v)))
 return (1,0,0,0)
def make(n,r,mode=1):
 m=n-r;sk=[(s,k)for s in range(1,min(m,r)+1)for k in range(r-s+1)];L=len(sk);A=[];B=[]
 def add(v,b):A.append(tuple(v));B.append(b)
 def eq(v,b):add(v,b);add([-z for z in v],-b)
 def cl(s,k=0):return [int(ss==s and j>=k)for ss,j in sk]
 def cc(j):return [C(k,j-s)for s,k in sk]
 def diff(a,b,p=1,q=1):return [p*x-q*y for x,y in zip(a,b)]
 add([1]*L,2**m-1)
 for i in range(4):eq([res(s,k)[i]for s,k in sk],-res(0,r)[i])
 eq(cl(1),m)
 z=[1]+[0]*r
 for i in range(r):
  for j in range(i+1,0,-1):z[j]+=(n//r+(i<n%r))*z[j-1]
 for j in range(2,r+1):add(cc(j),z[j]-C(r,j))
 for j in range(1,r):add(diff(cc(j+1),cc(j),r*(j+1),n*(r-j)),n*(r-j)*C(r,j)-r*(j+1)*C(r,j+1))
 for q in range(n):
  a=2*(2*q+1)-n
  add(diff(cc(2),cc(3),a,3),n*q*(q+1)-a*C(r,2)+3*C(r,3))
 for s in range(2,min(m,r)+1):
  for k in range(r-s+1):
   add(diff(cl(s,k),cl(s-1,k),s,m-s+1),0)
 for q in range(m):
  a=2*(2*q+1)-m
  add(diff(cl(2),cl(3),a,3),m*q*(q+1))
 for s in range(3,min(m,r)+1):
  z=C(m-2,s-2);add(diff(cl(2),cl(s),z,1),z*C(m,2)-C(m,s))
 for s in range(2,min(m,r)+1):
  for k in range(1,r-s+1):
   a=(k+(s-1)*r+s-1)//s
   if a<=r-1:
    z=C(m-1,s-1);add([u-v+z*w for u,v,w in zip(cl(s),cl(s,k),cl(1,a))],z*m)
   if s>=3:
    a=((k-1)*(s-1)+r)//s+1
    if a<=r-s+1:
     z=m-s+1;add([u-v-z*w+z*t for u,v,w,t in zip(cl(s),cl(s,k),cl(s-1),cl(s-1,a))],0)
 if mode:
  for j in range(1,r):
   for s in range(1,min(m,r-j)):
    p=(r-j)*(s+1);q=m*(r-j-s)
    add([C(k,j)*(p*(ss==s+1)-q*(ss==s))for ss,k in sk],0)
   for s in range(2,min(m,r-j)+1):
    a=r-j;z=[1]+[0]*a
    for i in range(a):
     for t in range(i+1,0,-1):z[t]+=(m//a+(i<m%a))*z[t-1]
    add([C(k,j)*(m*(ss==s)-z[s]*(ss==1))for ss,k in sk],0)
  for j in range(1,r-2):
   for q in range(m):
    a=2*(2*q+1)-m
    add([C(k,j)*(a*(ss==2)-3*(ss==3))for ss,k in sk],C(r,j)*m*q*(q+1))
  for s in range(2,min(m,r)+1):
   for k in range(1,r-s+1):
    add(diff(cl(s,k),cl(1,k),s,C(m-1,s-1)),0)
 return sk,A,B

def check(A,B,w):
 assert len(w)==len(B) and all(type(x)==int and x>=0 for x in w)
 assert sum(a*b for a,b in zip(w,B))<0
 assert all(sum(a*row[j]for a,row in zip(w,A))>=0 for j in range(len(A[0])))

def farkas(A,B):
 M=np.array(A,float);b=np.array(B,float);sc=np.maximum(1,np.maximum(np.max(abs(M),axis=1),abs(b)))
 M=M/sc[:,None];b=b/sc
 p=linprog(np.r_[np.zeros(M.shape[1]),1.],A_ub=np.c_[M,-np.ones(len(B))],b_ub=b,bounds=(0,None),method='highs')
 if not p.success or p.fun<1e-10:return None
 y=-p.ineqlin.marginals/sc
 for scale in [10**6,10**9,10**12,10**15,10**18,10**21]:
  w=[max(0,int(round(a*scale)))for a in y]
  c=[sum(a*row[j]for a,row in zip(w,A))for j in range(len(A[0]))]
  w[0]+=max(0,-min(c))
  if sum(a*b for a,b in zip(w,B))<0:
   g=gcd(*w);w=[a//g for a in w];check(A,B,w);return w
 return None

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
def colored_caps(n,r):
 r=min(n,r);hi=[1]+[0]*r
 for j in range(r):
  for k in range(j+1,0,-1):hi[k]+=(n//r+(j<n%r))*hi[k-1]
 masks=[[]for _ in range(r+1)]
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

def rules_for(n,r,sk,global_vector=None):
 m=n-r;rules=[];cl=lambda s,k=0:[int(ss==s and j>=k)for ss,j in sk]
 for s in range(1,min(m,r)):
  for k in range(r-s):
   u=cl(s,k);v=cl(s+1,k)
   rules.append((u,0,v,0,lambda a,s=s:kk(s,a)))
 ext=colored_caps(m,min(m,r))
 for s,T in enumerate(ext,1):
  rules.append((cl(s),0,cl(s+1),0,lambda a,T=T:T[min(max(0,a),len(T)-1)]))
 if global_vector is None:
  tabs=colored_caps(n,r)
  for k in range(2,r):
   u=[C(j,k-s)for s,j in sk];v=[C(j,k+1-s)for s,j in sk];T=tabs[k-1]
   rules.append((u,C(r,k),v,C(r,k+1),lambda a,T=T:T[min(max(0,a),len(T)-1)]))
 for s in range(2,min(m,r)+1):
  for k in range(1,r-s+1):
   rules.append((cl(1,k),0,cl(s,k),0,lambda a,s=s:C(a,s)))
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
 for (a,b),(c,d),(e,f) in zip(h,h[1:],h[2:]):
  assert (d-b)*(e-c)>=(f-d)*(c-a)
 for (a,b),(c,d) in zip(h,h[1:]):
  assert all((c-a)*cap(x)<=(c-a)*b+(d-b)*(x-a) for x in range(a,c+1))
 for (x,y),(xx,yy) in zip(h,h[1:]):
  dx=xx-x;dy=yy-y
  A.append([dx*b-dy*a for a,b in zip(u,v)]);B.append(dx*(y-v0)-dy*(x-u0))
 return A,B

def branch_hull(n,r,vector=None,idx=None):
 sk,A0,B0=make(n,r);L=len(sk);rules=rules_for(n,r,sk,vector);m=n-r
 if vector is not None:
  for j in range(2,r+1):
   row=[C(k,j-s)for s,k in sk];rhs=vector[j]-C(r,j)
   A0.extend([row,[-x for x in row]]);B0.extend([rhs,-rhs])
 for i,(s,k) in enumerate(sk):
  row=[0]*L;row[i]=1;A0.append(row);B0.append(C(m,s))
 z=[1]+[0]*r
 for i in range(r):
  for j in range(i+1,0,-1):z[j]+=(n//r+(i<n%r))*z[j-1]
 key_to_group={};groups=[];rg=[];bounds=[]
 for i,(u,u0,v,v0,cap) in enumerate(rules):
  key=(tuple(u),u0)
  if key not in key_to_group:
   g=len(groups);key_to_group[key]=g;groups.append([])
   if u0:
    j=next(j for j in range(2,r)if C(r,j)==u0 and [C(k,j-s)for s,k in sk]==u);lo=u0;hi=z[j]
   else:
    s=next(s for (s,k),a in zip(sk,u)if a);lo=0;hi=C(m,s)
   bounds.append((lo,hi))
  g=key_to_group[key];groups[g].append(i);rg.append(g)
 for i,rule in enumerate(rules):
  a,b=hullrows(rule,*bounds[rg[i]]);A0.extend(a);B0.extend(b)
 U=np.asarray([u for u,u0,v,v0,cap in rules],float);V=np.asarray([v for u,u0,v,v0,cap in rules],float)
 U0=np.array([u0 for u,u0,v,v0,cap in rules]);V0=np.array([v0 for u,u0,v,v0,cap in rules])
 todo=[(A0,B0,bounds)];nodes=0;leaves=0;t=time.monotonic()
 while todo:
  A,B,bd=todo.pop();M=np.asarray(A,float);b=np.asarray(B,float);sc=np.maximum(1,np.maximum(np.max(abs(M),axis=1),abs(b)))
  p=linprog(np.zeros(L),A_ub=M/sc[:,None],b_ub=b/sc,bounds=(0,None),method='highs');nodes+=1
  if p.status==2:
   w=farkas(A,B)
   if w is None:raise RuntimeError(('uncertified',n,r,vector,nodes))
   leaves+=1;continue
  if not p.success:raise RuntimeError(p.message)
  x=p.x;q=[int(round(a))for a in x];uu=U@x+U0;vv=V@x+V0;best=None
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
    ad=A+[[ -z for z in u],u];bs=B+[u0-l,h-u0];newbd=bd.copy();newbd[g]=(l,h)
    for j in groups[g]:
     aa,bb=hullrows(rules[j],l,h);ad.extend(aa);bs.extend(bb)
    todo.append((ad,bs,newbd))
  else:
   frac=max(abs(a-b)for a,b in zip(x,q))
   if frac<1e-7:
    if all(a>=0 for a in q) and all(sum(a*b for a,b in zip(row,q))<=c for row,c in zip(A,B)):
     raise RuntimeError(('INTEGER SURVIVOR',n,r,idx,vector,[(s,k,a)for(s,k),a in zip(sk,q)if a]))
    raise RuntimeError('Numerical ambiguity; no claim.')
   j=max(range(L),key=lambda j:abs(x[j]-q[j]));a=floor(x[j]);u=[int(i==j)for i in range(L)]
   todo.append((A+[[-z for z in u]],B+[-a-1],bd));todo.append((A+[u],B+[a],bd))
 assert nodes==2*leaves-1
 print('PASS',n,r,idx,'nodes',nodes,'leaves',leaves,'secs',time.monotonic()-t,flush=True)
 return True,nodes,leaves,None

def exact_vector(n,r,v,idx):
 sk,A,B=make(n,r);L=len(sk)
 for j in range(2,r+1):
  row=[C(k,j-s)for s,k in sk];rhs=v[j]-C(r,j)
  A.extend([row,[-x for x in row]]);B.extend([rhs,-rhs])
 M=np.array(A,float);b=np.array(B,float);sc=np.maximum(1,np.maximum(np.max(abs(M),axis=1),abs(b)))
 p=linprog(np.zeros(L),A_ub=M/sc[:,None],b_ub=b/sc,bounds=(0,None),method='highs')
 if p.status==2:
  w=farkas(A,B)
  assert w is not None,('no exact vector ray',idx)
  return 1,1,False
 if not p.success:raise RuntimeError(p.message)
 ok,nodes,leaves,_=branch_hull(n,r,v,idx=idx)
 assert ok
 return nodes,leaves,True

def main():
 import argparse
 from subprocess import run
 from tempfile import TemporaryDirectory
 parser=argparse.ArgumentParser()
 parser.add_argument('--r',type=int)
 parser.add_argument('--start',type=int,default=0)
 parser.add_argument('--stop',type=int)
 parser.add_argument('--n',type=int,default=20,choices=(20,21,22))
 a=parser.parse_args();n=a.n
 here=Path(__file__).resolve().parent
 rs=[a.r] if a.r else list(range(6,n-6))
 assert all(6<=r<=n-7 for r in rs)
 assert a.r==10 or (a.start==0 and a.stop is None)
 if any(r<=10 for r in rs):
  with TemporaryDirectory() as d:
   exe=Path(d)/'vectors'
   run(['g++','-O3','-std=c++17',str(here/'golden-ratio-vectors-agent42.cpp'),'-o',str(exe)],check=True)
   for r in (r for r in rs if r<=10):
    p=run([str(exe),str(n),str(r)],check=True,capture_output=True,text=True)
    vs=[list(map(int,l.split()))for l in p.stdout.splitlines()]
    assert len({tuple(v)for v in vs})==len(vs)
    if n==20:assert len(vs)==(1831 if r==10 else 0)
    start=a.start if r==10 else 0;stop=a.stop if r==10 else None
    nodes=leaves=branches=0
    for i,v in enumerate(vs[start:stop],start):
     z,l,b=exact_vector(n,r,v,i);nodes+=z;leaves+=l;branches+=b
    print('PASS vectors',n,r,'total',len(vs),'range',start,min(len(vs),stop if stop is not None else len(vs)),'nodes',nodes,'leaves',leaves,'branched',branches,flush=True)
 for r in (r for r in rs if r>=11):
  ok,*_=branch_hull(n,r);assert ok
 if a.r is None:print('PASS all core sizes at order',n,'(cover >=7 and r>=6 used)',flush=True)
if __name__=='__main__':main()
