"""Exact phase-conditioned normalized-language capacities and convex cuts.
All counts are Python integers (object arrays). No floating bound used.
"""
from modular import gapword
from refine import *
import numpy as np

@lru_cache(1024)
def core_profile(words,m,I,T):
 words=tuple(w for w in words if 'a' in w)
 R=m or 1+max(max(gapword(w)[0],gapword(w)[2]) for w in words)
 data=[gapword(w) for w in words]
 suffix=sorted({(h[i:],r) for l,h,r in data for i in range(len(h)+1)})
 ids={z:i for i,z in enumerate(suffix)}
 start=[0]*R
 for l,h,r in data:start[l%R]|=1<<ids[h,r]
 tr=[];terminal=[0]*R
 for h,r in suffix:
  row=[]
  if not h:terminal[(-r)%R if m else r]|=1<<ids[h,r]
  for g in range(T+1):
   if h:row.append((1<<ids[h[1:],r]) if g==h[0] else 0)
   else:row.append(sum(1<<j for j in {ids[v,s] for l,v,s in data if g>=r+l and ((g-r-l)%m==0 if m else g==r+l)}))
  tr.append(row)
 @lru_cache(None)
 def step_mask(mask,g):
  v=0
  for i in bits(mask):v|=tr[i][g]
  return v
 @lru_cache(None)
 def end(S):
  return sum(1<<(i*R+j) for i,mask in enumerate(S) for j,t in enumerate(terminal) if mask&t)
 out=[[Counter() for t in range(T+1)] for a in range(I+1)]
 cur=[defaultdict(int) for _ in range(T+1)];cur[0][tuple(start)]=1
 for a in range(1,I+1):
  nxt=[defaultdict(int) for _ in range(T+1)]
  for t,states in enumerate(cur):
   for st,c in states.items():
    p=end(st)
    if p:out[a][t][p]+=c
    if a==I:continue
    for g in range(T-t+1):
     q=tuple(step_mask(v,g) for v in st)
     if any(q):nxt[t+g][q]+=c
  cur=nxt
 return R,out

def phase_caps(words,m,o,I,T):
 R,profiles=core_profile(tuple(sorted(words)),m,I,T)
 if m:
  masks=list(CL[o])+[(1<<(m*m))-1]
  @lru_cache(None)
  def maxcap(z):return max((z&r).bit_count() for r in MAX[o])
 else:
  masks=[(1<<(R*R))-1]
  maxcap=int.bit_count
 out=[]
 for mask in masks:
  full=mask==(1<<(R*R))-1
  cap=np.zeros((I+1,T+1),dtype=object)
  for a in range(1,I+1):
   for t in range(T+1):cap[a,t]=sum(c*(maxcap(z) if full else int(bool(z&mask))) for z,c in profiles[a][t].items())
  out.append((mask,cap))
 return R,out

@lru_cache(1024)
def literal_caps(words,I,T):
 pref={''};full=set(words)
 for w in words:pref.update(w[:k] for k in range(1,len(w)))
 trans={(p,c):(p+c if p+c in pref else None,p+c in full) for p in pref for c in 'ab'}
 @lru_cache(None)
 def step(S,c):
  U=set()
  for p in S:
   v,done=trans[p,c]
   if v is not None:U.add(v)
   if done:U.add('')
  return frozenset(U)
 A=[[defaultdict(int) for t in range(T+1)] for a in range(I+1)];A[0][0][frozenset({''})]=1
 cap=np.zeros((I+1,T+1),dtype=object)
 for a in range(I+1):
  for t in range(T+1):
   for S,n in A[a][t].items():
    if '' in S:cap[a,t]+=n
    if a<I:
     Q=step(S,'a')
     if Q:A[a+1][t][Q]+=n
    if t<T:
     Q=step(S,'b')
     if Q:A[a][t+1][Q]+=n
 return cap

class RepeatPhase:
 def __init__(self,base,V,m,o,I=10,T=7):
  self.base=Counter(info(w) for w in base);self.V=V;self.m=m;self.I=I;self.T=T
  self.R,self.caps=phase_caps(base+V,m,o,I,T);self.litcap=literal_caps(tuple(sorted(base+V)),I,T)
  self.types=defaultdict(list);self.signatures=defaultdict(list)
  for i,w in enumerate(V):
   v=info(w);self.types[v[:2]].append(i);self.signatures[v].append(i)
  self.fixedG=self.G(None,0);self.fixedO=self.O(None,0)
 def zero(self):return np.zeros((self.I+1,self.T+1),dtype=object)
 @lru_cache(None)
 def G(self,tau,q):
  I,T=self.I,self.T;G=self.zero();G[0,0]=1
  types=Counter()
  for (a,b,l,r),n in self.base.items():types[a,b]+=n
  if q:types[tau[:2]]+=q
  for a in range(I+1):
   for t in range(T+1):
    if a==t==0:continue
    G[a,t]=sum(n*G[a-i,t-j] for (i,j),n in types.items() if i<=a and j<=t)
  return G
 @lru_cache(None)
 def O(self,sig,q):
  I,T=self.I,self.T;R=self.R;G=self.G(sig[:2] if q else None,q)
  pos=Counter({v:n for v,n in self.base.items() if v[0]})
  if q:pos[sig]+=q
  O=np.zeros((R*R,I+1,T+1),dtype=object)
  def slot(l,r):return (l%R)*R+((-r)%R if self.m else r)
  for (a,b,l,r),n in pos.items():
   if a<=I and b-l-r<=T:O[slot(l,r),a,b-l-r]+=n
  for (a,b,l,r),n in pos.items():
   for (aa,bb,ll,rr),nn in pos.items():
    x,y=a+aa,b-l+bb-rr
    if x<=I and y<=T:O[slot(l,rr),x:,y:]+=n*nn*G[:I+1-x,:T+1-y]
  return O
 def add(self,rows,frac=None):
  before=len(rows);I,T=self.I,self.T
  for norm,groups in [(False,self.types),(True,self.signatures)]:
   if not groups:continue
   f=self.O if norm else self.G;f0=self.fixedO if norm else self.fixedG
   data=[]
   for tau,ids in groups.items():
    q0=int(sum(float(frac[k]) for k in ids)) if frac is not None else 0
    q0=max(0,min(q0,len(ids)))
    A=f(tau,q0) if q0 else f0;B=f(tau,q0+1);slope=B-A;inter=A-f0-q0*slope
    assert np.all(slope>=0) and np.all(inter<=0)
    data.append((ids,slope,inter))
   for mask,cap in self.caps if norm else [(None,self.litcap)]:
    if norm:
     K=list(bits(mask));base=f0[K].sum(axis=0);z=[(ids,A[K].sum(axis=0),B[K].sum(axis=0)) for ids,A,B in data]
    else:base=f0;z=data
    assert np.all(cap>=base),(norm,mask,cap-base)
    for a in range(1,I+1):
     for t in range(0 if norm else 1,T+1):
      b=int(cap[a,t]-base[a,t]-sum(B[a,t] for ids,A,B in z));r=[]
      for ids,A,B in z:
       v=int(A[a,t]);r.extend((i,v) for i in ids if v)
      r=tuple(sorted(r))
      if sum(c for i,c in r)<=b:continue
      if frac is not None and sum(c*float(frac[i]) for i,c in r)<=b+1e-6:continue
      rows[r]=min(b,rows.get(r,b))
  return len(rows)-before
 def close(self):self.G.cache_clear();self.O.cache_clear()

# General mixed-list cover: each list is a nonnegative monomial in selection
# indicators. Union-bound over omitted candidates gives exact capped cover.
class MixedCover:
 def __init__(self,repeat):self.RP=repeat
 def counts(self,sigs):
  rp=self.RP;I,T,R=rp.I,rp.T,rp.R;G=rp.zero();G[0,0]=1
  types=Counter()
  for (a,b,l,r),n in sigs.items():types[a,b]+=n
  for a in range(I+1):
   for t in range(T+1):
    if a==t==0:continue
    G[a,t]=sum(n*G[a-i,t-j] for (i,j),n in types.items() if i<=a and j<=t)
  pos={v:n for v,n in sigs.items() if v[0] and n};O=np.zeros((R*R,I+1,T+1),dtype=object)
  def slot(l,r):return (l%R)*R+((-r)%R if rp.m else r)
  for (a,b,l,r),n in pos.items():
   if a<=I and b-l-r<=T:O[slot(l,r),a,b-l-r]+=n
  for (a,b,l,r),n in pos.items():
   for (aa,bb,ll,rr),nn in pos.items():
    x,y=a+aa,b-l+bb-rr
    if x<=I and y<=T:O[slot(l,rr),x:,y:]+=n*nn*G[:I+1-x,:T+1-y]
  return G,O
 def add(self,rows,x,maxcuts=50):
  rp=self.RP;before=len(rows);out={}
  for threshold in (0.99999,0.9,0.5,0.1):
   J=[i for i,v in enumerate(x) if v>threshold]
   if not J:continue
   sigs=rp.base.copy();sigs.update(info(rp.V[i]) for i in J);G,O=self.counts(sigs)
   masks=[(None,rp.litcap,G)]+[(mask,cap,O[list(bits(mask))].sum(axis=0)) for mask,cap in rp.caps]
   viol=[]
   for mask,cap,A in masks:
    for a in range(1,rp.I+1):
     for t in range(0 if mask is not None else 1,rp.T+1):
      d=int(A[a,t]-cap[a,t])
      if d>0:viol.append((mask,a,t,d))
   if not viol:continue
   deltas={}
   for sig in {info(rp.V[i]) for i in J}:
    ss=sigs.copy();ss[sig]-=1;G1,O1=self.counts(ss);deltas[sig]=(G-G1,O-O1)
   for mask,a,t,d in viol:
    vals={sig:min(d,int(A[a,t] if mask is None else B[list(bits(mask)),a,t].sum())) for sig,(A,B) in deltas.items()}
    assert all(v>=0 for v in vals.values())
    r=tuple((i,vals[info(rp.V[i])]) for i in J if vals[info(rp.V[i])]);b=sum(c for i,c in r)-d;assert b>=0
    violation=(sum(c*float(x[i]) for i,c in r)-b)/max(1,d)
    if violation>1e-6 and b<rows.get(r,b+1):out[r]=(b,violation)
  for r,(b,v) in sorted(out.items(),key=lambda z:-z[1][1])[:maxcuts]:rows[r]=min(b,rows.get(r,b))
  return len(rows)-before
