#!/usr/bin/env python3
"""Histogram-population certificate search for order 19 collapse rows.
All accepting tests use integral coefficients. SciPy only proposes cuts and duals.
"""
import numpy as np
import itertools,sys,time,json
from scipy.optimize import linprog
from nonheavy_profiles54 import comps

def make_domain(g,allH):
 m=len(g); a=19-m
 B=g.copy(); B[:,0]+=m
 req=g.max(axis=0); caps=a+(g>0).sum(axis=0)
 keep=((allH<=caps)&((allH>0)|(req!=a))).all(axis=1)
 H=allH[keep]
 for b in B:
  o=np.minimum(H,b).sum(1);H=H[(o>=1)&(o<=9)]
 masks=[sum(1<<int(z) for z in np.flatnonzero(row)) for row in g]
 for U in range(1,(1<<m)-1):
  cols=[s for s in masks if s&~U==0];n=len(cols)
  if n and np.bitwise_or.reduce(cols)==U:
   idx=[z for z in range(m) if U>>z&1];H=H[H[:,idx].sum(1)>=n]
 return H.astype(np.int16),req

def exact_dual(A,b,y,a):
 # constraints A x <= b, sum x=a; nonnegative multipliers.
 y=np.maximum(-y,0)
 for scale in [100,1000,10000,100000,1000000,10000000]:
  w=np.rint(y*scale).astype(np.int64)
  if not np.any(w):continue
  nz=np.flatnonzero(w);val=a*int((w[nz]@A[nz,:].astype(np.int64)).min())-int(w@b)
  if val>0:return w,val
 return None,0

class Model:
 def __init__(self,g,H,rank_union=False):
  self.g=g;self.H=H;self.m=m=len(g);self.a=a=19-m;self.rank_union=rank_union
  self.N=len(H);self.labels=[];self.A=[];self.b=[];self.seen=set()
  self.level=np.arange(20);self.C=9*a*(a-1)//2
  if not self.N:return
  self.pairs=list(itertools.combinations(range(m),2))
  # Each fixed mixed column is an assignment to exactly a actual rows.
  for U in range(1,(1<<m)-1):
   idx=[z for z in range(m) if U>>z&1];s=H[:,idx].sum(1)
   counts=np.sort(g[:,idx].sum(1))[::-1].cumsum()
   for k in (1,2,m):
    rhs=int(counts[k-1]);v=np.minimum(s,k)
    if rhs<=a*int(v.min()):continue
    self.add(('mix',U,k),-v,-rhs)
  for z in range(m):
   self.add(('positive',z),-(H[:,z]>0).astype(np.int16),-int(g[:,z].max()))
  if rank_union:self.init_rank()
  self.ones=np.ones((1,len(H)))
  self.active=set(np.linspace(0,len(H)-1,min(48,len(H)),dtype=int).tolist()) if len(H) else set()
 def init_rank(self):
  H=self.H;g=self.g;a=self.a;m=self.m;R=9
  self.M=int((g*(g-1)//2).sum());self.S=self.C-self.M-(350 if m==6 else 247);self.B0=0
  self.rankW=np.zeros((m,a,20),dtype=np.int32);self.maxN=np.zeros((m,20),dtype=np.int32)
  ld,lp=(2,7) if m==6 else (1,6)
  for z in range(m):
   caps=[int(H[:,z].max()) if len(H) else 0]*a
   for k in range(2,a+1):
    c=np.maximum(g-a+k,0);d=int((c*(c-1)//2).sum()-(c[:,z]*(c[:,z]-1)//2).sum());den=k*(k-1)//2;caps[k-1]=min(caps[k-1],R-(d+den-1)//den)
   for r in range(1,a):caps[r]=min(caps[r],caps[r-1])
   for l in range(1,20):
    K=sum(c>=l for c in caps);self.maxN[z,l]=K
    if K<a and len(H) and np.any(H[:,z]>=l):self.add(('rankcap',z,l),H[:,z]>=l,K)
   for r in range(a):
    w=sorted([2*(r-int(g[b,z])) for b in range(m) if g[b,z]]+[2*(r-ld)]+[r+t-lp for t in range(a) if t!=r]);self.B0-=sum(min(0,w0) for w0 in w)
    self.rankW[z,r,1:len(w)+1]=w
    # H(z) <= number of supporting slots. Unused levels have N=0.
   assert np.all(self.rankW[z,1:,:]>=self.rankW[z,:-1,:])
  self.prefix=np.concatenate((np.zeros((m,1,20),dtype=np.int32),self.rankW.cumsum(1)),axis=1)
 def regret_cut(self,x):
  H=self.H;a=self.a;m=self.m;active=np.flatnonzero(x>1e-8);v=x[active];h=H[active]
  coeff=np.zeros(len(H),dtype=np.int32);constant=self.B0;cnts=[];lhs=float(self.B0)
  for z in range(m):
   N=np.bincount(h[:,z],weights=v,minlength=20)[::-1].cumsum()[::-1];k=np.clip(np.floor(N+1e-8).astype(np.int32),0,a-1);k[0]=0
   L=np.arange(20);s=self.rankW[z,k,L];f=self.prefix[z,k,L];s[0]=f[0]=0
   constant+=int(np.sum(f-s*k));lhs+=float(np.sum(s*N+f-s*k));coeff+=np.cumsum(s)[H[:,z]];cnts.append(k.tolist())
  if lhs<=2*self.S+1e-7:return False,lhs
  return self.add(('regret',json.dumps(cnts,separators=(',',':'))),coeff,2*self.S-constant),lhs
 def add(self,lab,row,b):
  # Exact constraints, integer coefficients.
  if isinstance(lab,list):lab=tuple(lab)
  key=tuple(lab)
  if key in self.seen:return False
  row=np.asarray(row);assert np.max(np.abs(row))<=32767
  self.seen.add(key);self.labels.append(lab);self.A.append(row.astype(np.int16));self.b.append(b);return True
 def moment_cut(self,x,j):
  H=self.H; a=self.a; m=self.m;active=np.flatnonzero(x>1e-8);v=x[active];h=H[active]
  # N_zl is # rows containing threshold l of color z.
  coeff=np.zeros(len(H),dtype=np.int32);constant=0;cnts=[];lhs=0.
  for z in range(m):
   counts=np.bincount(h[:,z],weights=v,minlength=20)[::-1].cumsum()[::-1]
   k=np.maximum(np.floor(counts+1e-8).astype(np.int32),0);k[0]=0
   mult=np.arange(20)-1 if j==2 else np.ones(20,dtype=np.int32);mult[0]=0
   lhs+=float(np.sum(mult*(k*counts-k*(k+1)/2)))
   constant+=int(np.sum(mult*k*(k+1)//2));coeff+=np.cumsum(mult*k)[H[:,z]]
   cnts.append(k.tolist())
  pc=[]
  if j==2:
   for z,w in self.pairs:
    joint=np.bincount(20*h[:,z].astype(np.int32)+h[:,w],weights=v,minlength=400).reshape(20,20)
    N=joint[::-1,::-1].cumsum(0).cumsum(1)[::-1,::-1]
    k=np.maximum(np.floor(N+1e-8).astype(np.int32),0);k[0,:]=0;k[:,0]=0
    lhs+=float(np.sum(k*N-k*(k+1)/2));constant+=int(np.sum(k*(k+1)//2));coeff+=k.cumsum(0).cumsum(1)[H[:,z],H[:,w]]
    pc.append(k.tolist())
  upper=(9 if j==1 else 36)*a*(a-1)//2
  if lhs<=upper+1e-7:return False,lhs
  label=('moment',j,json.dumps([cnts,pc],separators=(',',':')))
  return self.add(label,coeff,upper+constant),lhs
 def packing(self,x):
  H=self.H;active=np.flatnonzero(x>1e-8);v=x[active];h=H[active];cand={}
  # Anticodes anchored by componentwise minima or maxima of active pairs.
  for i in range(len(h)):
   for j in range(i+1):
    w=np.minimum(h[i],h[j]);s=int(w.sum())
    if s>=10:
     key=('lower',*map(int,w));
     if key not in self.seen and key not in cand:
      q=(h>=w).all(1);val=float(v[q].sum())
      if val>1+1e-7:cand[key]=val
    w=np.maximum(h[i],h[j]);s=int(w.sum())
    if s<=28:
     key=('upper',*map(int,w));
     if key not in self.seen and key not in cand:
      q=(h<=w).all(1);val=float(v[q].sum())
      if val>1+1e-7:cand[key]=val
  n=0
  for key,val in sorted(cand.items(),key=lambda z:-z[1])[:40]:
   w=key[1:];row=(H>=w).all(1) if key[0]=='lower' else (H<=w).all(1)
   n+=self.add(key,row,1)
  return n
 def unions(self,x,limit=24):
  H=self.H;ids=np.flatnonzero(x>1e-8);h=H[ids];v=x[ids];t=len(h)
  if t<=1:return 0
  O=np.minimum(h[:,None,:],h[None,:,:]).sum(2);adj=O>=10
  proposals={};seeds=np.argsort(-v)[:min(32,t)]
  # Greedy weighted anticode on active rows, in two deterministic orders.
  for mode in (0,1):
   for seed in seeds:
    ch=[int(seed)];P=adj[seed].copy();P[seed]=False
    while P.any():
     q=np.flatnonzero(P)
     if mode==0:score=v[q]
     else:score=v[q]*(1+adj[np.ix_(q,q)]@v[q])
     i=int(q[np.argmax(score)]);ch.append(i);P&=adj[i];P[i]=False
    val=float(v[ch].sum())
    if val<=1+1e-7:continue
    A=h[ch].astype(np.int16).copy()
    # Shrink all anchors coordinatewise, preserving O>=10 between every pair.
    for i in range(len(A)):
     for z in range(self.m):
      low=0;high=int(A[i,z]);old=high
      while low<high:
       mid=(low+high)//2;A[i,z]=mid
       if (np.minimum(A,A[i]).sum(1)>=10).all():high=mid
       else:low=mid+1
      A[i,z]=low
    anchor=tuple(sorted(set(tuple(map(int,r)) for r in A)));key=('union',json.dumps(anchor,separators=(',',':')))
    if key in self.seen:continue
    row=np.zeros(len(h),dtype=bool)
    for a0 in anchor:row|=(h>=a0).all(1)
    weight=float(v[row].sum())
    if weight>1+1e-7 and key not in proposals:proposals[key]=(weight,anchor)
  n=0
  for key,(val,anchor) in sorted(proposals.items(),key=lambda z:-z[1][0])[:limit]:
   row=np.zeros(len(H),dtype=bool)
   for a0 in anchor:row|=(H>=a0).all(1)
   n+=self.add(key,row,1)
  return n
 def solve(self,iters=100):
  if not self.N:return {'empty':True}
  A=np.array(self.A,dtype=np.int16);b=np.array(self.b,dtype=np.int64)
  for i in range(iters):
   idx=np.array(sorted(self.active));A_sub=A[:,idx]
   mat=np.column_stack((A_sub,-np.ones(len(A),dtype=np.int16)))
   obj=np.zeros(len(idx)+1);obj[-1]=1
   eq=np.zeros((1,len(idx)+1));eq[0,:len(idx)]=1
   res=linprog(obj,A_ub=mat,b_ub=b,A_eq=eq,b_eq=[self.a],bounds=(0,None),method='highs')
   if not res.success:return {'solver':res.message,'iter':i}
   if res.fun>1e-7:
    y=np.maximum(-res.ineqlin.marginals,0)
    nz=np.flatnonzero(y>1e-10)
    c=y[nz]@A[nz,:].astype(np.float64)
    best=float(c.min());gap=self.a*best-float(y@b)
    if gap>1e-7:
     w,margin=exact_dual(A,b,res.ineqlin.marginals,self.a)
     if margin>0:
      return {'margin':margin,'iter':i,'cert':[[self.labels[j],int(w[j])] for j in np.flatnonzero(w)]}
     return {'uncertified':float(gap),'iter':i}
    c[idx]=np.inf
    sel=np.argpartition(c,min(63,len(c)-1))[:min(64,len(c))]
    new=[int(k) for k in sel if np.isfinite(c[k]) and c[k]<float(res.eqlin.marginals[0])-1e-9]
    if not new:return {'stalled':True,'gap':gap,'iter':i,'dual':float(res.eqlin.marginals[0]),'best':best}
    self.active.update(new)
    continue
   x=np.zeros(self.N);x[idx]=res.x[:-1];n1,l1=self.moment_cut(x,1);n2,l2=self.moment_cut(x,2);nr,lr=self.regret_cut(x) if self.rank_union else (False,0);npk=self.packing(x)+(self.unions(x) if self.rank_union else 0)
   if not n1 and not n2 and not nr and not npk:return {'residual':True,'iter':i,'I':l1,'J':l2,'P':lr}
   if len(self.A)>len(A):
    A=np.vstack([A,np.array(self.A[len(A):],dtype=np.int16)]);b=np.array(self.b,dtype=np.int64)
  return {'limit':True,'iter':iters}

if __name__=='__main__':
 m=int(sys.argv[1]);allH=np.array(list(comps(19,m)),dtype=np.int16)
 for line in sys.stdin:
  i,*vals=map(int,line.split());g=np.array(vals,dtype=np.int16).reshape(m,m);start=time.monotonic();H,req=make_domain(g,allH);model=Model(g,H,"--rank-union" in sys.argv);r=model.solve(int(sys.argv[2]) if len(sys.argv)>2 else 100)
  r.update(i=i,N=len(H),seconds=round(time.monotonic()-start,3));print(json.dumps(r,separators=(',',':')),flush=True);print({k:v for k,v in r.items() if k!='cert'},file=sys.stderr,flush=True)
