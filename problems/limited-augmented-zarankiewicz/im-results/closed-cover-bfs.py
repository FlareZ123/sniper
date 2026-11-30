"""Generate every closed column graph by successive additions of k-independent sets.

Unlike enumerating arbitrary feasible subset families (double exponential in
cover size), this directly visits the closed graphs themselves. Exact LP
dual checks are inherited from high-cover-graph-lp.py.
"""
from itertools import permutations,combinations,product
from collections import deque
from pathlib import Path
import runpy
import sys,time
from scipy.optimize import linprog
from fractions import Fraction as Q
_helpers=runpy.run_path(str(Path(__file__).with_name('closed-cover-census.py')))
model,check,target=_helpers['model'],_helpers['check'],_helpers['target']

class Census:
 def __init__(self,k,t):
  assert k>t;self.k=k;self.t=t;self.B=1<<t;self.ts=list(combinations(range(t),2));self.full=(1<<len(self.ts))-1
  self.ps={}
  for p in permutations(range(t)):
   m=tuple(sum(1<<p[j] for j in range(t) if x>>j&1) for x in range(self.B))
   z=tuple(self.ts.index(tuple(sorted((p[i],p[j])))) for i,j in self.ts);self.ps[p]=(m,z)
  self.pairmask=[sum(1<<i for i,(u,v) in enumerate(self.ts) if s>>u&1 and s>>v&1) for s in range(self.B)]
 def canon(self,c,e):
  t=self.t;sig=[(sum(c[a] for a in range(self.B) if a>>j&1),sum(bool(e>>i&1) for i,(u,v) in enumerate(self.ts) if j in (u,v))) for j in range(t)]
  groups={}
  for j,s in enumerate(sig):groups.setdefault(s,[]).append(j)
  best=None
  for l in product(*(permutations(groups[s]) for s in sorted(groups))):
   order=sum((tuple(x) for x in l),());p=[0]*t
   for j,x in enumerate(order):p[x]=j
   m,z=self.ps[tuple(p)];cc=[0]*self.B
   for a,v in enumerate(c):cc[m[a]]=v
   ee=sum(1<<z[i] for i in range(len(self.ts)) if e>>i&1);x=(tuple(cc),ee)
   if best is None or x<best:best=x
  return best
 def close(self,c,e):
  feas=[s for s in range(self.B) if not(e&self.pairmask[s]) and sum(v for a,v in enumerate(c) if a&s)<=s.bit_count()]
  ee=self.full
  for s in feas:ee&=~self.pairmask[s]
  cc=[0]*self.B
  for a,v in enumerate(c):
   if not v:continue
   co=0
   for s in feas:
    if not(a&s):co|=s
   cc[(self.B-1)^co]+=v
  return self.canon(cc,ee)
 def children(self,c,e):
  active=[(a,v) for a,v in enumerate(c) if v]
  for s in range(1,self.B):
   r=s.bit_count();ee=e&~self.pairmask[s];m=[(a,v) for a,v in active if a&s];unused=self.k-sum(v for a,v in m)
   # Exclusion choices only for classes adjacent to selected B.
   # Excluding other A has no effect on the new graph.
   cc=list(c)
   def rec(i,left):
    if i==len(m):
     if left>unused:return
     if ee==e and tuple(cc)==c:return
     yield self.close(tuple(cc),ee);return
    a,v=m[i];z=a&~s
    for w in range(min(v,left)+1):
     inc=v-w;cc[a]-=inc;cc[z]+=inc
     yield from rec(i+1,left-w)
     cc[a]+=inc;cc[z]-=inc
   yield from rec(0,r)
 def run(self,lp=True):
  c=[0]*self.B;c[-1]=self.k;root=(tuple(c),self.full);seen={root};q=deque([root]);done=0;best=Q(0);bad=0;T=target(self.k+self.t);s=time.time()
  while q:
   c,e=q.popleft();done+=1
   if lp:
    obj,E,b,A,d=model(self.k,self.t,c,e);r=linprog(obj,A_ub=A,b_ub=d,A_eq=E,b_eq=b,bounds=(0,None),method='highs');assert r.success
    v=check(obj,E,b,A,d,r)
    if v>best:best=v;print('best',best,c,e,'at',done,'time',time.time()-s,flush=True)
    if v>T:bad+=1
   for x in self.children(c,e):
    if x not in seen:seen.add(x);q.append(x)
   if done%100==0:print('at',done,'queue',len(q),'total',len(seen),'bad',bad,'best',best,'elapsed',time.time()-s,flush=True)
  print('DONE',self.k,self.t,done,bad,best,T,time.time()-s,flush=True)
  assert not bad
  return seen
if __name__=='__main__':
 assert __debug__
 k,t=map(int,sys.argv[1:]);Census(k,t).run()
