#!/usr/bin/env python3
"""Order-22 clique-pair profile with one exceptional exterior vertex.
Exact integer certificate for infeasible LP leaves; no conclusion for survivors.
"""
from math import comb,gcd,floor
from functools import lru_cache
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix,hstack,vstack
from multiprocessing import Pool
import sys,time,os,pickle,hashlib

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def mx(v):a,b,c,d=v;return(-d,a,b-3*d,c)
@lru_cache(None)
def res(s,k):
 if s:return mx(res(s-1,k))
 if k:
  v=res(0,k-1);return tuple(a+b for a,b in zip(v,mx(v)))
 return (1,0,0,0)

def addform(*terms):
 d={}
 for c,v in terms:
  if c:
   for i,x in v.items():d[i]=d.get(i,0)+c*x
 return {i:x for i,x in d.items() if x}

def colex(k,a):
 if a<=0:return 0
 if k==1:return C(a,2)
 v=0
 while k>0 and a>0:
  t=k
  while C(t+1,k)<=a:t+=1
  a-=C(t,k);v+=C(t,k+1);k-=1
 assert a==0
 return v

def convex_tangent(s,z):
 slope=C(z,s-1);return slope,C(z,s)-z*slope

class Model:
 def __init__(self,r,q,a,b,mode=4):
  self.r=r;self.q=q;self.a=a;self.b=b;self.n=r+q+1
  self.desc=[];self.rows=[];self.rhs=[];self.rules=[];self.matrices={}
  for name,R,Q,cap in [('A',r,q,r),('D',a,b,r-1)]+([('B',r,b,r),('C',a,q,r)] if mode==4 else []):
   self.matrices[name]=Matrix(self,name,R,Q,cap)
  self.L=len(self.desc)
  self.add({i:1 for i in range(self.L)},sum(2**M.Q-1 for M in self.matrices.values()))
  for M in self.matrices.values():M.constraints()
  A=self.matrices['A'];D=self.matrices['D']
  for i in range(4):
   row={j:res(s+(name=='D'),k)[i] for j,(name,s,k) in enumerate(self.desc) if name in ('A','D')}
   self.eq(row,-res(0,r)[i]-res(1,a)[i])
  @lru_cache(None)
  def cl(s):return addform((1,{-1:C(r,s)+C(a,s-1)}),(1,{j:C(k,s-t-(name=='D')) for j,(name,t,k) in enumerate(self.desc) if name in ('A','D')}))
  n=self.n
  def turan(s):
   v=[1]+[0]*r
   for i in range(r):
    z=n//r+(i<n%r)
    for k in range(i+1,0,-1):v[k]+=z*v[k-1]
   return v[s]
  for s in range(2,r+1):self.add(cl(s),turan(s))
  for s in range(1,r):self.add(addform((r*(s+1),cl(s+1)),(-n*(r-s),cl(s))),0)
  for z in range(n):self.add(addform((2*(2*z+1)-n,cl(2)),(-3,cl(3))),n*z*(z+1))
  if mode==4:
   B=self.matrices['B'];C_=self.matrices['C']
   for X,Y in [(A,B),(A,C_),(B,D),(C_,D)]:self.couple(X,Y)
   for s in range(1,q+1):
    for j in range(1,r+1):
     row=addform((1,A.F(s,j)),(-1,B.F(s,j)),(-1,C_.F(s,j)),(1,D.F(s,j)))
     self.add(row,(C(q,s)-C(b,s))*(C(r,j)-C(a,j)));self.add(addform((-1,row)),0)
  else:self.couple(A,D)
 def add(self,v,b=0):
  b-=v.get(-1,0);d={i:int(x) for i,x in v.items() if i>=0 and x}
  if not d and b>=0:return
  self.rows.append(d);self.rhs.append(int(b))
 def eq(self,v,b=0):self.add(v,b);self.add(addform((-1,v)),-b)
 def couple(self,X,Y):
  for transpose in (False,True):
   R,Q=(X.Q,X.R) if transpose else (X.R,X.Q)
   r,q=(Y.Q,Y.R) if transpose else (Y.R,Y.Q)
   for s in range(1,Q+1):
    delta=C(Q,s)-C(q,s)
    for k in range(R+1):
     u=X.T(s,k,transpose);v=Y.T(s,k,transpose)
     self.add(addform((1,v),(-1,u)))
     self.add(addform((1,X.T(s,k+R-r,transpose)),(-1,v)),delta)
  for s in range(1,X.Q+1):
   for j in range(1,X.R+1):
    f=addform((1,X.F(s,j)),(-1,Y.F(s,j)))
    self.add(f,C(X.Q,s)*C(X.R,j)-C(Y.Q,s)*C(Y.R,j));self.add(addform((-1,f)))
 def dense(self,rows=None):
  rows=self.rows if rows is None else rows;A=np.zeros((len(rows),self.L),dtype=np.int64)
  for i,row in enumerate(rows):
   for j,v in row.items():A[i,j]=v
  return A

class Matrix:
 def __init__(self,M,name,R,Q,cap):
  self.M=M;self.name=name;self.R=R;self.Q=Q;self.cap=cap;self.index={}
  for s in range(1,Q+1):
   for k in range(min(R,cap-s)+1):
    self.index[s,k]=len(M.desc);M.desc.append((name,s,k))
 @lru_cache(None)
 def F(self,s,j):
  if s==0:return {-1:C(self.R,j)}
  if s>self.Q or j>self.R:return {}
  return {i:C(k,j) for (t,k),i in self.index.items() if t==s and C(k,j)}
 @lru_cache(None)
 def dist(self,s,k,trans=False):
  if not trans:
   if s==0:return {-1:int(k==self.R)}
   return {self.index[s,k]:1}if (s,k)in self.index else {}
  if s>self.R or k>self.Q:return {}
  return addform(*[((-1)**(t-k)*C(t,k),self.F(t,s))for t in range(k,self.Q+1)])
 @lru_cache(None)
 def T(self,s,k,trans=False):
  return addform(*[(1,self.dist(s,j,trans))for j in range(k,(self.Q if trans else self.R)+1)])
 def constraints(self):
  M=self.M;R0,Q0=self.R,self.Q
  for s in range(1,Q0+1):M.eq(self.T(s,0),C(Q0,s))
  for trans in (False,True):
   R,Q=(Q0,R0) if trans else (R0,Q0)
   if trans:
    for s in range(1,Q+1):
     for k in range(R+1):
      v=self.dist(s,k,True);M.add(addform((-1,v)))
      if s+k>self.cap:M.add(v)
   for s in range(2,Q+1):
    for k in range(1,R+1):
     T=self.T(s,k,trans);P=self.T(s-1,k,trans);U=self.T(1,k,trans)
     if not T and not trans:continue
     M.add(addform((s,T),(-(Q-s+1),P)))
     M.add(addform((s,T),(-C(Q-1,s-1),U)))
     d=(k+(s-1)*R+s-1)//s
     if d<=R:
      for z in range(Q):
       v,b=convex_tangent(s,z);M.add(addform((v,self.T(1,d,trans)),(-1,T)),-b)
     if s>=3:
      d=((k-1)*(s-1)+R)//s+1
      if d<=R:M.add(addform((-1,T),(Q-s+1,self.T(s-1,d,trans))), (Q-s+1)*C(Q,s-1)-C(Q,s))
   for d1 in range(1,R+1):
    for d2 in range(d1,R+1):
     k=d1+d2-R
     if k<=0:continue
     for z in range(Q):
      p=z*(z+1)//2;v=Q*z-p;h=-Q*p
      assert all(p*x+v*y+h<=Q*(x*y-y*(y+1)//2)for x in range(Q+1)for y in range(x+1))
      M.add(addform((p,self.T(1,d1,trans)),(v,self.T(1,d2,trans)),(-Q,self.T(2,k,trans))),-h)

@lru_cache(None)
def colored_caps(n,r):
 r=min(n,r);hi=[1]+[0]*r
 for i in range(r):
  for j in range(i+1,0,-1):hi[j]+=(n//r+(i<n%r))*hi[j-1]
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
 return tabs,hi

@lru_cache(None)
def hullpts(lo,hi,cap):
 h=[]
 for x in range(lo,hi+1):
  y=cap[x]
  while len(h)>=2:
   a,b=h[-2];c,d=h[-1]
   if (d-b)*(x-c)>(y-d)*(c-a):break
   h.pop()
  h.append((x,y))
 return h

def hullrows(u,v,lo,hi,cap):
 if lo==hi:return [(v,cap[lo])]
 h=hullpts(lo,hi,cap);assert h[0][0]==lo and h[-1][0]==hi
 for (a,b),(c,d),(e,f) in zip(h,h[1:],h[2:]):assert (d-b)*(e-c)>=(f-d)*(c-a)
 out=[]
 for (a,b),(c,d) in zip(h,h[1:]):
  dx=c-a;dy=d-b;assert all(dx*cap[x]<=dx*b+dy*(x-a)for x in range(a,c+1))
  out.append((addform((dx,v),(-dy,u)),dx*b-dy*a))
 return out

def normalize(v,b=0):
 b-=v.get(-1,0);return {i:int(x)for i,x in v.items()if i>=0 and x},int(b)

class Caps(Model):
 def __init__(self,r,q,a,b,mode=4):
  super().__init__(r,q,a,b,mode)
  rules=[];seen=set()
  def rule(u,v,lo,hi,cap):
   if not v:return
   if not u or hi<=lo:return
   cap=tuple(cap);key=(tuple(sorted(u.items())),tuple(sorted(v.items())),lo,hi,cap)
   if key in seen:return
   seen.add(key);rules.append((u,v,lo,hi,cap))
  for M in self.matrices.values():
   for trans in (False,True):
    R,Q=(M.Q,M.R) if trans else (M.R,M.Q)
    for k in range(1,R+1):
     for s in range(1,min(Q,M.cap-k)):
      u=M.T(s,k,trans);v=M.T(s+1,k,trans);hi=C(Q,s)
      rule(u,v,0,hi,[colex(s,i)for i in range(hi+1)])
     for s in range(2,min(Q,M.cap-k)+1):
      rule(M.T(1,k,trans),M.T(s,k,trans),0,Q,[C(i,s)for i in range(Q+1)])
  @lru_cache(None)
  def cl(s):return addform((1,{-1:C(r,s)+C(a,s-1)}),(1,{j:C(k,s-t-(name=='D')) for j,(name,t,k) in enumerate(self.desc) if name in ('A','D')}))
  tabs,hi=colored_caps(self.n,r)
  for s in range(2,r):rule(cl(s),cl(s+1),C(r,s),hi[s],tabs[s-1])
  self.rules=rules;self.groups=[];self.rg=[];self.bounds=[];keys={}
  for i,(u,v,lo,hi,cap) in enumerate(rules):
   key=tuple(sorted(u.items()))
   if key not in keys:keys[key]=len(self.groups);self.groups.append([]);self.bounds.append((lo,hi))
   g=keys[key];assert self.bounds[g]==(lo,hi);self.groups[g].append(i);self.rg.append(g)
   for row,b in hullrows(u,v,lo,hi,cap):self.add(row,b)
  self.U=self.dense([normalize(u)[0]for u,v,lo,hi,cap in rules]);self.V=self.dense([normalize(v)[0]for u,v,lo,hi,cap in rules]);self.U0=np.array([u.get(-1,0)for u,v,lo,hi,cap in rules]);self.V0=np.array([v.get(-1,0)for u,v,lo,hi,cap in rules])

class Fast(Caps):
 def __init__(self,r,q,a,b,mode=4):
  super().__init__(r,q,a,b,mode)
  assert all(self.rows[0].get(i)==1 for i in range(self.L))
  d={}
  for row,rhs in zip(self.rows,self.rhs):
   g=gcd(rhs,*row.values())
   if g>1:row={i:x//g for i,x in row.items()};rhs//=g
   key=tuple(sorted(row.items()))
   if key not in d or d[key]>rhs:d[key]=rhs
  first=tuple((i,1)for i in range(self.L));val=d.pop(first,None)
  if val is None:val=self.rhs[0]
  self.rows=[dict(first)]+[dict(k)for k in d];self.rhs=[val]+list(d.values())
  self.A0,self.b0,self.S0=self.sparse(self.rows,self.rhs)
  self.signature=hashlib.sha256(repr((self.desc,self.rows,self.rhs,self.bounds)).encode()).hexdigest()
 def sparse(self,rows,rhs):
  ii=[];jj=[];vv=[];S=[]
  for k,(row,b) in enumerate(zip(rows,rhs)):
   s=max(1,abs(b),*(abs(x)for x in row.values()));S.append(s)
   for j,x in row.items():ii.append(k);jj.append(j);vv.append(x/s)
  return csr_matrix((vv,(ii,jj)),shape=(len(rows),self.L)),np.array(rhs,float)/np.array(S),np.array(S)
 def ray(self,y,rows,B):
  for scale in [10**6,10**9,10**12,10**15,10**18,10**21]:
   w=[max(0,int(round(a*scale)))for a in y];s=[0]*self.L
   for i,wi in enumerate(w):
    if wi:
     for j,v in rows[i].items():s[j]+=wi*v
   extra=max(0,-min(s));w[0]+=extra
   val=sum(a*b for a,b in zip(w,B))
   if val<0:
    assert all(v+extra>=0 for v in s) and all(v>=0 for v in w)
    acc=[0]*self.L
    for wi,row in zip(w,rows):
     for j,v in row.items():acc[j]+=wi*v
    assert min(acc)>=0 and val<0
    return True
  return False
 def solve(self,seconds=15,maxnodes=10**9,checkpoint=None):
  t=time.monotonic();todo=[([],[],self.bounds)];nodes=leaves=0
  if checkpoint and os.path.exists(checkpoint):
   sig,todo,nodes,leaves=pickle.load(open(checkpoint,'rb'));assert sig==self.signature
  startnodes=nodes;cost=np.r_[np.zeros(self.L),1.]
  while todo:
   if time.monotonic()-t>seconds or nodes-startnodes>=maxnodes:
    if checkpoint:
     with open(checkpoint+'.tmp','wb')as f:pickle.dump((self.signature,todo,nodes,leaves),f)
     os.replace(checkpoint+'.tmp',checkpoint)
    return 'TIME',nodes,leaves,len(todo)
   rows,B,bd=todo.pop();nodes+=1
   if rows:
    M,b,S=self.sparse(rows,B);M=vstack([self.A0,M],format='csr');b=np.r_[self.b0,b];S=np.r_[self.S0,S]
   else:M,b,S=self.A0,self.b0,self.S0
   p=linprog(cost,A_ub=hstack([M,csr_matrix(-np.ones((len(b),1)))],format='csr'),b_ub=b,bounds=(0,None),method='highs')
   if not p.success:return 'LP_ERROR',nodes,leaves,p.message
   if p.fun>1e-10:
    if not self.ray(-p.ineqlin.marginals/S,self.rows+rows,self.rhs+B):return 'UNCERTIFIED',nodes,leaves,len(todo)
    leaves+=1;continue
   x=p.x[:-1];z=np.rint(x).astype(int);frac=max(abs(x-z));uu=self.U@x+self.U0;vv=self.V@x+self.V0;best=None
   for i,(u,v,l,h,cap) in enumerate(self.rules):
    a=max(l,min(h,floor(uu[i]+1e-8)));c=cap[a]
    if vv[i]>c+1e-7:
     lo,hi=bd[self.rg[i]]
     if a<lo or a>=hi:continue
     score=(vv[i]-c)/max(1,vv[i]);
     if best is None or score>best[0]:best=(score,i,a)
   if best is not None:
    _,i,a=best;g=self.rg[i];u,*_=self.rules[i];lo,hi=bd[g]
    for l,h in [(a+1,hi),(lo,a)]:
     newbd=bd.copy();newbd[g]=(l,h);data=[normalize(addform((-1,u)),-l),normalize(u,h)]
     for j in self.groups[g]:
      u,v,_,_,cap=self.rules[j];data.extend(normalize(row,b)for row,b in hullrows(u,v,l,h,cap))
     todo.append((rows+[row for row,b in data],B+[b for row,b in data],newbd))
   else:
    if frac<1e-7:
     if not all(sum(int(z[j])*v for j,v in row.items())<=b for row,b in zip(self.rows+rows,self.rhs+B)):return 'AMBIGUOUS',nodes,leaves,0
     return 'INTEGER_SURVIVOR',nodes,leaves,[(d,int(k))for d,k in zip(self.desc,z)if k]
    j=int(np.argmax(abs(x-z)));v=floor(x[j]);todo.append((rows+[{j:-1}],B+[-v-1],bd));todo.append((rows+[{j:1}],B+[v],bd))
  assert nodes==2*leaves-1
  if checkpoint and os.path.exists(checkpoint):os.remove(checkpoint)
  return 'PASS',nodes,leaves,0

def run(z):
 r,q,a,b,mode,seconds,dir=z
 m=Fast(r,q,a,b,mode);path=f'{dir}/state-{r}-{q}-{a}-{b}-{mode}.pkl';st=m.solve(seconds,checkpoint=path);return (r,q,a,b,mode,*st[:3],st[3])

if __name__=='__main__':
 import argparse,json
 p=argparse.ArgumentParser();p.add_argument('r',type=int);p.add_argument('q',type=int);p.add_argument('--a',type=int,nargs='*');p.add_argument('--b',type=int,nargs='*');p.add_argument('--seconds',type=int,default=10);p.add_argument('--jobs',type=int,default=4);p.add_argument('--mode',type=int,default=4);p.add_argument('--dir',default='one-exception-fast');args=p.parse_args();os.makedirs(args.dir,exist_ok=True)
 log=f'{args.dir}/results.jsonl';done=set()
 if os.path.exists(log):
  for line in open(log):
   z=json.loads(line)
   if z[5] in ('PASS','INTEGER_SURVIVOR'):done.add(tuple(z[:5]))
 jobs=[(args.r,args.q,a,b,args.mode,args.seconds,args.dir)for b in (args.b if args.b is not None else range(args.q))for a in (args.a if args.a is not None else range(args.r))if (args.r,args.q,a,b,args.mode)not in done]
 with Pool(args.jobs)as pool,open(log,'a')as f:
  for z in pool.imap_unordered(run,jobs):
   print(z[:8],flush=True);f.write(json.dumps(z)+'\n');f.flush()
