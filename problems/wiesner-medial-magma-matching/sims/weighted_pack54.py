#!/usr/bin/env python3
"""Integer weighted histogram packing certificate search for seven-image collapse.

Each bound uses only overlap, distinctness, and a valid integer linear
population inequality. SciPy is a proposal oracle, never an accepting test.
"""
import numpy as np, itertools, math, sys, json, time
from scipy.optimize import linprog
from domain54 import domain, histograms, ranks, residuals

class Model:
 def __init__(self,g,H):
  self.g=g;self.H=H;self.a=12;self.m=7;self.C=594;self.N=len(H);self.labels=[];self.A=[];self.b=[];self.seen=set()
  self.active=set(np.linspace(0,len(H)-1,min(64,len(H)),dtype=int).tolist())
  self.pairs=list(itertools.combinations(range(7),2))
  for U in range(1,127):
   z=[z for z in range(7) if U>>z&1];s=H[:,z].sum(1);cnt=np.sort(g[:,z].sum(1))[::-1].cumsum()
   for k in range(1,8):
    rhs=int(cnt[k-1]);v=np.minimum(s,k)
    if rhs<=12*int(v.min()):continue
    self.add(('mix',U,k),-v,-rhs)
  for z in range(7):
   self.add(('positive',z),-(H[:,z]>0).astype(np.int16),-int(g[:,z].max()))
  self.init_rank()
 def add(self,lab,row,b):
  if lab in self.seen:return False
  row=np.asarray(row);assert np.max(np.abs(row))<=32767
  self.seen.add(lab);self.labels.append(lab);self.A.append(row.astype(np.int16));self.b.append(int(b));return True
 def init_rank(self):
  H=self.H;g=self.g;a=12;m=7
  self.S=347-int((g*(g-1)//2).sum());self.B0=0
  self.W=np.zeros((m,a,20),dtype=np.int32)
  caps=ranks(g,H)
  for z in range(m):
   for l in range(1,20):
    K=int((caps[z]>=l).sum())
    if K<a and np.any(H[:,z]>=l):self.add(('rankcap',z,l),H[:,z]>=l,K)
   for r in range(a):
    w=sorted([2*(r-int(g[b,z])) for b in range(m) if g[b,z]]+[2*(r-1)]+[r+t-6 for t in range(a) if t!=r]);self.B0-=sum(min(0,w0) for w0 in w)
    self.W[z,r,1:len(w)+1]=w
  assert np.all(self.W[:,1:,:]>=self.W[:,:-1,:]);self.prefix=np.concatenate((np.zeros((m,1,20),dtype=np.int32),self.W.cumsum(1)),axis=1)
 def regret(self,x,include_deficit=False):
  # The full signed-regret identity includes pair deficit. For the
  # convex tangent with -2 I, the discrete slopes are no longer necessarily
  # increasing; use the ordinary P0 cut (or a combined min envelope below).
  H=self.H;v=x[x>1e-8];h=H[x>1e-8];coef=np.zeros(len(H),dtype=np.int32);c=self.B0;ks=[];lhs=float(c)
  for z in range(7):
   N=np.bincount(h[:,z],weights=v,minlength=20)[::-1].cumsum()[::-1];k=np.clip(np.floor(N+1e-8).astype(int),0,11);k[0]=0;L=np.arange(20);s=self.W[z,k,L].copy();f=self.prefix[z,k,L].copy();s[0]=f[0]=0
   c+=int(np.sum(f-s*k));lhs+=float(np.sum(s*N+f-s*k));coef+=np.cumsum(s)[H[:,z]];ks.append(k.tolist())
  if lhs<=2*self.S+1e-7:return False
  return self.add(('regret',json.dumps(ks,separators=(',',':'))),coef,2*self.S-c)
 def moment(self,x,j):
  H=self.H;h=H[x>1e-8];v=x[x>1e-8];coef=np.zeros(len(H),dtype=np.int32);c=0;single=[];pair=[];lhs=0.
  for z in range(7):
   N=np.bincount(h[:,z],weights=v,minlength=20)[::-1].cumsum()[::-1];k=np.maximum(np.floor(N+1e-8).astype(np.int32),0);k[0]=0
   mult=np.arange(20)-1 if j==2 else np.ones(20,dtype=np.int32);mult[0]=0
   lhs+=float(np.sum(mult*(k*N-k*(k+1)/2)));c+=int(np.sum(mult*k*(k+1)//2));coef+=np.cumsum(mult*k)[H[:,z]];single.append(k.tolist())
  if j==2:
   for z,w in self.pairs:
    J=np.bincount(20*h[:,z].astype(np.int32)+h[:,w],weights=v,minlength=400).reshape(20,20);N=J[::-1,::-1].cumsum(0).cumsum(1)[::-1,::-1];k=np.maximum(np.floor(N+1e-8).astype(np.int32),0);k[0,:]=0;k[:,0]=0
    lhs+=float(np.sum(k*N-k*(k+1)/2));c+=int(np.sum(k*(k+1)//2));coef+=k.cumsum(0).cumsum(1)[H[:,z],H[:,w]];pair.append(k.tolist())
  upper=math.comb(9,j)*66
  if lhs<=upper+1e-7:return False
  return self.add(('moment',j,json.dumps([single,pair],separators=(',',':'))),coef,upper+c)
 def anticodes(self,x,limit=24):
  H=self.H;ids=np.flatnonzero(x>1e-8);h=H[ids];v=x[ids];n=len(h)
  if not n:return 0
  O=np.minimum(h[:,None,:],h[None,:,:]).sum(2);adj=O>=10
  props={}
  # Weighted clique of active rows; extra shrinking preserves overlap.
  for seed in np.argsort(-v)[:min(48,n)]:
   for mode in (0,1,2):
    ch=[int(seed)];P=adj[seed].copy();P[seed]=False
    while P.any():
     q=np.flatnonzero(P)
     if mode==0:score=v[q]
     elif mode==1:score=v[q]*(1+adj[np.ix_(q,q)]@v[q])
     else:score=(1+v[q])*(adj[np.ix_(q,q)]@v[q])
     i=int(q[np.argmax(score)]);ch.append(i);P&=adj[i];P[i]=False
    val=float(v[ch].sum())
    if val<=1+1e-7:continue
    key=tuple(sorted(ch));props[key]=val
  nadd=0
  for ch,val in sorted(props.items(),key=lambda z:-z[1])[:2*limit]:
   A=h[list(ch)].copy()
   for i in range(len(A)):
    for z in range(7):
     other=(np.minimum(A,A[i]).sum(1)-np.minimum(A[:,z],A[i,z]));A[i,z]=max(0,int(np.max(10-other)))
   anchor=tuple(sorted(set(tuple(map(int,r)) for r in A)));key=('union',json.dumps(anchor,separators=(',',':')))
   if key in self.seen:continue
   row=np.zeros(len(H),dtype=bool)
   for u in anchor:row|=(H>=u).all(1)
   nadd+=self.add(key,row,1)
   if nadd>=limit:break
  # Additional ordinary orthant proposals on active pairs.
  ix,iy=np.where(np.triu(adj))
  proposals={}
  for ii,jj in zip(ix,iy):
   for typ,w in [('lower',np.minimum(h[ii],h[jj])),('upper',np.maximum(h[ii],h[jj]))]:
    if (typ=='lower' and w.sum()<10) or (typ=='upper' and w.sum()>28):continue
    key=(typ,*map(int,w))
    if key in self.seen or key in proposals:continue
    q=(h>=w).all(1) if typ=='lower' else (h<=w).all(1);val=float(v[q].sum())
    if val>1+1e-7:proposals[key]=val
  for key,val in sorted(proposals.items(),key=lambda z:-z[1])[:limit]:
   w=key[1:];row=(H>=w).all(1) if key[0]=='lower' else (H<=w).all(1);nadd+=self.add(key,row,1)
  return nadd
 def weighted_prune(self,c,b,allowed,depth=1):
  # Return removed histogram indices, certified by integer comparison.
  # For chosen row H, the other 11 rows must be DISTINCT and compatible
  # (1<=overlap<=9); use the sum of the 11 cheapest eligible neighbors.
  ids=np.flatnonzero(allowed);order=ids[np.argsort(c[ids],kind='stable')];a=12
  if len(order)<a:return order.tolist()
  low=int(c[order[:a-1]].sum());remove=order[c[order]+low>b].tolist();keep=order[c[order]+low<=b]
  if not depth or len(keep)>10000:return remove
  # Rows already removed by the simple lower bound are still retained as
  # neighbors here, so one pass is certified on the pre-pass domain.
  # Batch vectorization: cheap neighbors first; stop once 11 found.
  for lo in range(0,len(keep),128):
   I=keep[lo:lo+128];cnt=np.zeros(len(I),dtype=np.int32);cost=np.zeros(len(I),dtype=np.int64)
   for l in range(0,len(order),128):
    if (cnt>=a-1).all():break
    J=order[l:l+128];O=np.minimum(self.H[I,None,:],self.H[None,J,:]).sum(2);q=(O>=1)&(O<=9);R=q.cumsum(1)+cnt[:,None];take=q&(R<a);cost+=take.astype(np.int64)@c[J];cnt+=q.sum(1).astype(np.int32)
   remove.extend(I[(cnt<a-1)|(c[I]+cost>b)].tolist())
  return remove
 def solve(self,iters=100,prune=True):
  if not self.N:return {'empty':True}
  A=np.array(self.A,dtype=np.int16);b=np.array(self.b,dtype=np.int64);allowed=np.ones(self.N,dtype=bool);stages=[]
  for i in range(iters):
   if not allowed.any():return {'stages':stages,'iter':i,'emptyAfter':True}
   idx=np.array(sorted(self.active & set(np.flatnonzero(allowed))))
   if not len(idx):idx=np.flatnonzero(allowed)[:64]
   mat=np.column_stack((A[:,idx],-np.ones(len(A),dtype=np.int16)));obj=np.zeros(len(idx)+1);obj[-1]=1;eq=np.zeros((1,len(idx)+1));eq[0,:len(idx)]=1
   res=linprog(obj,A_ub=mat,b_ub=b,A_eq=eq,b_eq=[12],bounds=(0,None),method='highs')
   if not res.success:return {'solver':res.message,'iter':i,'stages':stages}
   if res.fun>1e-7:
    y=np.maximum(-res.ineqlin.marginals,0);nz=np.flatnonzero(y>1e-10);c=y[nz]@A[nz,:].astype(np.float64);best=float(c[allowed].min());gap=12*best-float(y@b)
    # Use exact integer rounding for all exclusions, including domain fixing.
    did=False
    for scale in [1000,10000,100000,1000000,10000000]:
     w=np.rint(y*scale).astype(np.int64);nz1=np.flatnonzero(w)
     if not len(nz1):continue
     # Bound absolute arithmetic, including sum of up to 12 coefficients.
     if int(np.abs(w).sum())*32768*12>2**60:continue
     cc=w[nz1]@A[nz1,:].astype(np.int64);bb=int(w@b);cert=[[self.labels[j],int(w[j])] for j in nz1]
     margin=12*int(cc[allowed].min())-bb
     if margin>0:return {'margin':margin,'iter':i,'cert':cert,'stages':stages}
     if prune and scale==1000000:
      # Only spend pair-neighbor work if likely to matter: ordinary
      # reduced-cost fixing leaves a relatively small eligible prefix.
      rm=self.weighted_prune(cc,bb,allowed,depth=1)
      if rm:
       stages.append({'cert':cert,'removed':len(rm),'rule':'neighbors-v1'})
       allowed[rm]=False;did=True;break
    if did:continue
    c[idx]=np.inf;c[~allowed]=np.inf;sel=np.argpartition(c,min(95,len(c)-1))[:min(96,len(c))]
    new=[int(k) for k in sel if np.isfinite(c[k]) and c[k]<float(res.eqlin.marginals[0])-1e-9]
    if not new:return {'stalled':True,'gap':gap,'iter':i,'stages':stages}
    self.active.update(new);continue
   x=np.zeros(self.N);x[idx]=res.x[:-1];n=self.moment(x,1)+self.moment(x,2)+self.regret(x)+self.anticodes(x)
   if not n:return {'residual':True,'iter':i,'stages':stages,'support':[(int(j),float(x[j])) for j in np.flatnonzero(x>1e-8)]}
   if len(self.A)>len(A):A=np.vstack([A,np.array(self.A[len(A):],dtype=np.int16)]);b=np.array(self.b,dtype=np.int64)
  return {'limit':True,'iter':iters,'stages':stages,'remaining':int(allowed.sum())}

if __name__=='__main__':
 P=np.loadtxt('profiles7.txt',dtype=np.int16).reshape(-1,7,7);allH=histograms(7);iters=int(sys.argv[1]) if len(sys.argv)>1 else 120
 indices=[int(s) for s in sys.argv[2:]] or residuals()
 for i in indices:
  t=time.monotonic();g=P[i-1];H=domain(g,allH);model=Model(g,H);r=model.solve(iters);r.update(i=i,N=len(H),seconds=round(time.monotonic()-t,3));print(json.dumps(r,separators=(',',':')),flush=True);print({k:v if k!='stages' else [(s['removed'],len(s['cert'])) for s in v] for k,v in r.items() if k not in ('cert','support')},file=sys.stderr,flush=True)
