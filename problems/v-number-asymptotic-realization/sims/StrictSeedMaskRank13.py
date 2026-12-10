from itertools import combinations,product,permutations
from collections import defaultdict,Counter
from scipy.optimize import linprog
import numpy as np
from fractions import Fraction
from math import lcm
patterns=[(3,5,10,13,14),(3,5,7,10,13,14),(3,5,11,13,14),(3,5,6,11,13,14),(3,7,11,13,14),(3,5,7,11,13,14),(3,5,6,7,11,13,14),(3,5,7,10,11,13,14),(3,7,11,12,13,14)]
def r(s,t):return (s&t).bit_count()
def forced(s,t):return r(s,t)<=1
def pairs(T):return list(combinations(T,2))
def tris(T):return list(combinations(T,3))
def E(s,t):return ('e',)+tuple(sorted((s,t)))
def N(s):return ('n',s)
def F(s,t,u):return ('f',)+tuple(sorted((s,t,u)))
class LP:
 def __init__(self):self.keys=[];self.rows=[];self.rhs=[];self.labels=[]
 def le(self,terms,b,lab):
  a=defaultdict(int)
  for k,c in terms:a[k]+=c
  self.rows.append(dict(a));self.rhs.append(b);self.labels.append(lab)
  for k in a:
   if k not in self.keys:self.keys.append(k)
 def eq(self,terms,b,lab):self.le(terms,b,lab+'+');self.le([(k,-c) for k,c in terms],-b,lab+'-')
 def solve(self,objective=None):
  A=np.array([[a.get(k,0) for k in self.keys]for a in self.rows],dtype=int); b=np.array(self.rhs,dtype=int)
  obj=np.zeros(len(self.keys)) if objective is None else np.array([objective.get(k,0) for k in self.keys])
  z=linprog(obj,A_ub=A,b_ub=b,bounds=(0,None),method='highs')
  return z,A,b

def make(T,large,directions):
 T=tuple(T)+(15,);P=pairs(T);Tri=tris(T)
 lp=LP();mn={s:2 if s in large else 1 for s in T}
 # n_S positive; singleton cases exact.
 for s in T:
  lp.le([(N(s),-1)],-mn[s],f'n{s} >= {mn[s]}')
  if s not in large:lp.le([(N(s),1)],1,f'n{s} <= 1')
 # mask group cross-edge constraints
 for s,t in P:
  e=E(s,t);rr=r(s,t)
  if rr<=1:
   if s not in large:lp.eq([(e,1),(N(t),-1)],0,f'force {s},{t} singleton')
   elif t not in large:lp.eq([(e,1),(N(s),-1)],0,f'force {s},{t} singleton')
   else:lp.le([(e,-1),(N(s),2),(N(t),2)],4,f'force {s},{t} both large')
  else:
   lp.le([(e,1),(N(s),-1),(N(t),-1)],-1,f'pair forest {s},{t}')
   if s not in large:lp.le([(e,1),(N(t),-1)],0,f'edge cap {s},{t}')
   if t not in large:lp.le([(e,1),(N(s),-1)],0,f'edge cap {s},{t}')
   both=[u for u in T if u not in (s,t) and forced(s,u) and forced(t,u)]
   if any(s&t&u for u in both) or any(forced(u,v) for u,v in combinations(both,2)):
    lp.le([(e,1)],0,f'forbidden {s},{t} K4')
 # min degree in each q link for each group
 for q in range(4):
  Q=[s for s in T if s>>q&1]
  for s in Q:lp.le([(N(s),2)]+[(E(s,t),-1)for t in Q if s!=t],0,f'link deg {q}:{s}')
 # pair forests
 for q,w in combinations(range(4),2):
  Q=[s for s in T if s>>q&1 and s>>w&1]
  lp.le([(E(s,t),1)for s,t in pairs(Q)]+[(N(s),-1)for s in Q],-1,f'common forest {q},{w}')
 # actual distinct-mask triangle count. Triangle with common q impossible;
 # if at least two forced edges, all quotient triangles lift.
 good=[]
 for s,t,u in Tri:
  nforce=sum(forced(a,b) for a,b in pairs((s,t,u)))
  if s&t&u:continue
  if nforce==0:raise ValueError((s,t,u))
  f=F(s,t,u);good.append((s,t,u))
  if nforce==3:
   if all(a in large for a in (s,t,u)):return None
   for a,b,c in [(s,t,u),(t,s,u),(u,s,t)]:
    if a not in large:lp.eq([(f,1),(E(b,c),-1)],0,f'forced triangle {s},{t},{u} with singleton {a}')
    else:lp.le([(f,-1),(E(b,c),2)],0,f'forced triangle {s},{t},{u} large {a}')
  elif nforce==2:
   a,b=next((a,b)for a,b in pairs((s,t,u)) if not forced(a,b));c=next(v for v in (s,t,u)if v not in (a,b))
   terms=[(f,-1),(E(a,b),mn[c])]
   if c not in large:lp.eq(terms,0,f'two-force triangle {s},{t},{u}')
   else:lp.le(terms,0,f'two-force triangle {s},{t},{u}')
 # every force edge needs external triangle witnesses
 for s,t in P:
  if not forced(s,t):continue
  lp.le([(E(s,t),2-r(s,t))]+[(F(*tri),-1)for tri in good if s in tri and t in tri],0,f'edge codegree {s},{t}')
 # no common-forced type -> at least one side individually covered
 for s,t,side in directions:
  if side==0: lp.le([(N(s),1)]+[(E(s,u),-1)for u in T if u not in (s,t) and forced(t,u) and not forced(s,u) and not (s&t&u)],0,f'cover {s} against {t}')
  else: lp.le([(N(t),1)]+[(E(t,u),-1)for u in T if u not in (s,t) and forced(s,u) and not forced(t,u) and not (s&t&u)],0,f'cover {t} against {s}')
 # rank direct-sum; all components retain each colour
 lp.le([(E(s,t),r(s,t)-1)for s,t in P]+[(F(*tri),1)for tri in good]+[(N(s),-(s.bit_count()-1))for s in T],-3,'direct sum homology')
 return lp

def get_dirs(T):
 T=T+(15,)
 ds=[]
 for s,t in pairs(T):
  if r(s,t)!=1:continue
  if any(forced(s,u) and forced(t,u) and not(s&t&u) for u in T if u not in (s,t)):continue
  opts=[]
  if any(forced(t,u) and not forced(s,u) and not(s&t&u) for u in T if u not in (s,t)):opts.append((s,t,0))
  if any(forced(s,u) and not forced(t,u) and not(s&t&u) for u in T if u not in (s,t)):opts.append((s,t,1))
  ds.append(opts)
 return list(product(*ds))


# Enumerate mask supports modulo relabeling of Q, independently of the table.
def support_patterns():
 S=[s for s in range(1,15) if s.bit_count()>=2];out=[]
 P=list(permutations(range(4)))
 def perm(s,p):return sum(1<<p[i] for i in range(4) if s>>i&1)
 for m in range(1<<len(S)):
  T=tuple(s for i,s in enumerate(S) if m>>i&1)
  if not any(s.bit_count()==2 for s in T):continue
  if any(not any(s>>i&1 and not s>>j&1 for s in T) for i in range(4) for j in range(4) if i!=j):continue
  if any(all(forced(s,t) for s,t in pairs(Q)) for Q in combinations(T,4)):continue
  if any(all(forced(s,t) for s,t in pairs(Q)) and Q[0]&Q[1]&Q[2] for Q in tris(T)):continue
  if min(tuple(sorted(perm(s,p) for s in T)) for p in P)==T:out.append(T)
 return sorted(out)

# Floating LP is only a certificate finder. Every exclusion below requires
# an exact nonnegative INTEGER combination with nonnegative LHS columns and
# strictly negative RHS; no LP status alone can exclude any system.
def certify(A,b):
 z=linprog(np.ones(len(b)),A_ub=np.vstack((-A.T,b)),b_ub=np.r_[np.zeros(A.shape[1],dtype=int),-1],bounds=(0,None),method='highs')
 assert z.success,z.message
 for cap in [100,10000,1000000,100000000]:
  q=[Fraction(float(x)).limit_denominator(cap) for x in z.x]
  d=lcm(*(x.denominator for x in q));y=[int(x*d) for x in q]
  if min(y)>=0 and sum(int(v)*w for v,w in zip(b,y))<0 and all(sum(int(A[i,j])*y[i] for i in range(len(b)))>=0 for j in range(A.shape[1])):return y
 raise ValueError('inexact dual')

if __name__=='__main__':
 assert support_patterns()==sorted(patterns)
 total=Counter();survivors=[]
 for i,T in enumerate(patterns):
  cnt=Counter();examples=[]
  for flag in product((0,1),repeat=len(T)+1):
   large={s for s,b in zip(T+(15,),flag) if b}
   for dirs in get_dirs(T):
    lp=make(T,large,dirs)
    if lp is None:cnt['octahedron']+=1;continue
    z,A,b=lp.solve({N(s):1 for s in T+(15,)})
    if z.status==2:
     certify(A,b);cnt['exact']+=1
    else:
     assert z.success;cnt['survivors']+=1;examples.append(tuple(sorted(large)));survivors.append((i,tuple(sorted(large))))
  total.update(cnt);print(i,T,dict(cnt),'survivors',examples,flush=True)
 assert total==Counter(exact=957,octahedron=256,survivors=3)
 assert survivors==[(4,(7,11,13,14)),(4,(7,11,13,14,15)),(8,(7,11,13,14,15))]
 print('PASS',dict(total))
