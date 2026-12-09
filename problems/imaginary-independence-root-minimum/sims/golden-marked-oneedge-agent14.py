#!/usr/bin/env python3
"""Conditional two marked outside supports for one-edge eight-covers.
Exact integer certificate replay independent of SciPy. See accompanying theorem.
"""
from itertools import product, combinations
from math import comb,prod
from collections import defaultdict
import json,sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def mulx(v):a,b,c,d=v;return (-d,a,b-3*d,c)
def plus(v,w):return tuple(a+b for a,b in zip(v,w))
P=[];v=(1,0,0,0)
for i in range(9):
 row=[];w=v
 for j in range(19):row.append(w);w=plus(w,mulx(w))
 P.append(row);v=mulx(v)

def patterns():
 for a in range(7):
  for b in range(7-a):
   for c in range(b,7-a-b):
    yield (a,b,c,6-a-b-c)

def sub(u,t):return all(a<=b for a,b in zip(u,t))
def diff(u,v):return tuple(a-b for a,b in zip(u,v))
def add(u,v):return tuple(a+b for a,b in zip(u,v))
def parts(t):return list(product(*(range(a+1) for a in t)))
def mult(t,u):return prod(C(a,b) for a,b in zip(t,u))

class Model:
 def __init__(self):self.groups=[];self.rows=[];self.rhs=[];self.tags=[];self.n=0;self.inds={}
 def group(self,u,states):
  a=self.n;self.n+=len(states);self.groups.append((u,a,self.n));self.inds[u]={s:a+i for i,s in enumerate(states)};return self.inds[u]
 def row(self,row,rhs=0,tag=None):
  row={i:v for i,v in row.items() if v}
  if row:self.rows.append(row);self.rhs.append(rhs);self.tags.append(tag)
  elif rhs<0:raise ValueError(('empty contradiction',tag))
 def eq(self,row,rhs=0,tag=None):self.row(row,rhs,tag);self.row({i:-v for i,v in row.items()},-rhs,tag)
 def exact(self,y):
  v=[0]*self.n;b=0;seen=set()
  for i,t in y:
   assert isinstance(i,int) and 0<=i<len(self.rows) and i not in seen and isinstance(t,int) and t<0;seen.add(i);b+=t*self.rhs[i]
   for c,w in self.rows[i].items():v[c]+=t*w
  return b-sum(max(v[a:b]) for _,a,b in self.groups)

def allpartitions(t):
 labels=[i for i,k in enumerate(t) for _ in range(k)]
 ans=set()
 def rec(i,blocks):
  if i==6:
   if len(blocks)>1:ans.add(tuple(sorted(tuple(b) for b in blocks)))
   return
  k=labels[i]
  for b in blocks:
   b[k]+=1;rec(i+1,blocks);b[k]-=1
  b=[0]*4;b[k]=1;rec(i+1,blocks+[b])
 rec(0,[])
 return sorted(ans)

def add_partition(M,V,T,t,h,L):
 assert h>=0
 cap=(T[0],T[3]-h);z=(0,0);H=(0,h);u=tuple(sum(v[i] for v in L) for i in range(4))
 prev={diff(s,H):{M.inds[L[0]][s]:1} for s in V[L[0]]}
 for k,r in enumerate(L[1:],1):
  Z=[diff(s,H) for s in V[r]];keys=[]
  for a in sorted(prev):
   for b in Z:
    c=add(a,b)
    if sub(c,cap):keys.append((a,b,c))
  if not keys:raise ValueError(('partition empty',L))
  g=M.group(('part',L,k),keys);take=defaultdict(dict);give=defaultdict(dict);marg=defaultdict(dict)
  for (a,b,c),i in g.items():take[a][i]=1;give[c][i]=1;marg[b][i]=1
  for a in sorted(prev):
   row=take[a];row.update({i:-v for i,v in prev[a].items()});M.eq(row,tag=('psum',L,k,a))
  for b,s in zip(Z,V[r]):
   row=marg[b];row[M.inds[r][s]]=-1;M.eq(row,tag=('pblock',L,k,b))
  prev=give
 if u==t:return
 Z=[diff(s,H) for s in V[u]];keys=[(a,b) for a in sorted(prev) for b in Z if sub(a,b)]
 if not keys:raise ValueError(('union empty',L))
 g=M.group(('union',L),keys);take=defaultdict(dict);give=defaultdict(dict)
 for (a,b),i in g.items():take[a][i]=1;give[b][i]=1
 for a in sorted(prev):
  row=take[a];row.update({i:-v for i,v in prev[a].items()});M.eq(row,tag=('usum',L,a))
 for b,s in zip(Z,V[u]):
  row=give[b];row[M.inds[u][s]]=-1;M.eq(row,tag=('umarg',L,b))

def build(T,t,h=-1,level=0):
 A,B,Cc,D=T;N=sum(T);assert B==Cc==1 and N in (17,18);assert t in list(patterns());assert h==-1 or 0<=h<=D
 U=parts(t);z=(0,)*4;M=Model();bcs={u:(int(u[1]==t[1] and u[3]==t[3]),int(u[2]==t[2] and u[3]==t[3])) for u in U}
 V={};p={}
 for u in U:
  b,c=bcs[u];j=sum(u);S=[]
  for a,d in product(range(A+1),range(D+1)):
   if h>=0 and d<h:continue
   if u==z and (a or (h>=0 and d!=h)):continue
   if u==t and (a!=A or d!=D):continue
   if u!=t and a+b+c+d>N-7+j:continue
   if a+max(b,c)>N-8+j:continue
   S.append((a,d))
  if not S:return None,('no state',u)
  V[u]=S;p[u]=M.group(u,S)
 for k in range(4):
  row={}
  for u in U:
   b,c=bcs[u];j=sum(u);mul=mult(t,u)
   for a,d in V[u]:row[p[u][a,d]]=mul*(P[6-j][a+b+c+d][k]+P[7-j][a+b][k]+P[7-j][a+c][k])
  M.eq(row,tag=('root',k))
 row={}
 for u in U:
  if sum(u)==5:
   b,c=bcs[u]
   for a,d in V[u]:row[p[u][a,d]]=-mult(t,u)*(a+b+c+d)
 M.row(row,86-6*N-B-Cc-2*D,tag=('cross',))
 for i,j in product(range(A+1),range(D+1)):
  if i+j==0:continue
  val={s:C(s[0],i)*C(s[1],j) for s in product(range(A+1),range(D+1))}
  for u in U:
   if u==z:continue
   row={}
   for v in U:
    if not sub(v,u):continue
    w=-(-1)**(sum(u)-sum(v))*mult(u,v)
    for s in V[v]:
     q=val[s]*w
     if q:row[p[v][s]]=q
   M.row(row,tag=('moment',i,j,u))
 projections=[(1,0),(0,1),(1,1)]
 for u in U:
  for ax in range(4):
   if u[ax]==t[ax]:continue
   v=u[:ax]+(u[ax]+1,)+u[ax+1:]
   for i,j in product(range(A+1),range(D+1)):
    if not i+j:continue
    row={p[u][s]:1 for s in V[u] if s[0]>=i and s[1]>=j};row.update({p[v][s]:-1 for s in V[v] if s[0]>=i and s[1]>=j});M.row(row,tag=('orth',u,v,i,j))
   for w in projections:
    q=lambda s:sum(a*b for a,b in zip(w,s));total=q((A,D));a=t[ax]-u[ax];b=a-1
    for k in range(1,total+1):
     row={p[u][s]:max(0,b*(total-q(s))-a*k) for s in V[u]};row.update({p[v][s]:-a*max(0,total-q(s)-k) for s in V[v]});M.row(row,tag=('jensen',u,v,w,k))
     if w==(1,1):
      row={p[u][s]:1 for s in V[u] if q(s)>=k};row.update({p[v][s]:-1 for s in V[v] if q(s)>=k});M.row(row,tag=('sum',u,v,k))
 if level>=1:
  for ui,u in enumerate(U):
   if u in (z,t):continue
   for v in U[ui:]:
    if v in (z,t):continue
    uv=add(u,v)
    if not sub(t,uv):continue
    w=diff(uv,t)
    for q in projections:
     f=lambda s:sum(a*b for a,b in zip(q,s));total=f((A,D))
     for i in range(1,max(map(f,V[u]))+1):
      for j in range(max(1,total+1-i),max(map(f,V[v]))+1):
       row=defaultdict(int)
       for s in V[u]:
        if f(s)>=i:row[p[u][s]]+=1
       for s in V[v]:
        if f(s)>=j:row[p[v][s]]+=1
       for s in V[w]:
        if f(s)>=i+j-total:row[p[w][s]]-=1
       M.row(row,1,tag=('overlap',u,v,w,q,i,j))
 if level>=1:
  for ui,u in enumerate(U):
   if u in (z,t):continue
   for v in U[ui:]:
    if v in (z,t):continue
    w=add(u,v)
    if not sub(w,t):continue
    for q in projections:
     if h<0 and q[1]:continue
     f=lambda s:sum(a*b for a,b in zip(q,s));emp=h*q[1];total=f((A,D))
     for i in range(emp+1,max(map(f,V[u]))+1):
      for j in range(emp+1,max(map(f,V[v]))+1):
       row=defaultdict(int)
       for s in V[u]:
        if f(s)>=i:row[p[u][s]]+=1
       for s in V[v]:
        if f(s)>=j:row[p[v][s]]+=1
       for s in V[w]:
        if f(s)>=i+j-emp:row[p[w][s]]-=1
       M.row(row,1,tag=('disjoint',u,v,w,q,i,j))
 if level>=2:
  assert h>=0
  Ls=[L for L in allpartitions(t) if level>=3 or len(L)<=3 or len(L)==6]
  if level>=3:
   Ls+= [(u,v) for ui,u in enumerate(U) if u not in (z,t) for v in U[ui:] if v not in (z,t) and sub(add(u,v),t) and add(u,v)!=t]
  for L in Ls:add_partition(M,V,T,t,h,L)
 return M,V

def solve(M,seconds=15,return_x=False):
 import numpy as np
 from scipy.sparse import coo_matrix,hstack,vstack,csr_matrix
 from scipy.optimize import linprog
 rr=[];cc=[];dd=[]
 for k,row in enumerate(M.rows):
  for i,v in row.items():rr.append(k);cc.append(i);dd.append(v)
 A=coo_matrix((dd,(rr,cc)),shape=(len(M.rows),M.n)).tocsr();b=np.array(M.rhs,dtype=float)
 sc=np.maximum(1,np.maximum(np.asarray(abs(A).max(axis=1).toarray()).ravel(),abs(b)))
 A=A.multiply((1/sc)[:,None]).tocsr();b=b/sc
 ie=[];iu=[];slack=[];i=0
 while i<len(M.rows):
  tag=M.tags[i];root=tag[0] in ('root','cross','branch')
  if not root and i+1<len(M.rows) and tag==M.tags[i+1] and M.rhs[i]==-M.rhs[i+1] and M.rows[i]=={j:-v for j,v in M.rows[i+1].items()}:
   ie.append(i);i+=2;continue
  iu.append(i);slack.append(-1. if root else 0.);i+=1
 F=hstack([A[iu],csr_matrix(np.array(slack)[:,None])]).tocsr()
 rr=[];cc=[]
 for k,(_,a,b0) in enumerate(M.groups):rr.extend([k]*(b0-a));cc.extend(range(a,b0))
 E=coo_matrix((np.ones(len(cc)),(rr,cc)),shape=(len(M.groups),M.n)).tocsr()
 H=vstack([E,A[ie]]).tocsr();H=hstack([H,csr_matrix((H.shape[0],1))]).tocsr()
 c=np.r_[np.zeros(M.n),1.]
 r=linprog(c,A_ub=F,b_ub=b[iu],A_eq=H,b_eq=np.r_[np.ones(E.shape[0]),b[ie]],bounds=(0,None),method='highs-ipm',options={'time_limit':seconds,'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8,'ipm_optimality_tolerance':1e-9})
 if r.status!=0:return None,('status',r.status)
 if r.fun<=1e-10:return None,('feasible',r.fun,r.x[:M.n]) if return_x else ('feasible',r.fun)
 dy=np.zeros(len(M.rows));dy[iu]=r.ineqlin.marginals/sc[iu]
 for i,v in zip(ie,r.eqlin.marginals[E.shape[0]:]/sc[ie]):
  if v<0:dy[i]=v
  else:dy[i+1]=-v
 for scale in [10**6,10**8,10**10,10**12,10**14,10**16]:
  y=[(i,int(round(t*scale))) for i,t in enumerate(dy) if int(round(t*scale))<0];gap=M.exact(y)
  if gap>0:return y,('excluded',gap,scale,r.fun)
 return None,('dual_fail',r.fun)

def case(T,t,h=-1,level=0,seconds=12):
 M,V=build(T,t,h,level)
 if M is None:return {'T':T,'t':t,'h':h,'level':level,'empty':V[1]},('empty',V)
 y,r=solve(M,seconds)
 if y is None:return None,r
 return {'T':T,'t':t,'h':h,'level':level,'y':y,'gap':r[1]},r

def verify(data):
 seen=set()
 for d in data:
  T=tuple(d['T']);t=tuple(d['t']);h=d['h'];key=T,t,h
  assert key not in seen;seen.add(key)
  M,V=build(T,t,h,d['level'])
  if 'empty' in d:assert M is None and tuple(d['empty'])==V[1]
  else:assert M is not None and M.exact(d['y'])==d['gap']>0
 for T in sorted({k[0] for k in seen}):
  done=[t for t in patterns() if (T,t,-1) in seen or all((T,t,h) in seen for h in range(T[3]+1))]
  print('CAPACITY',T,'patterns',len(done),'of',len(list(patterns())))
 print('PASS',len(seen),'exact cases')

def main():
 import argparse,time
 from pathlib import Path
 from concurrent.futures import ProcessPoolExecutor,as_completed
 p=argparse.ArgumentParser();p.add_argument('T',nargs='*',type=int);p.add_argument('--verify');p.add_argument('--level',type=int,default=0);p.add_argument('--out',default='marked.json');p.add_argument('--seconds',type=int,default=10);p.add_argument('--jobs',type=int,default=3);p.add_argument('--h',type=int,default=-1);p.add_argument('--t',nargs=4,type=int);p.add_argument('--resume',action='store_true');p.add_argument('--limit',type=int,default=1000);p.add_argument('--offset',type=int,default=0);a=p.parse_args()
 if a.verify:verify(json.loads(Path(a.verify).read_text()));return
 T=tuple(a.T);ts=[tuple(a.t)] if a.t else list(patterns());data=[]
 if a.resume and Path(a.out).exists():data=json.loads(Path(a.out).read_text())
 seen={(tuple(c['T']),tuple(c['t']),c['h']) for c in data};todo=[t for t in ts[a.offset:] if (T,t,a.h) not in seen][:a.limit];st=time.monotonic()
 with ProcessPoolExecutor(max_workers=a.jobs) as pool:
  fs={pool.submit(case,T,t,a.h,a.level,a.seconds):t for t in todo}
  for f in as_completed(fs):
   t=fs[f]
   try:d,r=f.result()
   except Exception as e:d=None;r=('error',str(e))
   if d is not None:data.append(d);Path(a.out).write_text(json.dumps(data,separators=(',',':')))
   print(t,a.h,r,'elapsed',round(time.monotonic()-st,2),flush=True)
 verify(data)
if __name__=='__main__':main()
