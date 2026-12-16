# Seven-spoke specialization of the preceding six-spoke rational certificate.
"""Fast numerical witness proposal, exact rational energy verification."""
from fractions import Fraction as F
from count import h,phi,f
from refine import cubic_g
from structgate import pair0
from itertools import combinations
import numpy as np

class FastShort:
 def __init__(self,P):
  self.P=P;self.base=[];self.ts=[]
  self.c=P.c;self.cf=np.array([float(x) for x in P.c]);self.h3=[h(b,3) for b in P.b]
  self.A0=np.diag(self.cf)
  for i in range(7):self.ts.append((i,None,1,P.g[i][0]))
  for i,j in combinations(range(7),2):
   if P.w[i][j]:
    z=P.w[i][j]*h(P.b[i],P.b[j]);self.base.append((i,j,z));v=float(z);self.A0[i,i]+=v;self.A0[j,j]+=v;self.A0[i,j]-=v;self.A0[j,i]-=v
    R=1/h(P.b[i],P.b[j]);t=R*(1-R);self.ts.extend(((i,j,-1,t),(i,j,1,2*(P.g[i][0]+P.g[j][0])-t)))
  self.cache={};self.paircache={}
 def data(self,r,n):
  key=(r,n)
  if key in self.cache:return self.cache[key]
  P=self.P;gs=[];edges=[];targets=[]
  if any(n[i] and P.b[i]==3 for i in range(7)):gs.append(cubic_g(P.d,r,1,3,1)[0])
  for i,q in enumerate(n):
   if not q:continue
   rr=1/h(P.b[i],r);rv=rr*(1-rr);gs.append(P.g[i][0]+rv);edges.append((i,q/rr));targets.append((i,-1,-1,rv))
   if P.t[i]==1:
    rhs=1-P.a-F(1,P.b[i])
    for j in range(7):
     if P.w[i][j]:
      hij=h(P.b[i],P.b[j]);rij=1/hij;rhs-=P.w[i][j]*hij*(P.g[i][0]-P.g[j][0]+rij*(1-rij))/2
    gs.append(P.g[i][0]+rv-2*rhs*rr)
  if r==sum(n) and all(not n[i] or P.b[i]!=r for i in range(7)):
   H=sum(q*h(P.b[i],r) for i,q in enumerate(n) if q)
   gs.append((2+sum(q*(h(P.b[i],r)*P.g[i][0]-F(1,P.b[i])-F(1,r)) for i,q in enumerate(n) if q))/H)
  targets.append((-1,None,1,min(gs)))
  if r==3:
   for i,j in combinations([i for i in range(7) if n[i]],2):
    hi=h(3,P.b[i]);hj=h(3,P.b[j]);Ri=1/hi;Rj=1/hj
    targets.append((i,j,-1,Ri*(1-Ri)+Rj*(1-Rj)-1/(hi*hj)))
  self.cache[key]=(edges,targets,2*(r-sum(n))*h(r,3));return self.cache[key]
 def gate(self,g,remaining):
  P=self.P;N=7+len(g);A=np.zeros((N,N));A[:7,:7]=self.A0;edges=self.base.copy();ts=self.ts.copy();s=[remaining[i]*self.h3[i] for i in range(7)]
  for z,(r,n) in enumerate(g,7):
   ed,tt,sz=self.data(r,n);s.append(sz)
   for i,v in ed:
    edges.append((i,z,v));x=float(v);A[i,i]+=x;A[z,z]+=x;A[i,z]-=x;A[z,i]-=x
   for i,j,sgn,t in tt:ts.append((z if i==-1 else i,z if j==-1 else j,sgn,t))
  for i in range(7):
   if P.b[i]!=3:continue
   nei=[(j,P.b[j]) for j in range(7) if P.w[i][j]]+[(7+z,r) for z,(r,n) in enumerate(g) if n[i]]
   if len(nei)==2:
    (z,r),(w,t)=nei;key=(r,t)
    if key not in self.paircache:self.paircache[key]=pair0(h(3,r),h(3,t))
    ts.append((z,w,-1,self.paircache[key]))
  return energy_gate(A,self.c,edges,s,ts)

def energy_gate(A,c,edges,s,ts):
 sf=np.array([float(x) for x in s]);S=float(sf.sum())
 if S:A+=np.diag(sf)-np.outer(sf,sf)/S
 try:Q=np.linalg.inv(A)
 except np.linalg.LinAlgError:return True
 for i,j,sgn,t in ts:
  est=Q[i,i] if j is None else Q[i,i]+Q[j,j]+2*sgn*Q[i,j]
  if est<float(t)-1e-10:continue
  v=Q[:,i] if j is None else Q[:,i]+sgn*Q[:,j];w=[int(round(x*10**7)) for x in v];dot=w[i] if j is None else w[i]+sgn*w[j]
  den=sum(ci*w[k]**2 for k,ci in enumerate(c))+sum(v*(w[x]-w[y])**2 for x,y,v in edges)
  S0=sum(s)
  if S0:den+=sum(v*w[k]**2 for k,v in enumerate(s))-sum(v*w[k] for k,v in enumerate(s))**2/S0
  if den>0 and F(dot*dot)>=t*den:return False
 return True

# Refined bound on each first-layer hidden effective diagonal, no direct hidden edges fixed.
def second_cap(P,g):
 rem=[r-sum(n) for r,n in g];H=[sum(q*h(P.b[i],r) for i,q in enumerate(n) if q) for r,n in g]
 fmax={r:max(f(r,u) for u in P.rs) for r in P.rs}
 Zcap=[]
 for z,(r,n) in enumerate(g):
  t=rem[z];opts=[]
  for w,(s,m) in enumerate(g):
   if w==z or not rem[w]:continue
   kmax=min(t,rem[w]) if r==s else min(t,rem[w],1)
   if kmax:
    c=h(r,s);v=max(c-k*c*c/(H[w]+k*c+(rem[w]-k)*fmax[s]) for k in range(1,kmax+1));opts.extend([v]*kmax)
  deep=max(h(r,s)-h(r,s)**2/(h(r,s)+(s-1)*fmax[s]) for s in P.rs)
  # k/[k*c+(s-k)*fmax] is increasing in k: use k=1 for all deep stubs.
  opts.extend([deep]*t);opts.sort(reverse=True);Zcap.append(H[z]+sum(opts[:t]))
 for i in range(7):
  cap=P.D[i]
  for z,(r,n) in enumerate(g):
   if n[i]:
    q=n[i]*h(P.b[i],r);cap+=q-q*q/Zcap[z]
  if cap<=P.need[i]+P.D[i]:return False
 return True
