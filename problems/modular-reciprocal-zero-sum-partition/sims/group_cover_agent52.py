"""Grouped exact certificates for the saving-31 frontier of MO515850.
Run from the directory containing exact scan.cpp output short.txt, seven-all.txt.
All weights proposed by LP are checked with integer arithmetic; no solver
infeasibility or floating-point objective is used as a proof step.
"""
from collections import Counter
from functools import lru_cache
from pathlib import Path
import sys,time,json,warnings
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix,hstack,vstack
warnings.filterwarnings('ignore',message='Unrecognized options detected')
N=629;M=10567**3;BASE=3697;D=10**6
inv=[pow(x,-1,M) for x in range(BASE,BASE+N)]
def read(p):
 E=[]
 for l in Path(p).read_text().splitlines():
  k,*a=map(int,l.split()); e=tuple(x-BASE for x in a)
  assert len(e)==k and e==tuple(sorted(set(e))) and all(0<=x<N for x in e)
  assert sum(inv[x] for x in e)%M==0;E.append(e)
 return E
S=read('short.txt');E=read('seven-all.txt')
assert len(S)==len(set(S))==77 and Counter(map(len,S))=={5:1,6:76}
assert len(E)==len(set(E))==6304 and all(len(e)==7 for e in E);assert sum(inv)%M==0
SM=[sum(1<<v for v in e) for e in S];EM=[sum(1<<v for v in e) for e in E];W=[7-len(e) for e in S];n=len(S);F=(1<<n)-1
G=[sum(1<<j for j,f in enumerate(SM) if i!=j and e&f) for i,e in enumerate(SM)]
EA=np.array(E,dtype=np.int32);V=[sum(1<<i for i,e in enumerate(E) if v in e) for v in range(N)]
SC=[0]*n
for i,e in enumerate(S):
 for v in e:SC[i]|=V[v]
FULL=(1<<len(E))-1
def bits(mask):
 while mask:
  q=mask&-mask;yield q.bit_length()-1;mask^=q
@lru_cache(None)
def poly(mask):
 if not mask:return (1,)
 q=mask&-mask;C=q;todo=q
 while todo:
  q=todo&-todo;todo^=q;new=G[q.bit_length()-1]&mask&~C;C|=new;todo|=new
 if C!=mask:
  a,b=poly(C),poly(mask^C);z=[0]*(len(a)+len(b)-1)
  for i,x in enumerate(a):
   for j,y in enumerate(b):z[i+j]+=x*y
  return tuple(z)
 v=max(bits(mask),key=lambda j:(mask&G[j]).bit_count());q=1<<v
 a,b=poly(mask^q),poly(mask&~(q|G[v]));z=list(a)+[0]*max(0,len(b)+W[v]-len(a))
 for i,x in enumerate(b):z[i+W[v]]+=x
 return tuple(z)
def count(mask,s):
 p=poly(mask);return p[s] if 0<=s<len(p) else 0
def split(mask,s):
 v=max(bits(mask),key=lambda j:(mask&G[j]).bit_count());q=1<<v
 return v,mask&~(q|G[v]),mask^q
def enumerate_all(mask,s,chosen=()):
 if not count(mask,s):return
 if s==0:yield chosen;return
 v,I,J=split(mask,s)
 yield from enumerate_all(I,s-W[v],chosen+(v,));yield from enumerate_all(J,s,chosen)
def groups(mask,s,chosen=(),blocked=0,limit=32):
 c=count(mask,s)
 if not c:return
 if c<=limit:yield (mask,s,chosen,blocked,c);return
 v,I,J=split(mask,s)
 yield from groups(I,s-W[v],chosen+(v,),blocked|SC[v],limit);yield from groups(J,s,chosen,blocked,limit)

class Solver:
 def __init__(self):self.calls=0
 def checked(self,z,Z):
  assert np.isfinite(z).all()
  y=np.maximum(0,np.ceil(z*D-1e-7)).astype(np.int64)
  present=np.zeros(N,dtype=bool);present[Z.ravel()]=1;y[~present]=0
  for e in Z[y[Z].sum(axis=1)<D]:
   deficit=D-int(y[e].sum())
   if deficit>0:y[e[0]]+=deficit
  assert (y>=0).all() and (y<=D).all() and (y[Z].sum(axis=1)>=D).all()
  return y
 def cover(self,blocked):
  self.calls+=1
  ids=np.fromiter(bits(FULL^blocked),dtype=np.int32);Z=EA[ids];m=len(Z)
  if not m:return np.zeros(N,dtype=np.int64)
  B=csr_matrix((np.ones(m*7),(np.repeat(np.arange(m),7),Z.ravel())),shape=(m,N))
  R=linprog(np.ones(N),A_ub=-B,b_ub=-np.ones(m),bounds=(0,1),method='highs',options={'threads':1})
  assert R.success
  return self.checked(R.x,Z)
 def robust(self,cases):
  self.calls+=1;eligible=0
  for b,u,need,A in cases:eligible|=FULL^b
  ids=np.fromiter(bits(eligible),dtype=np.int32);Z=EA[ids];m=len(Z)
  if not m:return np.zeros(N,dtype=np.int64)
  B=csr_matrix((np.ones(m*7),(np.repeat(np.arange(m),7),Z.ravel())),shape=(m,N))
  inds=[list(bits(((1<<N)-1)^u)) for b,u,need,A in cases]
  R=csr_matrix((np.ones(sum(map(len,inds))),([j for j,L in enumerate(inds) for _ in L],[v for L in inds for v in L])),shape=(len(cases),N))
  mat=vstack([hstack([-B,csr_matrix((m,1))]),hstack([R,-np.ones((len(cases),1))])]).tocsr()
  sol=linprog(np.r_[np.zeros(N),1.],A_ub=mat,b_ub=np.r_[-np.ones(m),[need/D for b,u,need,A in cases]],bounds=[(0,1)]*N+[(None,None)],method='highs',options={'threads':1})
  assert sol.success
  return self.checked(sol.x[:N],Z)
 def branch(self,blocked,need,depth,y=None):
  if y is None:y=self.cover(blocked)
  val=int(y.sum())
  if val<need or depth==0:return val
  ids=np.fromiter(bits(FULL^blocked),dtype=np.int32)
  if not len(ids):return 0
  deg=np.bincount(EA[ids].ravel(),minlength=N)
  e=int(ids[np.argmax((1./deg[EA[ids]]).sum(axis=1))]);hit=0
  for v in E[e]:hit|=V[v]
  # Disjoint exhaustive alternatives: the chosen seven-edge is in the matching or not.
  a=D+self.branch(blocked|hit,need-D,depth-1)
  if a>=need:return val
  b=self.branch(blocked|(1<<e),need,depth-1)
  return min(val,max(a,b))

def work(group,solver,target):
 mask,s,pre,blocked,c=group
 choices=list(enumerate_all(mask,s));assert len(choices)==c
 used=0
 for j in pre:
  assert not used&SM[j];used|=SM[j]
 cases=[]
 for A in choices:
  b=blocked;u=used
  for j in A:
   assert not u&SM[j];b|=SC[j];u|=SM[j]
  assert sum(W[j] for j in pre+A)==target
  cases.append((b,u,(123-target-len(pre)-len(A))*D,tuple(sorted(pre+A))))
 worst=-10**20;unresolved=[]
 def rec(C):
  nonlocal worst
  if not C:return
  if len(C)==1:
   b,u,need,A=C[0];y=solver.cover(b);v=solver.branch(b,need,4,y)-need
   if v<0:worst=max(worst,v);return
   unresolved.append((A,v));return
  y=solver.robust(C);total=int(y.sum());bad=[]
  for b,u,need,A in C:
   v=total-sum(int(y[j]) for j in bits(u))-need
   if v<0:worst=max(worst,v)
   else:bad.append((b,u,need,A))
  if bad:
   if len(bad)==len(C):
    z=len(bad)//2;rec(bad[:z]);rec(bad[z:])
   else:rec(bad)
 rec(cases)
 return c-len(unresolved),unresolved,worst

def main():
 target=int(sys.argv[1]) if len(sys.argv)>1 else 31
 worker=int(sys.argv[2]) if len(sys.argv)>2 else 0
 nw=int(sys.argv[3]) if len(sys.argv)>3 else 1
 limit=int(sys.argv[4]) if len(sys.argv)>4 else 32
 maxgroups=int(sys.argv[5]) if len(sys.argv)>5 else 10**12
 assert 0<=worker<nw
 p=poly(F);assert p[25:]==(72842035111,18777994218,3843042917,606124818,70613948,5696956,285570,7154,46)
 gs=list(groups(F,target,limit=limit));assert sum(g[-1] for g in gs)==p[target]
 print('groups',len(gs),'total',p[target],'worker',worker,nw,flush=True)
 solver=Solver();done=resolved=0;worst=-10**20;start=time.time();failed=[];checked=[]
 for i in range(worker,len(gs),nw):
  g=gs[i];ok,bad,gap=work(g,solver,target);done+=g[-1];resolved+=ok;worst=max(worst,gap);failed.extend(bad);checked.append(i)
  if (i//nw)%50==0:print('at',i,'done',done,'resolved',resolved,'LPs',solver.calls,'worst',worst,'seconds',round(time.time()-start,2),flush=True)
  if len(checked)>=maxgroups:break
 out=dict(target=target,worker=worker,workers=nw,limit=limit,groups=len(gs),expected=p[target],checked=checked,done=done,resolved=resolved,unresolved=len(failed),worst=worst,LPs=solver.calls,seconds=time.time()-start,failures=failed)
 assert done==resolved+len(failed)
 Path('summary-%d-%d.json'%(target,worker)).write_text(json.dumps(out))
 print('RESULT',json.dumps({k:v for k,v in out.items() if k not in ('checked','failures')}),flush=True)
if __name__=='__main__':main()
