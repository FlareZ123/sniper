#!/usr/bin/env python3
# Exact rational rank-distribution generator, no numerical dependencies.
from fractions import Fraction as F
from itertools import product
from math import lcm

def mul(p,q):
 r=[F(0)]*(len(p)+len(q)-1)
 for i,u in enumerate(p):
  for j,v in enumerate(q):r[i+j]+=u*v
 return r

def cond(group,bits,half):
 typ,ps=group; v=tuple(bits[i] for i in ps)
 if typ=='S':return [F(0),F(1)] if v==(1,) else [F(1),F(-1)]
 if typ=='E':
  if len(set(v))>1:return [F(0)]
  return [F(0),F(1)] if v[0] else [F(1),F(-1)]
 if typ=='C':
  if half==0:return [F(1),F(-2)] if sum(v)==0 else [F(0),F(1)] if sum(v)==1 else [F(0)]
  return [F(-1),F(2)] if sum(v)==2 else [F(1),F(-1)] if sum(v)==1 else [F(0)]
 if typ=='D':return [F(int(all(i==half for i in v)))]
 if typ=='T':return [F(1,2)]
 raise ValueError(group)

def probs(groups):
 assert sorted(i for _,ps in groups for i in ps)==list(range(4))
 out=[]
 for bits in product([0,1],repeat=4):
  v=F(0)
  for half in [0,1]:
   p=[F(1)]
   for g in groups:p=mul(p,cond(g,bits,half))
   lo,hi=F(half,2),F(half+1,2)
   v+=sum(a*(hi**(i+1)-lo**(i+1))/(i+1) for i,a in enumerate(p))
  assert v>=0
  if v:out.append((sum(x<<i for i,x in enumerate(bits)),v))
 assert sum(v for _,v in out)==1
 return out

# Ports 0,1 at one endpoint and 2,3 at the other.
# E: same independent rank; C: complementary independent ranks;
# D: own complementary rank; T: own equal rank, fair tie-break.
CASES=[]
def add(name,groups,cross,target):CASES.append((name,groups,cross,target))
add('singleton', [('S',(i,)) for i in range(4)],0,638000)
for typ,targets in [('E',(650000,634000)),('C',(631000,640000))]:
 for pair,target in zip([(0,1),(0,2)],targets):
  add('singleton-'+typ+('same' if pair==(0,1) else 'cross'),[(typ,pair)]+[('S',(i,)) for i in range(4) if i not in pair],0,target)
for t,u,targets in [('E','E',(662000,630500)),('E','C',(644000,636000)),('C','C',(623000,642000))]:
 for pairs,target in zip([((0,1),(2,3)),((0,2),(1,3))],targets):
  add('singleton-'+t+u+('same' if pairs[0]==(0,1) else 'cross'),[(t,pairs[0]),(u,pairs[1])],0,target)
add('endpoint-E',[('D',(0,2)),('E',(1,3))],1,632000)
add('endpoint-C',[('D',(0,2)),('C',(1,3))],1,636000)
add('endpoint-S',[('D',(0,2)),('S',(1,)),('S',(3,))],1,635000)
add('closure-even',[('D',(0,2,1)),('S',(3,))],1,640000)
add('closure-odd',[('D',(0,2)),('T',(1,)),('S',(3,))],1,628700)
add('interior',[('D',(0,1,2,3))],3,642000)
add('odd-cycle-special',[('E',(0,2)),('E',(1,3))],3,625000)

if __name__=='__main__':
 print('std::vector<Case> cases={')
 for name,groups,cross,target in CASES:
  pp=probs(groups);L=lcm(*(v.denominator for _,v in pp));terms=','.join('{%d,%d}'%(mask,int(w*L)) for mask,w in pp)
  print('{"%s",%d,%d,%d,{%s}},'%(name,cross,target,L,terms))
 p=dict(probs([('E',(0,2)),('S',(1,)),('S',(3,))]));q=dict(probs([('D',(0,2)),('S',(1,)),('S',(3,))]))
 v={m:F(5,8)*p.get(m,0)+F(3,8)*q.get(m,0) for m in set(p)|set(q)}
 L=lcm(*(x.denominator for x in v.values()));terms=','.join('{%d,%d}'%(m,int(w*L)) for m,w in sorted(v.items()))
 print('{"endpoint-mixed",1,632200,%d,{%s}},'%(L,terms))
 print('};')
 # Exact product-charge accounting.
 P=F(632121,10**6);C=F(992,1000);E=F(998,1000);D=F(642,1000);O=F(6287,10000);K=F(625,1000)
 assert F(631,1000)>=P*C and F(623,1000)>=P*C*C
 assert F(6305,10000)>=P*E*E and F(632,1000)>=P*E
 assert (D/P)**2*C*C>=1 # long even path pays at most two C groups
 assert (D/P)*E*E>=1 # odd open path pays at most two E groups
 assert (D/P)*(O/P)**2*E>=1 # odd closed path pays at most one E group
 assert (D/P)**4*(K/P)**3>=1 # odd cycle length >=7

 assert F(638,1000)**25*F(631,1000)**30*F(623,1000)**9>=P**64
 assert F(638,1000)**5*F(631,1000)**3>=P**8
 assert F(631,1000)**5*F(623,1000)**3>=(P*C)**8
 from math import factorial
 assert sum(F(1,factorial(k)) for k in range(13))+F(14,13*factorial(13)) < 1/(1-P)
