# Seven-spoke specialization of the preceding six-spoke rational certificate.
"""Exhaustive hidden-hidden multiplicity search with certified shorting bounds."""
from fractions import Fraction as F
from itertools import combinations,product
from collections import Counter
import numpy as np
from count import h,f
from fastshort import FastShort,energy_gate
from structgate import pair0

class DeepGate:
 def __init__(self,P,g):
  self.P=P;self.g=g;self.k=len(g);self.N=7+self.k;self.FS=FastShort(P)
  self.edges=self.FS.base.copy();self.ts=self.FS.ts.copy();self.A=np.zeros((self.N,self.N));self.A[:7,:7]=self.FS.A0
  self.r=[r for r,n in g];self.rem=[r-sum(n) for r,n in g];self.H=[];self.h3=[h(r,3) for r in self.r]
  self.adj=[[] for _ in range(self.N)]
  for i,j,c in self.edges:
   m=P.w[i][j];self.adj[i]+=[(j,P.b[j],c/m)]*m;self.adj[j]+=[(i,P.b[i],c/m)]*m
  for z,(r,n) in enumerate(g,7):
   ed,tt,_=self.FS.data(r,n);self.H.append(sum(v for i,v in ed))
   for i,v in ed:
    self.edges.append((i,z,v));x=float(v);self.A[i,i]+=x;self.A[z,z]+=x;self.A[i,z]-=x;self.A[z,i]-=x
    self.adj[i]+=[(z,r,v/n[i])]*n[i];self.adj[z]+=[(i,P.b[i],v/n[i])]*n[i]
   for i,j,sgn,t in tt:self.ts.append((z if i==-1 else i,z if j==-1 else j,sgn,t))
  self.pair_targets={}
  for i in range(7):
   if P.b[i]==3:
    assert len(self.adj[i])==2
    (z,r,c),(w,s,e)=self.adj[i];p=pair0(c,e);self.ts.append((z,w,-1,p));self.pair_targets[tuple(sorted((z,w)))]=(p,c,e,i)
  self.fmax={r:max(f(r,u) for u in P.rs) for r in P.rs}
  self.deep={r:max(h(r,s)-h(r,s)**2/(h(r,s)+(s-1)*self.fmax[s]) for s in P.rs) for r in self.r}
  self.maxmult={}
  emax=F(7,P.d*(P.base+(sum(self.rem)+1)//2))
  for z,w in combinations(range(self.k),2):
   r,s=self.r[z],self.r[w];kmax=min(self.rem[z],self.rem[w]) if r==s else min(self.rem[z],self.rem[w],1)
   if not kmax:continue
   if (z+7,w+7) in self.pair_targets:
    p,c,e,i=self.pair_targets[z+7,w+7];R=1/h(r,s);keep=False
    for a,b,l in product((1,2) if r==3 else (1,), (1,2) if s==3 else (1,), (1,2) if r==s else (1,)):
     slope=((c+e)*(a+b)-P.c[i])/(c*e)-R*l
     const=p-R*(1-R)
     if slope==0:keep|=const==0
     elif 0<const/slope<=emax:keep=True
    if not keep:continue
   self.maxmult[z,w]=kmax
  self.stats=Counter()
 def capgate(self,chosen,rem,available):
  fixed=[[] for _ in self.r];opts=[[] for _ in self.r]
  for z,w,k in chosen:
   c=h(self.r[z],self.r[w]);fixed[z].append((w,k,c));fixed[w].append((z,k,c))
  for z,w,k in available:
   if k:opts[z].append((w,k));opts[w].append((z,k))
  # Upper bound on each hidden effective diagonal, with the indicated
  # retained neighbor grounded. Known bundles permit sharper denominators.
  upper=[self.H[w]+sum(k*c for z,k,c in fixed[w])+rem[w]*self.fmax[self.r[w]] for w in range(self.k)]
  Zcap=[]
  for z,r in enumerate(self.r):
   t=rem[z];base=self.H[z]
   for w,k,c in fixed[z]:
    den=self.H[w]+k*c+sum(kk*(cc-cc*cc/(self.r[u]*h(self.r[u],3))) for u,kk,cc in fixed[w] if u!=z)+rem[w]*self.fmax[self.r[w]]
    base+=k*(c-k*c*c/den)
   cand=[]
   for w,kmax in opts[z]:
    c=h(r,self.r[w]);kmax=min(kmax,t,rem[w])
    if kmax:
     v=max(c-k*c*c/(upper[w]+k*(c-self.fmax[self.r[w]])) for k in range(1,kmax+1));cand.extend([v]*kmax)
   cand.extend([self.deep[r]]*t);cand.sort(reverse=True);Zcap.append(base+sum(cand[:t]))
  for i in range(7):
   cap=sum(q-q*q/Zcap[z] for z,(r,n) in enumerate(self.g) if (q:=n[i]*h(self.P.b[i],r)))
   if cap<=self.P.need[i]:return False
  return True
 def shortgate(self,chosen,rem,available):
  P=self.P;A=self.A.copy();edges=self.edges.copy();ts=self.ts.copy();adj=[a.copy() for a in self.adj];active=[False]*self.k
  for z,w,k in available:
   if k and rem[z] and rem[w]:active[z]=active[w]=True
  for z,w,k in chosen:
   r,s=self.r[z],self.r[w];c=h(r,s);i,j=z+7,w+7;v=k*c;x=float(v);A[i,i]+=x;A[j,j]+=x;A[i,j]-=x;A[j,i]-=x;edges.append((i,j,v));R=1/c;ts.append((i,j,-1,R*(1-R)))
   adj[i]+=[(j,s,c)]*k;adj[j]+=[(i,r,c)]*k
  for z,r in enumerate(self.r,7):
   if r!=3:continue
   for (i,s,c),(j,t,e) in combinations(adj[z],2):
    if i==j:continue
    R=1/c;T=1/e;v=R*(1-R)+T*(1-T)-1/(c*e)
    ts.append((i,j,-1,v))
  # Undecided pairs route through a doubled star. Once a vertex has
  # no undecided retained neighbor, its unused stubs all go deeper.
  s=[F(0)]*7+[(2 if active[z] else 1)*t*self.h3[z] for z,t in enumerate(rem)]
  return energy_gate(A,P.c,edges,s,ts)
 def search(self,limit=None):
  rem=self.rem.copy();chosen=[];out=[];stats=self.stats
  def walk(available):
   stats['states']+=1
   if limit is not None and stats['states']>limit:raise RuntimeError('limit')
   available=[(z,w,min(k,rem[z],rem[w])) for z,w,k in available if rem[z] and rem[w]]
   if not self.capgate(chosen,rem,available):stats['cap']+=1;return
   if not self.shortgate(chosen,rem,available):stats['short']+=1;return
   if not available:
    stats['leaf']+=1;out.append(tuple(chosen));return
   z,w,k=min(available,key=lambda a:(min(rem[a[0]],rem[a[1]]),a[2],a[0],a[1]));rest=[x for x in available if x[:2]!=(z,w)]
   for m in range(k,-1,-1):
    if m:chosen.append((z,w,m));rem[z]-=m;rem[w]-=m
    walk(rest)
    if m:chosen.pop();rem[z]+=m;rem[w]+=m
  walk([(z,w,k) for (z,w),k in self.maxmult.items()]);return out,stats
