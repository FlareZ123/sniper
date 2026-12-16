from fractions import Fraction as F
from itertools import combinations,permutations
from math import comb
import numpy as np
import networkx as nx
from scipy.optimize import linprog

def run(n=7):
 E=list(combinations(range(n),2)); idx={e:k for k,e in enumerate(E)};N=len(E)
 perms=list(permutations(range(n)))
 masks=np.array([[1<<idx[tuple(sorted((p[i],p[j])))] for i,j in E] for p in perms],dtype=np.int64)
 seen=np.zeros(1<<N,dtype=bool)
 rows=[sum(1<<i for i in ss) for k in (1,2,3) for ss in combinations(range(n),k)]
 subs=np.arange(1,1<<n,dtype=np.int64)
 A=((subs[None,:]&np.array(rows)[:,None])==np.array(rows)[:,None]).astype(np.int64)
 edge_rows=[[idx[(i,j)] for i,j in combinations([i for i in range(n) if r>>i&1],2)] for r in rows]
 cost=np.array([0.0]*len(subs));rho=F(64,93)
 checked=0;maxden=0;nnz=0
 for G in nx.graph_atlas_g():
  if len(G)!=n:continue
  e=[idx[tuple(sorted(edge))] for edge in G.edges()];orb=np.unique(np.bitwise_or.reduce(masks[:,e],axis=1)) if e else np.array([0])
  assert not np.any(seen[orb]);seen[orb]=True
  c=[F(1) if j in e else rho for j in range(N)]
  b=[F(15) if not es else 1+6*c[es[0]] if len(es)==1 else sum(c[j] for j in es) for es in edge_rows]
  res=linprog(cost,A_eq=A,b_eq=np.array(b,dtype=float),bounds=(0,None),method='highs')
  if not res.success:raise RuntimeError(('LP failure',e,res.message))
  w={j:F(float(x)).limit_denominator(10**7) for j,x in enumerate(res.x) if x>1e-10}
  if any(sum(w[j] for j in w if A[i,j])!=b[i] for i in range(len(rows))):
   import sympy as sp
   support=list(w); mat=sp.Matrix(A[:,support].tolist()); sol=mat.gauss_jordan_solve(sp.Matrix(b))[0]
   w={j:F(x) for j,x in zip(support,sol)}
  assert all(x>0 for x in w.values())
  assert all(sum(w[j] for j in w if A[i,j])==b[i] for i in range(len(rows)))
  maxden=max(maxden,max(x.denominator for x in w.values()));nnz+=len(w)
  checked+=1
  if checked%100==0:print(checked,maxden,nnz,flush=True)
 assert all(seen)
 print('PASS',n,checked,len(seen),nnz,maxden)
def sharpness():
 for a in range(3):
  for b in range(2):
   for c in range(5):
    z=(-12*a-16*b-12*comb(c,2)+9*comb(c,3)+16*b*c-4*b*comb(c,2)
       +12*a*c-6*a*b*c+12*comb(a,2)-12*comb(a,2)*c+12*comb(a,2)*b)
    assert z<=0
 for r in (F(0),F(1),F(64,93)):
  y=(-24*15-16*15-72*(1+6*r)+64*7+96*7+12*7+36*(3*r)
     -24*(2+r)-48*(2+r)-48*3+12*(1+2*r))
  assert y==256-372*r
 print('PASS sharpness (30 profiles and affine pairing)')
if __name__=='__main__':
 sharpness()
 run()
