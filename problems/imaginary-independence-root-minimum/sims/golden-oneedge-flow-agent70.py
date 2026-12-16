#!/usr/bin/env python3
from itertools import product, combinations
from math import comb, prod
from collections import defaultdict
import json,sys,time

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def mult(a,b):
 c=[0]*7
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 for i in range(6,3,-1):
  c[i-4]-=c[i];c[i-2]-=3*c[i]
 return tuple(c[:4])
X=[(1,0,0,0)];Y=X[:]
for k in range(40):
 X.append(mult(X[-1],(0,1,0,0)));Y.append(mult(Y[-1],(1,1,0,0)))

def residue(j,w):
 a,b,c,d=w
 z=[mult(X[6-j],Y[sum(w)]),mult(X[7-j],Y[a+b]),mult(X[7-j],Y[a+c])]
 return tuple(C(6,j)*sum(q) for q in zip(*z))

class Model:
 def __init__(self):self.groups=[];self.ng=0;self.inds={};self.rows=[];self.rhs=[];self.tags=[];self.n=0
 def group(self,tag,keys):
  keys=list(keys);assert keys
  off=self.n;self.n+=len(keys); self.groups.append((tag,off,self.n)); self.inds[tag]={k:off+i for i,k in enumerate(keys)}
  return self.inds[tag]
 def row(self,row,rhs=0,tag=None):
  row={i:v for i,v in row.items() if v}
  if row:self.rows.append(row);self.rhs.append(rhs);self.tags.append(tag)
  elif rhs<0: raise ValueError('empty contradiction')
 def eq(self,row,rhs=0,tag=None):self.row(row,rhs,tag);self.row({i:-v for i,v in row.items()},-rhs,tag)
 def exact(self,y):
  v=[0]*self.n; b=0
  for i,t in y:
   assert t<0
   b+=t*self.rhs[i]
   for c,w in self.rows[i].items():v[c]+=t*w
  return b-sum(max(v[a:b]) for _,a,b in self.groups)

def build_base(T,d):
 N=sum(T);W=list(product(*(range(t+1) for t in T)));m=6
 assert len(T)==len(d)==4 and 17<=N<=36 and T[1]<=T[2] and T[0]+T[2]<=N-2
 assert d[0]==0 and all(0<=a<=b for a,b in zip(d,T))
 V={j:([T] if j==6 else [w for w in W if (j>0 or w==d) and sum(w)<=N-7+j and w[0]+max(w[1:3])<=N-8+j and all(x>=y for x,y in zip(w,d))]) for j in range(7)}
 M=Model(); p={j:M.group(('p',j),V[j]) for j in range(7)}
 for k in range(4):M.eq({p[j][w]:residue(j,w)[k] for j in V for w in V[j]},tag=('root',k))
 M.row({p[5][w]:-6*sum(w) for w in V[5]},86-8*N+2*T[0]+T[1]+T[2],tag=('cross',))
 S=tuple(t-e for t,e in zip(T,d));qs=[q for q in product(*(range(s+1) for s in S)) if sum(q)]
 for q in qs:
  cs={w:prod(C(a-b,c) for a,b,c in zip(w,d,q)) for w in W if all(a>=b for a,b in zip(w,d))}
  for u in range(1,7):M.row({p[j][w]:-(-1)**(u-j)*C(u,j)*cs[w] for j in range(u+1) for w in V[j] if cs[w]},tag=('mixed',q,u))
 # all orthants, all projected thresholds
 active=[i for i,t in enumerate(S) if t];projs=[z for k in range(1,len(active)+1) for z in combinations(active,k)]
 for j in range(6):
  for q in qs:
   wmin=tuple(a+b for a,b in zip(q,d));row={p[j][w]:1 for w in V[j] if all(a>=b for a,b in zip(w,wmin))};row.update({p[j+1][w]:-1 for w in V[j+1] if all(a>=b for a,b in zip(w,wmin))});M.row(row,tag=('orth',j,q))
 for z in projs:
  def wgt(w):return sum(w[i] for i in z)
  total=wgt(T);emp=wgt(d)
  for j in range(6):
   for k in range(j+1,6):
    a=6-j;b=6-k
    for t in range(1,total-emp+1):
     row={p[j][w]:max(0,b*(total-wgt(w))-a*t) for w in V[j]};row.update({p[k][w]:-a*max(0,total-wgt(w)-t) for w in V[k]});M.row(row,tag=('jensen',z,j,k,t))
  for j in range(6):
   for t in range(emp+1,total+1):
    row={p[j][w]:1 for w in V[j] if wgt(w)>=t};row.update({p[j+1][w]:-1 for w in V[j+1] if wgt(w)>=t});M.row(row,tag=('sum',z,j,t))
  for j in range(1,6):
   for k in range(j,6):
    if j+k<6:continue
    l=j+k-6
    for s in range(emp+1,max(map(wgt,V[j]))+1):
     for t in range(max(emp+1,total+emp+1-s),max(map(wgt,V[k]))+1):
      row=defaultdict(int)
      for w in V[j]:
       if wgt(w)>=s:row[p[j][w]]+=1
      for w in V[k]:
       if wgt(w)>=t:row[p[k][w]]+=1
      for w in V[l]:
       if wgt(w)>=s+t-total:row[p[l][w]]-=1
      M.row(row,1,tag=('overlap',z,j,k,s,t))
 return M,V

from collections import Counter

def matrix(M):
 import numpy as np
 from scipy.sparse import coo_matrix
 rr=[];cc=[];dd=[]
 for k,row in enumerate(M.rows):
  for i,v in row.items():rr.append(k);cc.append(i);dd.append(v)
 A=coo_matrix((dd,(rr,cc)),shape=(len(M.rows),M.n)).tocsr()
 rr=[];cc=[]
 for k,(_,a,b) in enumerate(M.groups):rr.extend([k]*(b-a));cc.extend(range(a,b))
 E=coo_matrix((np.ones(len(cc)),(rr,cc)),shape=(len(M.groups),M.n)).tocsr()
 return A,E
def parts(n,lo=1):
 if n==0:yield ()
 else:
  for x in range(lo,n+1):
   for q in parts(n-x,x):yield (x,)+q

def addpart(M,V,T,d,L):
 S=tuple(t-e for t,e in zip(T,d));l=sum(L);grid=list(product(*(range(s+1) for s in S)))
 Z={r:[tuple(x-y for x,y in zip(w,d)) for w in V[r]] for r in set(L+(l,))}
 zero=(0,)*len(S);p={r:M.inds['p',r] for r in set(L+(l,))}
 # Each group transitions from a partial sum to the next by a block count.
 # Only sums reachable from prior groups are included; do not constrain block
 # order beyond its ranks. Capacity upper bound componentwise.
 prev={zero};inprev={};outprev=None
 for h,r in enumerate(L):
  # First block uses rank marginal directly, saving a group and two row sets.
  if h==0:
   prev=set(Z[r]);inprev={s:{p[r][w]:1} for s,w in zip(Z[r],V[r])};continue
  keys=[]
  for a in sorted(prev):
   for b in Z[r]:
    c=tuple(x+y for x,y in zip(a,b))
    if all(x<=y for x,y in zip(c,S)):keys.append((a,b,c))
  g=M.group(('flowpart',L,h),keys)
  take=defaultdict(dict);give=defaultdict(dict);marg=defaultdict(dict)
  for (a,b,c),i in g.items():take[a][i]=1;give[c][i]=1;marg[b][i]=1
  for a in sorted(prev):
   row=take[a];row.update({i:-v for i,v in inprev[a].items()});M.eq(row,tag=('psum',L,h,a))
  for b,w in zip(Z[r],V[r]):
   row=marg[b];row[p[r][w]]=-1;M.eq(row,tag=('pblock',L,h,b))
  prev=set(give);inprev=give
 # final partial sum <= union. For l=6 the union is fixed S and already
 # enforced; no transport is needed. Otherwise construct unit-increment DAG.
 if l==6:return
 # one probability group per level, slack represents no path crossing level.
 up={};down=defaultdict(dict);inc=defaultdict(dict)
 for h in range(sum(S)):
  keys=[(a,i) for a in grid if sum(a)==h for i,s in enumerate(S) if a[i]<s]
  if not keys:continue
  g=M.group(('transport',L,h),[None]+keys)
  for (a,i),v in ((k,v) for k,v in g.items() if k is not None):
   c=tuple(x+(j==i) for j,x in enumerate(a));down[a][v]=1;inc[c][v]=1
 sink={s:{p[l][w]:1} for s,w in zip(Z[l],V[l])}
 for a in grid:
  row=dict(inc[a]);row.update(inprev.get(a,{}));row.update({i:-v for i,v in down[a].items()});row.update({i:-v for i,v in sink.get(a,{}).items()});M.eq(row,tag=('transport-law',L,a))

def make(T,d,level=1):
 M,V=build_base(T,d)
 if level==0:return M,V
 Ls=[L for n in range(2,7) for L in parts(n) if len(L)>=2 and (len(L)<=2 or level>=2)]
 # prioritize full partitions and 2-blocks; level3 only full partitions,
 # level4 full partitions plus two-blocks, level5 3+ block partitions only.
 if level==3:Ls=[L for L in Ls if sum(L)==6]
 if level==4:Ls=[L for L in Ls if len(L)==2 or sum(L)==6]
 if level==5:Ls=[L for L in Ls if sum(L)==6 and len(L)>=3]
 for L in Ls:addpart(M,V,T,d,L)
 return M,V

def fastsolve(M,seconds=180,method='highs-ipm',full_slack=False,degree=100):
 import numpy as np
 from scipy.sparse import hstack,vstack,csr_matrix
 from scipy.optimize import linprog
 A,E=matrix(M);b=np.array(M.rhs,dtype=float);sc=np.maximum(1,np.maximum(np.asarray(abs(A).max(axis=1).toarray()).ravel(),abs(b)))
 A=A.multiply((1/sc)[:,None]).tocsr();b=b/sc
 # Keep exact equalities as one row; root and cross get objective slack only.
 ie=[];iu=[];s=[];i=0
 while i<len(M.rows):
  tag=M.tags[i];isroot=tag[0] in ('root','cross')
  if tag[0]=='mixed' and sum(tag[1])>degree:i+=1;continue
  if not isroot and i+1<len(M.rows) and tag==M.tags[i+1] and M.rhs[i]==-M.rhs[i+1] and M.rows[i]=={j:-v for j,v in M.rows[i+1].items()}:
   ie.append(i);i+=2;continue
  iu.append(i);s.append(-1. if full_slack or isroot else 0.);i+=1
 B=hstack([A[iu],csr_matrix(np.array(s)[:,None])]).tocsr();F=vstack([E,A[ie]]).tocsr();F=hstack([F,csr_matrix((F.shape[0],1))]).tocsr();f=np.r_[np.ones(E.shape[0]),b[ie]]
 c=np.r_[np.zeros(M.n),1.]
 r=linprog(c,A_ub=B,b_ub=b[iu],A_eq=F,b_eq=f,bounds=(0,None),method=method,options={'time_limit':seconds,'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8,'ipm_optimality_tolerance':1e-9})
 if r.status!=0:return None,('STATUS',r.status,r.message)
 if r.fun<=1e-10:return None,('FEAS',r.fun,r.x[:M.n])
 # Multipliers are converted to original two inequality rows, even for equalities.
 dy=np.zeros(len(M.rows));dy[iu]=r.ineqlin.marginals/sc[iu]
 for i,v in zip(ie,r.eqlin.marginals[E.shape[0]:]/sc[ie]):
  if v<0:dy[i]=v
  else:dy[i+1]=-v
 for scale in [10**6,10**8,10**10,10**12,10**14,10**16]:
  y=[(i,int(round(t*scale))) for i,t in enumerate(dy) if int(round(t*scale))<0];gap=M.exact(y)
  if gap>0:return y,('EXCLUDED',gap,scale,r.fun)
 return None,('DUAL_FAIL',r.fun)

def support_max(T,d,V,L,pots):
 """Max-plus convolution for a complete normalized partition group.
 A block's nonempty-support count is w-d; total must be <= union-d.
 All integers, no optimization solver, no rounding."""
 S=tuple(t-e for t,e in zip(T,d));zero=(0,)*len(S);D={zero:0}
 for h,r in enumerate(L):
  vals=[(tuple(x-e for x,e in zip(w,d)),p) for w,p in zip(V[r],pots[h])]
  nxt={}
  for a,v in D.items():
   for b,p in vals:
    c=tuple(x+y for x,y in zip(a,b))
    if all(x<=y for x,y in zip(c,S)):
     z=v+p
     if c not in nxt or z>nxt[c]:nxt[c]=z
  D=nxt
  assert D
 # Suffix maxima for union potential on the rectangular lattice.
 U={tuple(x-e for x,e in zip(w,d)):p for w,p in zip(V[sum(L)],pots[-1])}
 W=list(product(*(range(s+1) for s in S)));assert U
 for ax,s in enumerate(S):
  for a in reversed(W):
   if a[ax]==s:continue
   b=a[:ax]+(a[ax]+1,)+a[ax+1:]
   if b in U and (a not in U or U[b]>U[a]):U[a]=U[b]
 return max(v+U[a] for a,v in D.items() if a in U)

def evaluate(c,M=None,V=None,detail=False):
 T=tuple(c['T']);d=tuple(c['d'])
 if M is None:M,V=build_base(T,d)
 assert len(T)==len(d)==4 and all(isinstance(t,int) and t>=0 for t in T+d)
 y=c['base'];assert all(isinstance(i,int) and 0<=i<len(M.rows) and isinstance(v,int) and v<0 for i,v in y)
 assert len({i for i,v in y})==len(y)
 scores=[0]*M.n;b=0
 for i,v in y:
  b+=v*M.rhs[i]
  for j,w in M.rows[i].items():scores[j]+=v*w
 groupmax=[];seen=set()
 for g in c['groups']:
  L=tuple(g['L']);l=sum(L);assert L==tuple(sorted(L)) and len(L)>=2 and 2<=l<=6 and all(isinstance(r,int) and r>=1 for r in L) and L not in seen;seen.add(L)
  ranks=L+(l,);assert len(ranks)==len(g['pot'])
  pots=[]
  for r,q in zip(ranks,g['pot']):
   p=[0]*len(V[r]);assert len({i for i,v in q})==len(q)
   for i,v in q:
    assert isinstance(i,int) and 0<=i<len(p) and isinstance(v,int) and v!=0;p[i]=v
   pots.append(p)
   for i,v in enumerate(p):scores[M.inds['p',r][V[r][i]]]-=v
  groupmax.append(support_max(T,d,V,L,pots))
 gap=b-sum(max(scores[a:z]) for _,a,z in M.groups)-sum(groupmax)
 if detail:return gap,groupmax,scores
 return gap

def check(data):
 checked=set()
 for c in data:
  T=tuple(c['T']);d=tuple(c['d']);assert (T,d) not in checked
  gap=evaluate(c);assert isinstance(c['gap'],int) and gap==c['gap'] and gap>0
  checked.add((T,d));print('PASS',T,d,len(c['base']),len(c['groups']),gap,flush=True)
 for T in sorted({T for T,d in checked}):
  N=sum(T);D={(0,b,c,d) for b,c,d in product(*(range(t+1) for t in T[1:])) if b+c+d<=N-7 and max(b,c)<=N-8}
  found={d for t,d in checked if t==T};print('CAPACITY',T,len(found),len(D),'COMPLETE' if found==D else 'PARTIAL',flush=True)
 return checked

def project(c):
 T=tuple(c['T']);d=tuple(c['d']);M,V=make(T,d,c['level']);B,W=build_base(T,d);assert W==V and M.rows[:len(B.rows)]==B.rows
 y=c['y'];assert M.exact(y)==c['gap']>0
 base=[(i,v) for i,v in y if i<len(B.rows)]
 G=defaultdict(dict)
 for i,v in y:
  if i<len(B.rows):continue
  tag=M.tags[i];typ,L,*rest=tag
  if typ=='psum' and rest[0]==1:h=0;r=L[0];w=tuple(a+e for a,e in zip(rest[1],d))
  elif typ=='pblock':h=rest[0];r=L[h];w=tuple(a+e for a,e in zip(rest[1],d))
  elif typ=='transport-law':
   h=len(L);r=sum(L);w=tuple(a+e for a,e in zip(rest[0],d))
   if w not in M.inds['p',r]:continue
  else:continue
  idx=M.inds['p',r][w];coef=M.rows[i].get(idx,0)
  assert abs(coef)==1
  pos=V[r].index(w);g=G[L];g[h,pos]=g.get((h,pos),0)-v*coef
 groups=[]
 for L,g in sorted(G.items()):
  ps=[]
  for h,r in enumerate(L+(sum(L),)):
   p=[g.get((h,i),0) for i in range(len(V[r]))];shift=Counter(p).most_common(1)[0][0];p=[v-shift for v in p];ps.append([(i,v) for i,v in enumerate(p) if v])
  if any(ps):groups.append(dict(L=L,pot=ps))
 z=dict(T=T,d=d,base=base,groups=groups,gap=0);z['gap']=evaluate(z,B,V);assert z['gap']>=c['gap']>0
 print('PROJECT',T,d,c['gap'],z['gap'],len(y),'->',len(base)+sum(len(q) for g in groups for q in g['pot']),flush=True)
 return z


def empty_vectors(T):
 N=sum(T)
 return [(0,b,c,h) for b,c,h in product(*(range(t+1) for t in T[1:])) if b+c+h<=N-7 and max(b,c)<=N-8]

def solve_case(T,d,seconds=300,level=1,degree=100):
 M,V=make(T,d,level);y,r=fastsolve(M,seconds,'highs-ipm',False,degree)
 if y is None:return None,r[:2]
 z=project(dict(T=T,d=d,level=level,y=y,gap=r[1]));assert evaluate(z)==z['gap']>0
 return z,r[:4]

def main():
 import argparse,lzma
 from pathlib import Path
 a=argparse.ArgumentParser();sub=a.add_subparsers(dest='cmd',required=True)
 q=sub.add_parser('verify');q.add_argument('file')
 q=sub.add_parser('generate');q.add_argument('T',nargs=4,type=int);q.add_argument('--seconds',type=int,default=300);q.add_argument('--out',required=True);q.add_argument('--level',type=int,default=1);q.add_argument('--degree',type=int,default=100);q.add_argument('--jobs',type=int,default=1);q.add_argument('--d',nargs=4,type=int)
 o=a.parse_args()
 if o.cmd=='verify':
  b=Path(o.file).read_bytes();data=json.loads(lzma.decompress(b) if o.file.endswith('.xz') else b);check(data);return
 T=tuple(o.T);ds=[tuple(o.d)] if o.d is not None else empty_vectors(T)
 from concurrent.futures import ProcessPoolExecutor,as_completed
 data=[];failed=[]
 with ProcessPoolExecutor(max_workers=o.jobs) as pool:
  tasks={pool.submit(solve_case,T,d,o.seconds,o.level,o.degree):d for d in ds}
  for fut in as_completed(tasks):
   d=tasks[fut]
   try:z,r=fut.result()
   except Exception as e:z=None;r=('ERROR',str(e))
   print('CASE',T,d,r,flush=True)
   if z is None:failed.append(d)
   else:data.append(z)
   data.sort(key=lambda z:tuple(z['d']));b=json.dumps(data,separators=(',',':')).encode();Path(o.out).write_bytes(lzma.compress(b) if o.out.endswith('.xz') else b)
 check(data)
 print('COMPLETE',T,len(data),len(ds),'FAILED',failed,flush=True)
 if failed:raise SystemExit(1)

if __name__=='__main__':main()
