"""Weighted path duals with exact shift-corner minimization.
Numerical LP proposes path probabilities. All verification uses Fraction.
"""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from shift_corners98 import shift_corners
Q=10**9

@lru_cache(maxsize=4096)
def endpoint_vertices(g,M,anchor=False):
 if anchor:return [(F(0),F(0)),(M-max(y for x,y in g),)*2]
 rows=[]
 for t,y in g:rows.extend([(1-t,t,M-y),(-(1-t),-t,y)])
 V=set()
 for (a,b,c),(d,e,f) in combinations(rows,2):
  z=a*e-b*d
  if z:
   x=(c*e-b*f)/z;y=(a*f-c*d)/z
   if all(a*x+b*y<=c for a,b,c in rows):V.add((x,y))
 assert V
 return sorted(V)

class FlowBox:
 def __init__(self,mod,ass,subset=None):
  self.mod=mod;self.ass=ass;self.M=mod.M;self.D=mod.D;self.sh=[(F(0),F(0))]+[(a,b) for g,o,a,b in ass];self.graphs=[mod.anchor]+[mod.arrays[g][o] for g,o,a,b in ass];self.mids=[(a+b)/2 for a,b in self.sh];self.Wmin=1+max(F(0),max(a for a,b in self.sh)-min(b for a,b in self.sh));self.H=self.M/self.Wmin
  self.v=[(g,t,f) for g,graph in enumerate(self.graphs) for t,f in graph];V=len(self.v)
  if subset is None:subset=list(range(V))
  assert all(type(p) is int and 0<=p<V for p in subset) and len(set(subset))==len(subset) and len(subset)>=2
  self.order=sorted(subset,key=lambda p:(self.mids[self.v[p][0]]+self.v[p][1],p));self.K=len(self.order);self.corners=shift_corners(self.sh,self.D);self.ev=[endpoint_vertices(g,self.M,i==0) for i,g in enumerate(self.graphs)]
 def exact(self,P,R):
  # P and R are lists of (simple path, positive integer mass); each
  # distribution has total mass 1 after normalization. Same endpoints
  # even if actual horizontal order of endpoints reverses.
  assert P and R
  first=P[0][0][0];last=P[0][0][-1];assert first!=last
  edges={}
  for paths,sgn in ((P,1),(R,-1)):
   total=sum(w for p,w in paths);assert total>0
   for p,w in paths:
    assert type(w) is int and w>0 and len(p)>=2 and p[0]==first and p[-1]==last and all(type(i) is int and 0<=i<len(self.v) for i in p) and len(set(p))==len(p)
    for a,b in zip(p,p[1:]):
     v=edges.setdefault((a,b),[F(0),F(0)]);v[0]+=sgn*F(w,total);v[1]+=F(w,total)
  vals=[]
  for s in self.corners:
   c=F(0);C=[[F(0),F(0)] for g in self.graphs]
   for (a,b),(w,absw) in edges.items():
    i,t,f=self.v[a];j,u,h=self.v[b];dx=u-t+s[j]-s[i];c+=w*dx*(f+h)/2-self.H*absw*max(0,-dx)
    for g,x in ((i,t),(j,u)):
     C[g][0]+=w*dx*(1-x)/2;C[g][1]+=w*dx*x/2
   vals.append(c+sum(min(a*x+b*y for x,y in V) for (a,b),V in zip(C,self.ev)))
  return min(vals)
 def solve(self,edges=None,corner_set=None):
  import numpy as np
  from scipy.optimize import linprog
  from scipy.sparse import coo_matrix
  from collections import defaultdict
  K=self.K;V=self.order
  if edges is None:edges=list(combinations(range(K),2))
  else:edges=sorted(set(edges)|{(i,i+1) for i in range(K-1)})
  corners=self.corners if corner_set is None else corner_set
  E=len(edges);G=len(self.graphs);C=len(corners);n=2*E+1+C*G;z=2*E
  ia=np.array([i for i,j in edges]);ib=np.array([j for i,j in edges]);vg=np.array([self.v[p][0] for p in V]);tt=np.array([float(self.v[p][1]) for p in V]);ff=np.array([float(self.v[p][2]) for p in V]);ga=vg[ia];gb=vg[ib];ta=tt[ia];tb=tt[ib];fa=ff[ia];fb=ff[ib]
  # Unit flows on the midpoint-ordered DAG.
  ei=np.arange(E);EQi=np.concatenate([ia,ib,K+ia,K+ib]);EQj=np.concatenate([ei,ei,E+ei,E+ei]);EQv=np.concatenate([np.ones(E),-np.ones(E),np.ones(E),-np.ones(E)]);Aeq=coo_matrix((EQv,(EQi,EQj)),shape=(2*K,n)).tocsr();beq=np.zeros(2*K);beq[0]=beq[K]=1;beq[K-1]=beq[2*K-1]=-1
  # For each shift corner, lower bound the affine functional of each
  # graph's endpoint pair by an auxiliary minimum over its polygon vertices.
  ri=[];cj=[];vv=[];rhs=[]
  def row(js,vs,b=0):
   js=np.asarray(js);vs=np.asarray(vs);mask=vs!=0;ri.extend([len(rhs)]*int(mask.sum()));cj.extend(js[mask].tolist());vv.extend(vs[mask].tolist());rhs.append(b)
  for c,s in enumerate(corners):
   s=np.array(s,float);dx=tb-ta+s[gb]-s[ga];back=float(self.H)*np.maximum(0,-dx);const=dx*(fa+fb)/2
   ms=z+1+c*G+np.arange(G)
   row(np.r_[ei,E+ei,z,ms],np.r_[-const+back,const+back,1.,-np.ones(G)])
   for g,verts in enumerate(self.ev):
    mask=(ga==g)|(gb==g);jj=ei[mask];d=dx[mask]/2;g1=ga[mask]==g;g2=gb[mask]==g;t1=ta[mask];t2=tb[mask]
    for a,b in verts:
     a,b=float(a),float(b);cost=d*(g1*(a+(b-a)*t1)+g2*(a+(b-a)*t2));row(np.r_[jj,E+jj,ms[g]],np.r_[-cost,cost,1.])
  obj=np.zeros(n);obj[z]=-1;R=linprog(obj,A_ub=coo_matrix((vv,(ri,cj)),shape=(len(rhs),n)).tocsr(),b_ub=np.array(rhs),A_eq=Aeq,b_eq=beq,bounds=[(0,1)]*(2*E)+[(None,None)]*(1+C*G),method='highs')
  if not R.success:return R,None,None
  def decompose(w):
   adj=defaultdict(list);w=w.copy()
   for e,(i,j) in enumerate(edges):
    if w[e]>1e-10:adj[i].append((j,e))
   paths=[]
   while True:
    p=[0];ee=[]
    while p[-1]!=K-1:
     cand=[(w[e],j,e) for j,e in adj[p[-1]] if w[e]>1e-10]
     if not cand:break
     _,j,e=max(cand);p.append(j);ee.append(e)
    if p[-1]!=K-1:break
    mass=min(w[e] for e in ee)
    for e in ee:w[e]-=mass
    q=max(1,int(round(mass*Q)));paths.append(([V[i] for i in p],q))
   assert paths
   return paths
  P=decompose(R.x[:E]);S=decompose(R.x[E:2*E]);lb=self.exact(P,S)
  return R,lb,(P,S)
