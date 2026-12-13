#!/usr/bin/env python3
"""Exact local T=17 feasibility and rational dual. Python standard library only."""
from itertools import combinations,permutations,product
from functools import lru_cache
from collections import Counter
from fractions import Fraction
from math import factorial
V=tuple(range(5)); O5=list(permutations(V)); E3=[e for s in combinations(V,3) for e in permutations(s)]
M=[sum(1<<i for i,L in enumerate(O5) if L.index(a)<L.index(b)<L.index(c)) for a,b,c in E3]
IDX={e:i for i,e in enumerate(E3)}

def reps(q):
 todo=set(); p=27-4*q
 for I in combinations(range(10),q):
  for ch in product(range(6),repeat=q):
   J=tuple(i*6+j for i,j in zip(I,ch));m=0
   for j in J:m|=M[j]
   if m.bit_count()>=120-5*p:todo.add(J)
 n=len(todo);out=[]
 relab=[tuple(IDX[tuple(P[v] for v in e)] for e in E3) for P in O5]
 rev=tuple(IDX[e[::-1]] for e in E3)
 while todo:
  J=min(todo);out.append(J)
  for P in relab:
   K=tuple(sorted(P[j] for j in J));todo.discard(K);todo.discard(tuple(sorted(rev[j] for j in K)))
 return n,out

X=tuple(range(32));ALL=(1<<32)-1
def mask(v):return sum(1<<x for x in v)
def pats(e,b):return sum(1<<x for x in X if x&e==b)
def mono(e):
 vs=tuple(v for v in V if e>>v&1)
 return sum(pats(e,mask(vs[i:])) for i in range(len(vs)+1))
SUP4=tuple(mask(e) for e in combinations(V,4))
SUP3=tuple(mask(e) for e in combinations(V,3))
ANCH4={e:mono(e) for e in SUP4}
CUBE4={e:tuple(pats(e,b) for b in range(32) if b&e==b and not(pats(e,b)&ANCH4[e])) for e in SUP4}
ANCH3={e:mono(e) for e in SUP3}
SH={3:[],5:[SUP4]}
for P in combinations(V,2):
 Q=tuple(v for v in V if v not in P)
 SH[3].append(tuple(mask(P+r) for r in combinations(Q,2)))
COS={}
for HH in SH.values():
 for H in HH:
  C={0}|{s for s in range(1,32) if sum(e&s==s for e in H)%2}
  assert len(C)==16 and {a^b for a in C for b in C}==C
  W=[x for x in X if all((x&s).bit_count()%2==0 for s in C)];assert len(W)==2
  COS[H]=tuple(sorted({sum(1<<(x^w) for w in W) for x in X if 0 not in {x^w for w in W} and 31 not in {x^w for w in W}}))

# Residual count >=1 and >=2 bitsets.
def take(R1,R2,m):
 if m&~R1:return None
 return ((R1&~m)|(R2&m),R2&~m)

@lru_cache(maxsize=500000)
def fill(H,R1,R2):
 if not H:return not R1 and not R2
 best=None
 for e in H:
  opts=[m for m in CUBE4[e] if not(m&~R1)]
  if not opts:return False
  if best is None or len(opts)<len(best[1]):best=(e,opts)
  if len(opts)==1:break
 e,opts=best;rest=tuple(f for f in H if f!=e)
 for m in opts:
  r=take(R1,R2,m)
  if fill(rest,*r):return True
 return False

@lru_cache(maxsize=200000)
def feasible(t,u,once,twice):
 out=[]
 for H in SH[t]:
  for C in COS[H]:
   if twice&~C:continue
   R1=(ALL^once)|((once^twice)&C);R2=(ALL^once)&C
   if u:
    if fill(H,R1,R2):out.append(H);break
   else:
    ok=False
    for e in H:
     m=ANCH4[e];r=take(R1,R2,m)
     if r is not None and fill(tuple(f for f in H if f!=e),*r):ok=True;break
    if ok:out.append(H);break
 return tuple(out)

@lru_cache(maxsize=100000)
def local(es,t,u):
 once=twice=0
 for e in es:
  desc=[i for i in range(2) if e[i]>e[i+1]]
  s=mask(e)
  if not desc:m=ANCH3[s]
  elif len(desc)==1:m=pats(s,mask(e[desc[0]+1:]))
  else:raise AssertionError('inactive')
  if twice&m:return ()
  twice|=once&m;once|=m
 if twice.bit_count()>2:return ()
 return feasible(t,u,once,twice)

def check(J,q):
 triples=[E3[j] for j in J];possible=[]
 for L in O5:
  r={v:i for i,v in enumerate(L)};opts=[]
  for rev in (False,True):
   es=[tuple((4-r[x]) if rev else r[x] for x in e) for e in triples]
   u=sum(e[0]<e[1]<e[2] for e in es);w=sum(e[0]>e[1]>e[2] for e in es)
   if u>1 or w>1:continue
   t=13-2*q+2*(w-u)
   if t not in SH:continue
   act=tuple(sorted(e for e in es if not e[0]>e[1]>e[2]));union=set(v for e in act for v in e)
   if len(union)==5:
    if local(act,t,u):opts.append(True)
   else:
    assert len(union)==4
    a=sorted(union)
    for gap in V:
     mp={x:y for x,y in zip(a,[v for v in V if v!=gap])}
     ee=tuple(sorted(tuple(mp[x] for x in e) for e in act))
     if local(ee,t,u):opts.append(True);break
  possible.append(bool(opts))
 return sum(possible)

def check_pair():
 from check_mixed_endpoint88 import rel_orders,ranks,between
 for r in range(3):
  Ls=ranks(6-r);first=[between((0,1,2),L) for L in Ls]
  assert all(6*sum(a and between(e,L) for a,L in zip(first,Ls))<=len(Ls) for e in rel_orders(3,r))

def compositions(t,k):
 if k==1:yield (t,);return
 for a in range(t+1):
  for b in compositions(t-a,k-1):yield (a,)+b

def four_core():
 rows=[(0,(2,3),2),(1,(0,),1),(1,(0,2),2),(1,(0,3),1),
 (1,(0,4),1),(1,(2,4),2),(1,(3,4),1),(2,(0,),1),
 (2,(0,2),1),(2,(0,3),2),(2,(0,4),1),(2,(2,4),3),
 (3,(2,3),2),(4,(0,2),2),(4,(0,3),2),(4,(0,4),2),
 (4,(2,4),2),(5,(2,3),2),(6,(2,3),2),(7,(0,),1),
 (7,(0,2),1),(7,(0,3),2),(7,(0,4),1),(7,(2,4),3)]
 V=tuple(range(4));T=((0,1,2),(1,0,3),(3,2,0),(2,3,1))
 O=[L for L in permutations(V) if not any(all(L.index(a)<L.index(b) for a,b in zip(e,e[1:])) for e in T)]
 assert len(O)==8 and sum(w for _,_,w in rows)==40
 for r in range(5):
  for core in permutations(V,r):
   for cs in compositions(4-r,r+1):
    z=Fraction(0)
    for i,p,w in rows:
     L=O[i]
     if any(L.index(a)>=L.index(b) for a,b in zip(core,core[1:])):continue
     cuts=[-1]+[L.index(a) for a in core]+[4];f=Fraction(1)
     for a,b,c in zip(cuts,cuts[1:],cs):
      f*=Fraction(sum(a<g<=b for g in p),len(p))**c/Fraction(factorial(c))
     z+=w*f
    assert z<=3+5*int(r==4),(core,cs,z)
 assert 40-5>3*11

if __name__=='__main__':
 check_pair();four_core()
 for q in (4,5):
  n,Js=reps(q);assert (n,len(Js))=={4:(92160,404),5:(27288,119)}[q]
  stats=Counter();survivors=[]
  for J in Js:
   score=check(J,q);stats[score]+=1
   if score>=90:survivors.append((J,score))
  assert survivors==([((0,8,23,39),120)] if q==4 else []),survivors
  assert max(s for s in stats if s<90)=={4:82,5:42}[q]
  print(q,n,len(Js),'scores',sorted(stats.items()),'survivors',survivors,flush=True)
 print('M=27 exclusion checks passed')
