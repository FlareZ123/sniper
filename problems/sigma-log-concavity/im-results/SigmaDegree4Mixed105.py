#!/usr/bin/env python3
from fractions import Fraction as F
from itertools import combinations,combinations_with_replacement
from math import comb,factorial,prod
from functools import lru_cache
from SigmaSubcubic105 import add,mul,scale,integral,exp_upper
from SigmaDegree4Local105 import types,profiles,dot,bern,one_minus_t_pow,calc

def prune(out,p):
 def prefix(v):return tuple(sum(v[:j]) for j in range(1,p))
 keep=[];ps=[]
 for v in sorted(out,key=prefix,reverse=True):
  t=prefix(v)
  if any(all(a>=b for a,b in zip(u,t)) for u in ps):continue
  keep.append(v);ps.append(t)
 return tuple(keep)
@lru_cache(None)
def combine(p,A,B):
 # A is a deep-slot hull; B lists exclusions of up to two active shallow children.
 out=set()
 # All relative alignments of shallow sets with deep sorted profile, via subsets.
 from itertools import product
 choices=[list(combinations(range(p),b)) for b in B]
 for a in A:
  for sets in product(*choices):
   w=[1-x for x in a]
   for b,s in zip(B,sets):
    s=set(s)
    for i in range(p):w[i]*=p-b if i in s else p-b-1
   z=sum(w);assert z>0;out.add(tuple(sorted((x/z for x in w),reverse=True)))
 return prune(out,p)

def mixed(p):
 shallow={};H=types(p,1);u=((F(1,p),)*p,)
 deep={a:(0,)+pr for a,pr in H.items()};deep[u]=add(deep.get(u,()),(1,-1))
 for k in range(3):
  for B in combinations_with_replacement(range(4),k):
   m=comb(2,k)*factorial(k)//prod(factorial(B.count(b)) for b in set(B));pr=scale((0,)*k+one_minus_t_pow(2-k),m)
   for b in B:pr=mul(pr,bern(3,b))
   shallow[B]=pr
 out={}
 for A,pa in deep.items():
  for B,pb in shallow.items():
   C=combine(p,A,B);out[C]=add(out.get(C,()),mul(pa,pb))
 tot=()
 for pr in out.values():tot=add(tot,pr)
 assert tot[0]==1 and not any(tot[1:]);return out
if __name__=='__main__':
 for p in (5,7):
  H=types(p,1);M=mixed(p);K=calc(p,H,M);print(p,len(M),sum(map(len,M)),K,float(K),float(exp_upper(K)),flush=True)
