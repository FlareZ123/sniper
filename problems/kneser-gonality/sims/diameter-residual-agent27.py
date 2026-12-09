"""Finite high-rank residual certificates and exact diameter-two witness.
Requires residual-k56-agent27.py alongside (or local kn_residual_k56_agent27.py).
"""
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import importlib.util
import sys
p=Path(__file__).with_name('residual-k56-agent27.py')
if not p.exists():p=Path(__file__).with_name('kn_residual_k56_agent27.py')
spec=importlib.util.spec_from_file_location('residual',p);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
C=m.C;mu=Q(1,10)

def harmonics(n,k):
 w=[C(k,j)*C(n-k,k-j) for j in range(k+1)];ps=[]
 for i in range(k+1):
  p=[Q(C(j,i)) for j in range(k+1)]
  for v in ps:
   a=sum(x*y*z for x,y,z in zip(w,p,v))/sum(x*y*y for x,y in zip(w,v))
   p=[x-a*y for x,y in zip(p,v)]
  ps.append(p)
 return [[x/p[-1] for x in p] for p in ps]

def diameter2():
 # On the 9-slice of 20 points (complements of 11-subsets),
 # a_7,a_8 are ordered-pair counts divided by family size.
 H=harmonics(20,9);u,v=Q(3432,47),Q(1617,47)
 assert all(-u*H[7][j]-v*H[8][j]==1 for j in (7,8))
 B=1+u+v;assert B<109
 print('diameter-two cardinality bound',B,flush=True)

def cert(n,k,D,low=None):
 q=m.q_cut(n,k);alpha=C(n-1,k-1);target=alpha-q+2
 count=m.edge_psd(n,k,D,mu)
 a=(1<<k)-1;b=a<<k;s=Q(2*((q-1)**2//4),q-1)
 H=m.quotient_bound(n,k,(a,b),D,mu)
 if low is None:
  B=(D+s)*H;assert B<target,(n,k,B,target)
  print('edge',n,k,q,D,count,B.__ceil__(),target,flush=True);return
 assert (n,k)==(31,11) and low==145 and q==326
 B=(D+low)*H;assert B<target
 print('low average',n,k,q,D,count,B.__ceil__(),target,flush=True)
 # If maximum average degree exceeds 145, some vertex has >=146 neighbors.
 # Diameter <=2 would force at most 108 neighbors by diameter2().
 # A pair of neighbors therefore has distance >=3, intersection <=k-3.
 for j in range(max(1,3*k-n),k-2):
  c=(1<<j)-1|((1<<(k-j))-1)<<(2*k)
  assert c.bit_count()==k and not c&b and (c&a).bit_count()==j and c<1<<n
  B=(D+s)*m.quotient_bound(n,k,(a,b,c),D,mu)
  assert B<target,(j,B,target)
  print('far path',j,B.__ceil__(),target,flush=True)

if __name__=='__main__':
 if len(sys.argv)>1:cert(*map(int,sys.argv[1:]))
 else:
  diameter2();cert(31,11,92180,145)
  for k,n,D in [(7,20,903),(8,23,3384),(9,26,12761),(10,29,48373),(11,32,184196)]:cert(n,k,D)
 print('All exact tests passed.',flush=True)
