"""Optional certificate discovery with SciPy/SymPy. Exact check is separate.
Input: finite sieve residual list (q p); output: sparse integer LP minorants and remaining q p.
"""
from functools import lru_cache
from math import prod
import sys,json
import numpy as np
from scipy.optimize import linprog
from sympy import factorint

@lru_cache(None)
def minorant(ps,good,split):
 r=len(ps); size=1<<r
 mask=list(range(size)); Q=prod(p-1 for p in ps)
 A=[]
 for x in range(1,size):
  a=[prod(1.0 if x>>i&1 else -1/(p-1) for i,p in enumerate(ps) if s>>i&1) for s in mask[1:]]
  A.append(a)
 A=np.asarray(A); w=np.asarray([4.0+(0.02 if split else 0) if s&~good==0 else 6.0 for s in mask[1:]])
 res=linprog(np.r_[w,w],A_ub=np.c_[A,-A],b_ub=-np.ones(size-1),bounds=(0,None),method='highs')
 if not res.success:raise RuntimeError(res.message)
 scale=1<<35
 coeff=[int(round(x*scale)) for x in res.x[:size-1]-res.x[size-1:]]
 maxbad=max(sum(c*prod((p-1 if x>>i&1 else -1) if s>>i&1 else p-1 for i,p in enumerate(ps)) for s,c in enumerate(coeff,1)) for x in range(1,size))
 c0=(-maxbad)//Q
 U=sum(abs(c)*(4 if s&~good==0 else 6) for s,c in enumerate(coeff,1));V=2*split*sum(abs(c) for s,c in enumerate(coeff,1) if s&~good==0)
 return c0,tuple(coeff),U,V

def check(q,p):
 ps=tuple(sorted(set(factorint(q-1))|set(factorint(q*q+q+1))))
 good=sum(1<<i for i,l in enumerate(ps) if (q*q+q+1)%l==0)
 split=int(q%3==1); c0,coeff,U,V=minorant(ps,good,split)
 N=q+1-2*split; X=N*c0-V
 passed=c0>0 and X>0 and X*X>q*U*U
 return passed,[q,p,c0,[[s,c] for s,c in enumerate(coeff,1) if c]]

if __name__=='__main__':
 data=[tuple(map(int,l.split())) for l in open(sys.argv[1]) if l.strip()]; good=[];bad=[]
 for q,p in data:
  ok,rec=check(q,p)
  if ok:good.append(rec)
  else:bad.append((q,p))
 json.dump(good,open(sys.argv[2],'w'),separators=(',',':'))
 with open(sys.argv[3],'w') as f:
  for q,p in bad:f.write(f'{q} {p}\n')
 print('total',len(data),'accepted',len(good),'remaining',len(bad),'proper-powers',sum(q!=p for q,p in bad),'max',max(q for q,p in bad))
