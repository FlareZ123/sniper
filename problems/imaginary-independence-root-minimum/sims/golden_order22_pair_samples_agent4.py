#!/usr/bin/env python3
"""Matching-pair sample histograms and rooted extension hulls, Agent4, #587.

All local possibilities are enumerated by exact bit masks. Hull normals
are proposals only; every support bound is recomputed over the full
integer point set. The global system remains an exact necessary relaxation.
"""
import sys,inspect
from functools import lru_cache
from itertools import combinations,product
from collections import defaultdict
from math import comb,gcd
import numpy as np
from scipy.spatial import ConvexHull,QhullError

def C(n,k):
 return comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def points(l,h,w):
 # Matched K: [0,l), Q: [l,2l), unmatched K: [2l,2l+h).
 # Mark-to-core edges are variable; edges among marks are irrelevant.
 cross=[(i,l+j) for i in range(l) for j in range(l) if i!=j]+[(l+j,2*l+i)for j in range(l)for i in range(h)]
 edges=cross+[(v,2*l+h+j)for j in range(w)for v in range(2*l+h)]
 ix={e:i for i,e in enumerate(edges)}
 assert len(edges)<=20
 keys=[(A,a,b,c)for A in range(1<<w)for a in range(l+1)for b in range(l-a+1)for c in range(h+1)]
 kx={k:i for i,k in enumerate(keys)}
 allp=np.arange(1<<len(edges),dtype=np.uint32);out=np.zeros((len(allp),len(keys)),dtype=np.int16)
 for choice in product(range(3),repeat=l):
  K=[i for i,x in enumerate(choice)if x==1];Q=[l+i for i,x in enumerate(choice)if x==2];a,b=len(K),len(Q)
  for us in range(1<<h):
   U=[2*l+i for i in range(h)if us>>i&1];c=len(U)
   z=sum(1<<ix[i,j]for i in K for j in Q)+sum(1<<ix[j,i]for i in U for j in Q)
   marks=[sum(1<<ix[v,2*l+h+j]for v in K+Q+U)for j in range(w)]
   for A in range(1<<w):
    zA=z|sum(marks[j]for j in range(w)if A>>j&1)
    out[:,kx[A,a,b,c]]+=(allp&zA)==zA
 p=np.unique(out,axis=0);assert np.all(p>=0);return keys,p

@lru_cache(None)
def link_hull(l,h):
 # The virtual mark is the eligibility indicator after a clique is fixed.
 keys,allp=points(l,h,1)
 I=lambda a,b,c:keys.index((1,a,b,c))
 K=(1,0,0);Q=(0,1,0);U=(0,0,1);E=(1,1,0);J=(0,1,1);X=(1,2,0);Y=(2,1,0);Z=(1,1,1)
 pairs=[(K,Q,E),(K,Q,X),(K,Q,Y),(E,X,Y),(E,(2,0,0),(0,2,0)),
        (K,Q,J),(K,E,Z),(Q,J,(0,2,1)),(E,J,Z),(Q,U,J),(K,U,Z),
        (E,(2,0,0),Y),(E,(0,2,0),X),(E,K,Y),(E,Q,X),
        (E,(2,0,0),(2,1,0)),(J,(0,2,0),(0,2,1))]
 out=set()
 for coords in pairs:
  if any(a+b>l or c>h for a,b,c in coords):continue
  p=np.unique(allp[:,[I(*x)for x in coords]],axis=0).astype(np.int64)
  norms=set()
  for i in range(3):
   z=tuple(int(i==j)for j in range(3));norms.add(z);norms.add(tuple(-x for x in z))
  # Pair projections are always useful, even if the 3D hull is flat.
  for i,j in combinations(range(3),2):
   for a,b in combinations(np.unique(p[:,[i,j]],axis=0),2):
    d=b-a;v=[0,0,0];v[i]=int(d[1]);v[j]=-int(d[0]);g=gcd(*v)
    if g:norms.add(tuple(x//g for x in v));norms.add(tuple(-x//g for x in v))
  if len(p)>=4 and np.linalg.matrix_rank(p-p[0])==3:
   try:
    for s in ConvexHull(p.astype(float)).simplices:
     a,b,c=p[s];n=tuple(map(int,np.cross(b-a,c-a)));g=gcd(*n)
     if g:norms.add(tuple(x//g for x in n));norms.add(tuple(-x//g for x in n))
   except QhullError:pass
  for n in sorted(norms):
   # Retain exact integer supports, not floating offsets.
   assert sum(abs(x)*int(p[:,i].max())for i,x in enumerate(n))<2**60
   vals=p@np.array(n,dtype=np.int64);rhs=int(vals.max())
   # For projected-pair normals, keep only supporting lines with at
   # least two distinct exposed points; dropping cuts is harmless.
   if sum(x!=0 for x in n)==2 and len(np.unique(p[vals==rhs][:,[i for i,x in enumerate(n)if x]],axis=0))<2:continue
   out.add((tuple((coords[i],n[i])for i in range(3)if n[i]),rhs))
 return tuple(sorted(out))

def install():
 global G,B,CB,lin
 import golden_order22_global_matching_agent12 as G
 from active_solver_agent17 import Active
 B=G.B;lin=B.lin;CB=G.M.H.CB
 CB.T=sys.modules[__name__];CB.linprog=Active()
 # Branch on substantive original/refined counts first; sample histogram
 # variables are integer too, so no relaxation is declared exhausted.
 src=inspect.getsource(CB.run)
 old="i=max(range(n),key=lambda j:abs(x[j]-rounded[j]));z=floor(x[i])"
 assert src.count(old)==1
 new="i=max(range(n),key=lambda j:(abs(x[j]-rounded[j])>1e-7 and S.indices[j][0]!='pair-sample-hist',abs(x[j]-rounded[j])));z=floor(x[i])"
 exec(compile(src.replace(old,new),"pair_sample_branch.py","exec"),CB.__dict__)

def build(r,q,e):
 assert q==7 and r in (10,11)
 t=22-r-q;u=r-q;N=1<<t;captured=[]
 old=G.ns["build"]
 def capture(*args):
  ans=old(*args);captured.append(ans[-1]);return ans
 G.ns["build"]=capture
 try:S,cc,cl,moments=G.build(r,q,e)
 finally:G.ns["build"]=old
 assert len(captured)==1;profiles=captured[0]
 _,orb,omega=G.M.H.M.graph(t,e)
 groups=defaultdict(list)
 for A,O in orb.items():groups[O].append(A)
 start=len(S.rows);initial=len(S.indices)
 ranks=[(a,b,c)for a in range(q+1)for b in range(q-a+1)for c in range(u+1)]
 @lru_cache(None)
 def M(A,a,b,c):
  if min(a,b,c)<0 or a+b>q or c>u or a+b+c>r-omega[A] or b>q-omega[A]:return {}
  if a==b==c==0:return B.constant(1)
  if A==0 and b==0:return B.constant(C(q,a)*C(u,c))
  if A==0 and a==c==0:return B.constant(C(q,b))
  z=S.var(("pair-sample-moment",A,a,b,c));S.add(z,C(q,a)*C(q-a,b)*C(u,c));return z
 for A in range(N):
  for a,b,c in ranks:
   m=M(A,a,b,c)
   if not m:continue
   S.add(lin((a+1,M(A,a+1,b,c)),(-(q-a-b),m)))
   S.add(lin((b+1,M(A,a,b+1,c)),(-(q-a-b),m)))
   S.add(lin((c+1,M(A,a,b,c+1)),(-(u-c),m)))
   # Refined exact common-mark-set population, by Boolean inversion.
   S.add(lin(*[(-(-1)**((A^D).bit_count()),M(D,a,b,c))for D in range(N)if D&A==A]))
 for O,As in sorted(groups.items()):
  F=profiles[O][1]
  for j in range(r+1):
   for b in range(q+1):
    S.eq(lin((1,F(b,j)),*[(-1,M(A,j-c,b,c))for A in As for c in range(min(j,u)+1)]))
  # Link the split singleton moments to the same fixed matching populations.
  co={P:sum(P&A==A for A in As)for P in range(N)}
  for side,rk in [(0,(1,0,0)),(1,(0,1,0))]:
   S.eq(lin(*[(1,M(A,*rk))for A in As],
      *[(-co[(P,Q)[side]],S.var(("fixed-matching-type",P,Q)))for P,Q in G.pair_types(t,e)]))
  S.eq(lin(*[(1,M(A,0,0,1))for A in As],
      *[(-co[P],S.var(("fixed-unmatched-type",P)))for P in sorted(groups)]))
 # Exact histograms of all local samples. Each selected pair position is
 # consumed by at most one clique vertex, regardless of its orientation.
 specs=[(5,0,0),(4,1,0),(3,0,1),(2,0,2),(1,2,2)]
 for l,h,w in specs:
  keys,P=points(l,h,w);L=C(q,l)*C(u,h)
  for marks in combinations(range(t),w):
   tag=sum(1<<i for i in marks)
   z=[]
   for i in range(len(P)):
    x=S.var(("pair-sample-hist",l,h,tag,i));S.add(x,L);z.append(x)
   S.eq(lin(*[(1,x)for x in z]),L)
   for j,(A,a,b,c)in enumerate(keys):
    B0=sum(1<<marks[i]for i in range(w)if A>>i&1)
    m=M(B0,a,b,c);mult=C(q-a-b,l-a-b)*C(u-c,h-c)
    S.eq(lin((-mult,m),*[(int(P[i,j]),z[i])for i in range(len(P))if P[i,j]]))
  print("PAIR SAMPLES",l,h,w,"local vectors",len(P),flush=True)
 # Rooted link hulls: fix a clique of a given split rank, then sample
 # unused pair positions and unmatched vertices. A virtual mark
 # indicates adjacency to the fixed clique and all fixed real marks.
 # Choose all orbit representatives; counts are summed over the orbit.
 for O,As in sorted(groups.items()):
  if O.bit_count()>2:continue
  for a0,b0,c0 in ranks:
   if not 1<=a0+b0+c0<=r-omega[O]-2:continue
   p0=q-a0-b0;u0=u-c0;l=min(3,p0);h=min(1,u0)
   if l<2:continue
   m0=lin(*[(1,M(A,a0,b0,c0))for A in As]);total=C(p0,l)*C(u0,h)
   for terms,rhs in link_hull(l,h):
    z=[]
    for (a,b,c),coef in terms:
     mult=C(a0+a,a0)*C(b0+b,b0)*C(c0+c,c0)*C(p0-a-b,l-a-b)*C(u0-c,h-c)
     if mult:z.extend((coef*mult,M(A,a0+a,b0+b,c0+c))for A in As)
    S.add(lin((-rhs*total,m0),*z))
 print("PAIR SAMPLE SYSTEM",r,q,e,"added variables",len(S.indices)-initial,"rows",len(S.rows)-start,flush=True)
 return S,cc,cl,moments

def selftest():
 # Independently enumerate all edges and all subsets of the core in a
 # small sample; compare the full point sets, not just extrema.
 for l,h,w in [(2,0,1),(2,1,1),(1,2,2)]:
  keys,p=points(l,h,w);n=2*l+h
  K=set(range(l))|set(range(2*l,n));Q=set(range(l,2*l))
  free=[(i,j)for i,j in combinations(range(n+w),2)
    if (i<n<=j) or (i<n and j<n and ((i in K)!=(j in K)) and j-i!=l)]
  # Matched pairs are exactly (i,l+i), not all cross pairs of difference l.
  free=[(i,j)for i,j in combinations(range(n+w),2)
    if (i<n<=j) or (i<n and j<n and ((i in K)!=(j in K)) and not (i<l and j==l+i))]
  expect=set()
  for m in range(1<<len(free)):
   ed={p for k,p in enumerate(free)if m>>k&1}
   ed|=set(combinations(sorted(K),2))|set(combinations(sorted(Q),2))
   cnt={k:0 for k in keys}
   for s in range(1<<n):
    vs=[i for i in range(n)if s>>i&1]
    if not all(p in ed for p in combinations(vs,2)):continue
    a=sum(i<l for i in vs);b=sum(l<=i<2*l for i in vs);c=len(vs)-a-b
    for A in range(1<<w):
     if all((i,n+j)in ed for i in vs for j in range(w)if A>>j&1):cnt[A,a,b,c]+=1
   expect.add(tuple(cnt[k]for k in keys))
  assert expect=={tuple(map(int,row))for row in p},(l,h,w)
  print("PAIR SAMPLE SELFTEST",l,h,w,len(expect),"PASS",flush=True)
 for l,h in [(2,0),(2,1),(3,0),(3,1)]:print("LINK HULL",l,h,len(link_hull(l,h)),flush=True)

if __name__=="__main__":
 if len(sys.argv)>1 and sys.argv[1]=="--selftest":selftest();sys.exit(0)
 install();r,q,e,sec=map(int,sys.argv[1:5]);ok=CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=="--verify");sys.exit(0 if ok else 2)
