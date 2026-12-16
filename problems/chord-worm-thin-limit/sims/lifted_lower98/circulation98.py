"""Order-independent signed-area certificates for arbitrary convex hulls.
A balanced circulation's sharp area factor is a maximum three-partition cut.
The exact verifier uses a standard-library subset recursion and Fraction.
"""
from fractions import Fraction as F
from itertools import combinations
from math import lcm
from flow98 import FlowBox
Q=10**8

def matrix(n,edges):
 assert type(n) is int and n>=3
 W=[[0]*n for _ in range(n)];seen=set()
 for i,j,w in edges:
  assert type(i) is int and type(j) is int and type(w) is int and 0<=i<j<n and w and (i,j) not in seen;seen.add((i,j));W[i][j]=w;W[j][i]=-w
 assert all(sum(r)==0 for r in W)
 return W

def cut_factor(W):
 """Exact max_A sum_{j outside A} positive(sum_{i in A} W_ij)."""
 n=len(W);assert n>=3;col=[0]*n;old=0;best=0
 for k in range(1,1<<n):
  g=k^(k>>1);diff=g^old;i=diff.bit_length()-1;sgn=1 if g&diff else -1
  row=W[i];col=[v+sgn*w for v,w in zip(col,row)]
  z=sum(v for j,v in enumerate(col) if not (g>>j)&1 and v>0)
  if z>best:best=z
  old=g
 return best

class CirculationBox(FlowBox):
 def exact_cycle(self,vertices,edges):
  assert len(vertices)>=3 and len(set(vertices))==len(vertices) and all(type(i) is int and 0<=i<len(self.v) for i in vertices)
  W=matrix(len(vertices),edges);C=cut_factor(W);assert C>0
  X=lcm(*(self.v[p][1].denominator for p in vertices),*(z.denominator for s in self.corners for z in s))
  yvals=[[f+(1-t)*a+t*b for a,b in self.ev[g]] for g,t,f in (self.v[p] for p in vertices)]
  Y=lcm(*(y.denominator for ys in yvals for y in ys));Yv=[[int(y*Y) for y in ys] for ys in yvals]
  tv=[int(self.v[p][1]*X) for p in vertices];gv=[self.v[p][0] for p in vertices]
  groups=[[p for p,g in enumerate(gv) if g==i] for i in range(len(self.graphs))];groups=[g for g in groups if g]
  best=None
  for corner in self.corners:
   s=[int(x*X) for x in corner];x=[t+s[g] for t,g in zip(tv,gv)];c=[0]*len(vertices)
   for i,j,w in edges:
    v=w*(x[j]-x[i]);c[i]+=v;c[j]+=v
   h=sum(min(sum(c[p]*Yv[p][j] for p in group if c[p]) for j in range(len(Yv[group[0]]))) for group in groups)
   if best is None or h<best:best=h
  return F(best,2*C*X*Y),C
 def solve_cycle(self,maxrounds=60):
  import numpy as np
  from scipy.optimize import linprog
  from scipy.sparse import coo_matrix
  V=self.order;n=len(V);assert 3<=n<=18
  edges=list(combinations(range(n),2));E=len(edges);G=len(self.graphs);C=len(self.corners);z=E;N=E+1+C*G;ei=np.arange(E);ia=np.array([i for i,j in edges]);ib=np.array([j for i,j in edges]);vg=np.array([self.v[p][0] for p in V]);tt=np.array([float(self.v[p][1]) for p in V]);ff=np.array([float(self.v[p][2]) for p in V]);ga=vg[ia];gb=vg[ib];ta=tt[ia];tb=tt[ib];fa=ff[ia];fb=ff[ib]
  Aeq=coo_matrix((np.r_[np.ones(E),-np.ones(E)],(np.r_[ia,ib],np.r_[ei,ei])),shape=(n,N)).tocsr();beq=np.zeros(n);ri=[];cj=[];vv=[];rhs=[]
  def row(js,vs,b=0):
   js=np.asarray(js);vs=np.asarray(vs);mask=vs!=0;ri.extend([len(rhs)]*int(mask.sum()));cj.extend(js[mask].tolist());vv.extend(vs[mask].tolist());rhs.append(b)
  for c,s in enumerate(self.corners):
   s=np.array(s,float);dx=tb-ta+s[gb]-s[ga];const=dx*(fa+fb)/2;ms=z+1+c*G+np.arange(G)
   row(np.r_[ei,z,ms],np.r_[-const,1.,-np.ones(G)])
   for g,verts in enumerate(self.ev):
    mask=(ga==g)|(gb==g);jj=ei[mask];d=dx[mask]/2;g1=ga[mask]==g;g2=gb[mask]==g;t1=ta[mask];t2=tb[mask]
    for a,b in verts:
     a,b=float(a),float(b);cost=d*(g1*(a+(b-a)*t1)+g2*(a+(b-a)*t2));row(np.r_[jj,ms[g]],np.r_[-cost,1.])
  # All singleton/singleton/rest partitions imply |w_ij|<=1. Additional
  # inequalities are separated by an exhaustive two-way subset scan.
  A=((np.arange(1<<n,dtype=np.uint32)[:,None]>>np.arange(n,dtype=np.uint32))&1).astype(float);outside=1-A
  obj=np.zeros(N);obj[z]=-1;best=None;seen=set()
  def proposal(R):
   W=[[0]*n for _ in range(n)]
   for (i,j),w in zip(edges,R.x[:E]):
    if i:W[i][j]=int(round(w*Q));W[j][i]=-W[i][j]
   for j in range(1,n):W[0][j]=sum(W[j]);W[j][0]=-W[0][j]
   ww=[(i,j,W[i][j]) for i,j in edges if W[i][j]]
   if not ww:return None
   v,c=self.exact_cycle(V,ww);return v,V,ww,c
  for it in range(maxrounds+1):
   R=linprog(obj,A_ub=coo_matrix((vv,(ri,cj)),shape=(len(rhs),N)).tocsr(),b_ub=np.array(rhs),A_eq=Aeq,b_eq=beq,bounds=[(-1,1)]*E+[(None,None)]*(1+C*G),method='highs')
   if not R.success:return R,best,it
   W=np.zeros((n,n));W[ia,ib]=R.x[:E];W[ib,ia]=-R.x[:E];Fcut=A@W;vals=(np.maximum(Fcut,0)*outside).sum(axis=1);k=int(vals.argmax())
   if vals[k]<=1+1e-8 or it==maxrounds or (-R.fun)/vals[k]>=float(self.mod.target):
    p=proposal(R)
    if p is not None and (best is None or p[0]>best[0]):best=p
    if vals[k]<=1+1e-8 or best is not None and best[0]>=self.mod.target:return R,best,it
   if -R.fun<float(self.mod.target)-1e-8:return R,best,it
   new=0
   for k in np.argpartition(vals,-min(32,len(vals)))[-min(32,len(vals)):]:
    if vals[k]<=1+1e-8:continue
    a=A[k].astype(bool);b=(~a)&(Fcut[k]>0);key=(int(k),sum(1<<j for j in range(n) if b[j]))
    if key in seen:continue
    seen.add(key);coef=(a[ia]&b[ib]).astype(int)-(a[ib]&b[ia]).astype(int);row(ei,coef,1);new+=1
   if not new:return R,best,it
  return R,best,maxrounds

if __name__=='__main__':
 for n in range(3,13):
  E=[(i,i+1,1) for i in range(n-1)]+[(0,n-1,-1)]
  assert cut_factor(matrix(n,E))==n//3
 print('cycle factors 3..12 PASS')
