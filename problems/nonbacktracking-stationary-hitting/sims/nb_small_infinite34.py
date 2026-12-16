"""Adaptive exact interval certificate for small biconnected blocks.
A degree box [lo,hi] includes every integer degree, hi=0 means infinity.
Floating inverses only propose dyadic potentials; integer residuals certify.
"""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
from pathlib import Path
import numpy as np
import networkx as nx
from networkx.algorithms.graph_hashing import weisfeiler_lehman_graph_hash
import sys,time
S=1<<24;RA=1<<10
rho=F(16651,73260);lam=F(19147,73260)
def g(t):return t*lam if t<=3 else 1-F(1,t+1)-rho+lam
def ceil(x):return -((-x.numerator)//x.denominator)
def cdiv(a,b):return -((-a)//b)

def inverse(M):
 n=len(M);A=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
 for j in range(n):
  p=next(i for i in range(j,n) if A[i][j]);A[j],A[p]=A[p],A[j];v=A[j][j];A[j]=[x/v for x in A[j]]
  for i in range(n):
   if i!=j:
    v=A[i][j]
    if v:A[i]=[x-v*y for x,y in zip(A[i],A[j])]
 return [row[n:] for row in A]

def ralt(A):
 q=len(A);n=q-1;L=[[int(A[i].sum()) if i==j else -int(A[i,j]) for j in range(n)] for i in range(n)];G=[r+[F(0)] for r in inverse(L)]+[[F(0)]*q]
 V=np.zeros_like(A)
 for i in range(q):
  for j in range(i):
   if A[i,j]:
    r=G[i][i]+G[j][j]-2*G[i][j];assert 0<r<1;V[i,j]=V[j,i]=ceil(RA*r/(1-r))
 return V

def aug8():
 parents=[g for g in nx.graph_atlas_g() if len(g)==7];assert len(parents)==1044
 buckets=defaultdict(list)
 for parent in parents:
  old=[parent.degree(i) for i in range(7)]
  for mask in range(1<<7):
   m=mask.bit_count()
   if m<2:continue
   deg=[old[i]+((mask>>i)&1) for i in range(7)]
   if min(deg)<m:continue
   h=parent.copy();h.add_node(7);h.add_edges_from((i,7) for i in range(7) if mask>>i&1)
   if not nx.is_biconnected(h):continue
   key=weisfeiler_lehman_graph_hash(h,iterations=8,digest_size=16)
   if not any(nx.is_isomorphic(h,b) for b in buckets[key]):buckets[key].append(h)
 gs=[h for group in buckets.values() for h in group]
 Path('/tmp/a34').mkdir(parents=True,exist_ok=True)
 Path('/tmp/a34/g8all.g6').write_bytes(b''.join(nx.to_graph6_bytes(h,header=False) for h in gs));print('PASS q8 generation',len(gs),flush=True)

def caps_from_ralt(ra,Rlo,Rhi,A):
 # ra is upward-rounded unweighted alternate resistance; uniform
 # resistance maximum is an upper comparison in edge-deleted network.
 rmax=int(Rhi[A>0].max());z=ra*rmax
 return np.where(A,cdiv(S*z,np.maximum(1,z+Rlo*RA)),0)

def robust_caps(A,RL,RH,ra,v,al,ah,modified=False):
 # Solve upper harmonic exit-probability MDP with interval row weights.
 # Actual row weights are (1-a_x)/(1-a_x-a_y); monotone in both a's.
 q=len(A);ix=[i for i in range(q) if i!=v];us=np.flatnonzero(A[v]);n=len(ix);k=len(us)
 lower=(S*(S-al[:,None])//(S-al[:,None]-al[None,:]))*A
 upper=cdiv(S*(S-ah[:,None]),S-ah[:,None]-ah[None,:])*A
 if modified:lower[:,v]=upper[:,v]=S*A[:,v]
 low=lower[ix,:];high=upper[ix,:]
 reward=(np.array(ix)[None,:]==us[:,None]).astype(np.int64)
 # Each candidate policy is nonsymmetric but has strictly positive graph weights.
 weight=np.broadcast_to((low+high)[None,:,:]/(2*S),(k,n,q)).copy();H=np.zeros((k,q))
 for iteration in range(8):
  L=-weight[:,:,ix];L[:,np.arange(n),np.arange(n)]+=weight.sum(2)
  rhs=(weight[:,:,v]*reward)[:,:,None]
  H[:,ix]=np.linalg.solve(L,rhs)[:,:,0]
  diff=H[:,None,:]-H[:,ix,None];diff[:,:,v]=reward-H[:,ix]
  W=np.where(diff>0,high[None,:,:],low[None,:,:])/S
  if np.array_equal(W,weight):break
  weight=W
 P=np.rint(S*H).astype(np.int64);assert np.abs(P).max()<=2*S
 diff=P[:,None,:]-P[:,ix,None];diff[:,:,v]=S*reward-P[:,ix]
 res=np.where(diff>0,high[None,:,:],low[None,:,:])*diff
 # For actual row x, original conductance is normalized weight/(1-a_x),
 # so residual positive part is <=4/3 times the robust residual.
 # Grounded inverse entries <=q-1 (a simple path of resistances <=1).
 err=cdiv(4*(q-1)*np.maximum(0,res.sum(2)).sum(1),3*S)
 Z=np.zeros((q,q),dtype=np.int64);Z[us,:]=np.clip(P+err[:,None],0,S)
 Z[:,v]=0
 topo=caps_from_ralt(ra,RL,RH,A)[v,:]
 return np.minimum(Z,topo[:,None])

def greedy(cap,coef):
 # Each column is a root; cap and coef are scaled by S.
 ix=np.argsort(-coef,axis=0);x=np.take_along_axis(cap,ix,axis=0);y=np.take_along_axis(coef,ix,axis=0)
 rem=np.maximum(0,S-np.cumsum(x,axis=0)+x);take=np.minimum(x,rem)
 return cdiv((take*y).sum(0),S)

def interval_upper(A,ra,lo,hi,roots,cheap_only=False):
 q=len(A);al=np.array([S//int(h) if h else 0 for h in hi],dtype=np.int64);ah=cdiv(S,np.array(lo,dtype=np.int64));
 RL=S-ah[:,None]-ah[None,:];RH=S-al[:,None]-al[None,:];assert RL.min()>=S//2 and RH.max()<=S
 # Topology-only two-simplex cap. Exact intervals over all degree choices.
 x=caps_from_ralt(ra,RL,RH,A);V=[]
 for v in range(q):
  rlo=S-ah;rhi=S-al;rr=RL.copy();rh=RH.copy();rr[v,:]=rlo;rr[:,v]=rlo;rh[v,:]=rhi;rh[:,v]=rhi
  y=caps_from_ralt(ra,rr,rh,A)[v,:];xx=x[v,:]
  V.append(int(min(greedy(xx[:,None],y[:,None])[0],greedy(y[:,None],xx[:,None])[0])))
 V=np.array(V,dtype=np.int64);cheap=V.sum()-V
 if cheap_only:return cheap,None
 J=np.zeros(q,dtype=np.int64)
 for v in range(q):
  if all(a==v for a in roots):continue
  rr=RL.copy();rh=RH.copy();rr[v,:]=S-ah;rr[:,v]=S-ah;rh[v,:]=S-al;rh[:,v]=S-al
  x=robust_caps(A,RL,RH,ra,v,al,ah);y=robust_caps(A,rr,rh,ra,v,al,ah,True)
  J+=np.minimum(greedy(x,y),greedy(y,x))
 return np.minimum(J,cheap),cheap

def credit(p,d):return rho+F(1,d)+g(d-p)
def rhs_low(p,lo,hi):
 cr=[credit(int(a),int(d)) for a,d in zip(p,lo)];total=sum(cr)
 D=[g(int(a)) if h==0 or h>a else 2*lam-rho for a,h in zip(p,hi)]
 return np.array([int((total-x-y)*S//1) for x,y in zip(cr,D)],dtype=np.int64)

def exact_score(A,d,a):
 q=len(d);p=A.sum(1);J=F(0)
 for v in range(q):
  if v==a:continue
  z=[];ix=[i for i in range(q) if i!=v]
  for mod in (False,True):
   C=[[1/(1-F(1,d[i])-F(1,d[j])+(F(1,d[v]) if mod and v in (i,j) else 0)) if A[i,j] else F(0) for j in range(q)] for i in range(q)]
   L=[[sum(C[i]) if i==j else -C[i][j] for j in ix] for i in ix];G=inverse(L)
   z.append([C[v][u]*G[i][ix.index(a)] for i,u in enumerate(ix)])
  J+=sum(x*y for x,y in zip(*z))
 return sum(credit(int(p[v]),d[v]) for v in range(q) if v!=a)-(g(int(p[a])) if d[a]>p[a] else 2*lam-rho)-J

def verify(A,maxboxes=10**7):
 q=len(A);p=A.sum(1);ra=ralt(A);lo=tuple(max(4,int(x)) for x in p);hi=(0,)*q
 # Each stack entry covers a degree box and the roots not certified by an ancestor.
 stack=[(lo,hi,tuple(range(q)))];boxes=cheapn=elect=exact=eq=0;minsl=None
 while stack:
  lo,hi,roots=stack.pop();boxes+=1
  if boxes>maxboxes:raise RuntimeError(('box budget',A.tolist(),lo,hi,roots))
  rhs=rhs_low(p,lo,hi);cheap,_=interval_upper(A,ra,lo,hi,roots,True)
  roots=tuple(a for a in roots if cheap[a]>=rhs[a]);
  if not roots:cheapn+=1;continue
  J,_=interval_upper(A,ra,lo,hi,roots);roots=tuple(a for a in roots if J[a]>=rhs[a]);
  if not roots:elect+=1;continue
  if lo==hi:
   for a in roots:
    v=exact_score(A,lo,a);exact+=1
    if v<0:raise AssertionError(('COUNTEREXAMPLE',A.tolist(),lo,a,str(v)))
    if v==0:eq+=1
   continue
  # Isolate the smallest integer first; choose the widest reciprocal
  # coordinate, favoring a root with mixed zero/positive external degree.
  cand=[i for i in range(q) if hi[i]!=lo[i]]
  def score(i):
   width=1/lo[i]-(1/hi[i] if hi[i] else 0)
   return width + (0.5 if i in roots and lo[i]==p[i] else 0)
  i=max(cand,key=score)
  if hi[i]==0 and lo[i]>=12:m=2*lo[i]-1
  elif hi[i] and hi[i]-lo[i]>6:m=(lo[i]+hi[i])//2
  else:m=lo[i]
  a=list(hi);a[i]=m;b=list(lo);b[i]=m+1
  stack.append((tuple(b),hi,roots));stack.append((lo,tuple(a),roots))
 return boxes,cheapn,elect,exact,eq

def run(q,start=0,end=None):
 if q<=7:gs=[g for g in nx.graph_atlas_g() if len(g)==q and nx.is_biconnected(g)]
 else:gs=nx.read_graph6('/tmp/a34/g8all.g6')
 end=len(gs) if end is None else min(end,len(gs));st=time.time();tot=np.zeros(5,dtype=np.int64);mx=0
 for k in range(start,end):
  A=nx.to_numpy_array(gs[k],nodelist=list(range(q)),dtype=np.int64);z=verify(A);tot+=z;mx=max(mx,z[0])
  if k%20==0:print('q',q,'idx',k,'boxes',[int(x) for x in tot],'max',mx,'secs',round(time.time()-st,1),flush=True)
 print('PASS q',q,'range',start,end,'graphs',len(gs),'boxes cheap electrical exact equality',[int(x) for x in tot],'max',mx,'seconds',round(time.time()-st,1),flush=True)
if __name__=='__main__':
 if sys.argv[1]=='gen':aug8()
 else:run(int(sys.argv[1]),int(sys.argv[2]) if len(sys.argv)>2 else 0,int(sys.argv[3]) if len(sys.argv)>3 else None)
