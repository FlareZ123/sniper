"""Exact collision operator and support-block inversion for exchangeable counts."""
from fractions import Fraction as Q
from itertools import product,combinations
from functools import lru_cache
from collections import defaultdict,Counter
from math import factorial,prod,comb
from sympy import Matrix

@lru_cache(None)
def comps(k,c):
 if c==1:return ((k,),)
 return tuple((a,)+b for a in range(k+1) for b in comps(k-a,c-1))
def typ(a):return tuple(sorted(x for x in a if x))
def support(a):return tuple(i for i,x in enumerate(a) if x)
def fall(a,r):return prod(a-i for i in range(r))
@lru_cache(None)
def profiles(k):
 def rec(a,m):
  if len(a)==k:
   yield tuple(sorted(Counter(a).values()))
  else:
   for i in range(m+2):yield from rec(a+(i,),max(m,i))
 return Counter(rec((0,),0))
@lru_cache(None)
def rawcol(k,a):
 # a has full positive support. output b may have zero entries. coefficients H[r] / k!
 c=len(a);h={}
 for b,m in profiles(k).items():
  r=len(b);f=factorial(k)//fall(k,r)
  for colors in product(range(c),repeat=r):
   z=[0]*c;y=[0]*c
   for v,j in zip(b,colors):z[j]+=v;y[j]+=1
   val=prod(fall(a[i],y[i]) for i in range(c))
   if val and max(z)!=k:
    z=tuple(z);h.setdefault(z,[0]*(k+1))[r]+=m*f*val
 return tuple((z,tuple(v)) for z,v in h.items())
@lru_cache(None)
def col(k,n,a):
 # actual substochastic T_n column in local coordinates
 S=support(a);b=tuple(a[i] for i in S);c=len(a);d=factorial(k)*n**k;v=[fall(n,r) for r in range(k+1)]
 return {tuple(z[S.index(j)] if j in S else 0 for j in range(c)):Q(sum(x*y for x,y in zip(h,v)),d) for z,h in rawcol(k,b)}
@lru_cache(None)
def block(k,n,r):
 L=tuple(a for a in comps(k,r) if min(a)>0);T=Matrix([[Q(a==b)-col(k,n,b).get(a,0) for b in L] for a in L]);G=T.inv();return L,tuple(tuple(Q(x) for x in row) for row in G.tolist())

def fcol(k,n,a):
 c=len(a);assert min(a)>0 and c>=2
 # solve (I-T_n)g=e_a by decreasing support size
 rhs=defaultdict(Q);rhs[a]=Q(1);g={}
 for r in range(c,1,-1):
  L,G=block(k,n,r)
  for S in combinations(range(c),r):
   states=[tuple(b[S.index(j)] if j in S else 0 for j in range(c)) for b in L];y=[rhs[b] for b in states]
   x=[sum(z*v for z,v in zip(row,y)) for row in G]
   for b,v in zip(states,x):
    if not v:continue
    g[b]=v
    for z,p in col(k,n,b).items():
     if len(support(z))<r:rhs[z]+=v*p
 # exact verify residual and compute F
 test=defaultdict(Q,g);out=defaultdict(Q,g)
 for b,v in g.items():
  for z,p in col(k,n,b).items():test[z]-=v*p
  for z,p in col(k,n+1,b).items():out[z]-=v*p
 assert test[a]==1 and all(not v for z,v in test.items() if z!=a)
 return dict(out)

@lru_cache(None)
def types(k):
 def rec(left,lo):
  if left==0:yield ()
  else:
   for z in range(lo,left+1):
    for b in rec(left-z,z):yield (z,)+b
 return tuple(x for x in rec(k,1) if len(x)>=2)

def repcols(k,n):return {a:fcol(k,n,a) for a in types(k)}

if __name__=='__main__':
 import sys,time
 k,n=map(int,sys.argv[1:]);t=time.time();F=repcols(k,n)
 for a,col in F.items():print(a,len(col),float(sum(max(0,x) for x in col.values())),float(sum(max(0,-x) for x in col.values())),flush=True)
 print('sec',time.time()-t)
