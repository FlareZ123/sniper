#!/usr/bin/env python3
'''Symbolic necessary-condition oracle on arbitrary positive incidence blocks.
A fact (S,b) says some selected type is in the type-mask S iff b. All supports
are expressions in the original minimum rows, evaluated by intersecting with
the selected type mask. Dependencies give sound generalized learned clauses.
See manuscript for geometric premises and exact-face proof rules.
'''
from itertools import combinations
from functools import lru_cache
from collections import defaultdict

def subsets(s):
 u=s
 while u:
  yield u;u=(u-1)&s

def bits(s):
 while s:
  b=s&-s;yield b;s^=b

def span_test(n,J,allowed,must,tris):
 if must&~allowed:return 'mandatory-edge'
 reach=J&-J
 while True:
  old=reach
  for i,j,e in n:
   if e&allowed and reach&((1<<i)|(1<<j)):reach|=(1<<i)|(1<<j)
  if reach==old:break
 if reach!=J:return 'nerve-disconnected'
 basis={}
 for x in tris:
  while x:
   h=x.bit_length()-1
   if h in basis:x^=basis[h]
   else:basis[h]=x;break
 paths={}
 for i in range(J.bit_length()):
  if not(J>>i&1)or i in paths:continue
  paths[i]=0;todo=[i]
  while todo:
   v=todo.pop()
   for a,b,e in n:
    if not e&must:continue
    w=b if v==a else a if v==b else -1
    if w<0 or w in paths:continue
    paths[w]=paths[v]^e;todo.append(w)
 for i,j,e in n:
  if e&must:
   x=paths[i]^paths[j]^e
   while x:
    h=x.bit_length()-1
    if h not in basis:return 'nerve-cycle'
    x^=basis[h]
 return ''

class Oracle:
 def __init__(self,m,selected):
  self.m=m;self.ALL=(1<<m)-1
  self.ts=[t for t in range(1,self.ALL)if t.bit_count()<=m-2]
  self.U=sum(1<<t for t in self.ts);self.P=sum(1<<t for t in selected)
  self.M=[sum(1<<t for t in self.ts if t>>i&1)for i in range(m)]
  self.known={x&self.P:(x,frozenset())for x in self.M}
  self.counts=defaultdict(int);self.provenance={x&self.P:'minimum'for x in self.M}
 def val(self,x):return x&self.P
 def sub(self,a,b):return not self.val(a&~b)
 def fact(self,mask):return (mask&self.U,bool(mask&self.P))
 def eqfacts(self,a,b):return {self.fact(a^b)}
 def pattern(self,exprs):
  # The existence of each membership pattern among these support expressions
  # fixes their set algebra, disjointness, incidence, transversals, and block
  # deletion availability. Arbitrary positive multiplicities remain allowed.
  groups={}
  for t in self.ts:
   bit=1<<t;r=sum(1<<i for i,x in enumerate(exprs)if x&bit)
   if r:groups[r]=groups.get(r,0)|bit
  return {self.fact(mask)for mask in groups.values()}
 def actualdeps(self,x):
  ex,deps=self.known[self.val(x)];return set(deps)|self.eqfacts(ex,x)
 def residues(self,A,B):
  cand={self.val(x|A):x|A for x in self.M if self.sub(x,B)}
  return [x for v,x in sorted(cand.items())if not any(w!=v and w&v==w for w in cand)]
 def residue_deps(self,A,B,R):
  f={self.fact(x&~B)for x in self.M}
  for x in self.M:
   if self.sub(x,B):
    z=x|A;w=next(r for r in R if self.sub(r,z));f.add(self.fact(w&~z))
  for x,y in combinations(R,2):f.add(self.fact(x&~y));f.add(self.fact(y&~x))
  return f
 def infer(self,nexts,x,deps,reason):
  v=self.val(x)
  if v not in nexts:
   nexts[v]=(x,frozenset(deps));self.provenance[v]=reason;self.counts[reason]+=1
 def exact(self,A,B,R,nexts):
  p=self.P;n=len(R);full=(1<<n)-1
  if self.val(R[0])==self.val(A):return None
  M=[r&~A for r in R];u={0:0};cl={};hit={};common={};cov={}
  for t in bits(p):
   r=sum(1<<i for i,x in enumerate(M)if x&t)
   if r:cov[t]=r
  union=0
  for i in range(n):union|=M[i]
  for J in range(1,full+1):
   j=J&-J;u[J]=u[J^j]|M[j.bit_length()-1]
   cl[J]=sum(1<<i for i,x in enumerate(M)if self.sub(x,u[J]))
   common[J]=any(r&J==J for r in cov.values())
   hit[J]=any((r|s)&J==J for r in cov.values()for s in cov.values())
  edges=[(i,j,1<<k)for k,(i,j)in enumerate(combinations(range(n),2))];eb={(i,j):e for i,j,e in edges}
  clean=sum(e for i,j,e in edges if cl[(1<<i)|(1<<j)]==(1<<i)|(1<<j))
  # Explain a contradiction using exact residue characterization + all known
  # actual residues. For the structural tests, no other actuals are needed.
  def base_deps():
   d=self.residue_deps(A,B,R)
   for r in R:d|=self.actualdeps(r)
   return d
  def simple(reason):return reason,base_deps()|self.pattern(M)
  if n>=3:
   for i,j,e in edges:
    if e&clean and any(k not in (i,j) and self.sub(M[i]&M[j],M[k])for k in range(n)):return simple('clean-pair-intersection')
   for i,j,k in combinations(range(n),3):
    if cl[(1<<i)|(1<<j)|(1<<k)]==(1<<i)|(1<<j)|(1<<k) and clean&eb[i,j] and clean&eb[i,k] and clean&eb[j,k]:return simple('clean-triple')
  # Pair-viable closed subclutters of size <=6 are already ruled out.
  for J in range(1,full+1):
   if cl[J]==J and not hit[J] and J.bit_count()<=6:return simple('pair-viable-at-most-six')
  # All known actual supports inside the relative face. We will condition on
  # their existence and membership patterns if a nerve inference uses them.
  relevant=[]
  for v,(x,d)in self.known.items():
   if self.sub(A,x)and self.sub(x,B):
    labels=sum(1<<i for i,r in enumerate(R)if self.sub(r,x));assert labels
    relevant.append((x,labels))
  for i,j,e in edges:
   if not(e&clean):continue
   for x,L in relevant:
    if not L&((1<<i)|(1<<j)) and self.sub(M[i]&M[j],x&~A):
     return 'clean-pair-witness',base_deps()|self.actualdeps(x)|{self.fact(A&~x),self.fact(x&~B)}|self.pattern(M+[x&~A])
  # Potential exact labels must respect all clean-pair intersection
  # implications, even before an upper witness has been constructed.
  valid={}
  for J in range(1,full+1):
   if cl[J]!=J:continue
   valid[J]=hit[J] and all(not(e&clean)or J&((1<<i)|(1<<j)) or not self.sub(M[i]&M[j],u[J])for i,j,e in edges)
  ok={};witnesses={}
  @lru_cache(None)
  def reachable(K,L,v):
   if K==L:return True
   if not common[L]:return False
   for t,r in cov.items():
    if t&v or not r&K or r&L:continue
    k=K&~r
    if ok.get(k,False)and common[k]and reachable(k,L,v):return True
   return False
  def flag_choices(J,targets):
   # At the least actual upper witness of J, every available downward
   # direction loses at least one label. Its retained label set must be
   # possible in this face and have a common coordinate. Choose a subset
   # of such directions covering the first-step demands of all targets.
   # Available retained-label sets are Helly by the no-bad-cube condition.
   # Identical retained-label sets can be grouped, relaxing availability.
   ts=[(x&~A,L)for x,L in targets if L!=J]
   if not ts:return True
   opts={}
   for t,r in cov.items():
    L=J&~r
    if L==J or not ok.get(L,False)or not common[L]:continue
    cover=sum(1<<k for k,(x,K)in enumerate(ts)if not t&x and K&L==K)
    if cover:opts[L]=opts.get(L,0)|cover
   alltargets=(1<<len(ts))-1
   choices=list(opts.items());masks=[sum(1<<i for i,(L,cv)in enumerate(choices)if cv>>k&1)for k in range(len(ts))]
   if any(not m for m in masks):return False
   # Triple criterion for the Helly property, using row-bit intersections.
   triples=[sum(1<<i for i in v)for v in combinations([i for i in range(n)if J>>i&1],3)]
   meets=[[j for j,P in enumerate(triples)if (L&P).bit_count()>=2]for L,_ in choices]
   @lru_cache(None)
   def search(todo,intersections):
    if not todo:return True
    k=min((k for k in range(len(ts))if todo>>k&1),key=lambda k:masks[k].bit_count())
    for i in range(len(choices)):
     if not masks[k]>>i&1:continue
     L,cv=choices[i];new=list(intersections)
     for j in meets[i]:new[j]&=L
     if all(new)and search(todo&~cv,tuple(new)):return True
    return False
   return search(alltargets,tuple(J for _ in triples))
  # Increasing cardinality makes every proper retained-label set available
  # for the preceding dynamic program. Requiring possible intermediate
  # labels and a simultaneous Helly set of first steps only strengthens
  # the previous target-by-target reachability test.
  for J in sorted(valid,key=int.bit_count):
   top=A|u[J];witnesses[J]=[(x,L)for x,L in relevant if self.sub(x,top)]
   ok[J]=valid[J] and all(reachable(J,L,x&~A)for x,L in witnesses[J]) and flag_choices(J,witnesses[J])
  # Generalized proof facts for all used actuals in an exact closed down-face.
  # Fix the residual membership pattern of the minima and these supports,
  # which preserves every reachability and mandatory-edge calculation.
  def proof_deps(J):
   d=base_deps();top=A|u[J];xs=[]
   for x,L in witnesses[J]:
    d|=self.actualdeps(x);d.add(self.fact(A&~x));d.add(self.fact(x&~top));xs.append(x&~A)
   return d|self.pattern(M+xs)
  for J in range(1,full+1):
   if cl[J]!=J:continue
   top=A|u[J];top_actual=self.val(top)in self.known
   if top_actual and not ok[J]:return 'directional-or-greatest',proof_deps(J)|self.actualdeps(top)
   if J.bit_count()<2:continue
   allowed=proper=must=0;tri=[];ptri=[]
   E=[(i,j,e)for i,j,e in edges if J>>i&1 and J>>j&1]
   # ok[L] is necessary for an EXACT label set L, not necessarily for
   # a smaller subset of a witnessed simplex. Allow any feasible closed
   # superset within J; only exclude the exact top label J in the proper
   # nerve. This distinction matters when clean-pair/flag rules prune L.
   feasible=[L for L in subsets(J)if ok.get(L,False)]
   for i,j,e in E:
    S=(1<<i)|(1<<j);K=cl[S]
    if any(K&L==K for L in feasible):allowed|=e
    if any(K&L==K and L!=J for L in feasible):proper|=e
    if clean&e:must|=e
   for i,j,k in combinations([i for i in range(n)if J>>i&1],3):
    S=(1<<i)|(1<<j)|(1<<k);K=cl[S];t=eb[i,j]|eb[i,k]|eb[j,k]
    if any(K&L==K for L in feasible):tri.append(t)
    if any(K&L==K and L!=J for L in feasible):ptri.append(t)
   for x,L in witnesses[J]:
    for i,j,e in E:
     if L>>i&1 and L>>j&1:must|=e
   why=span_test(E,J,allowed,must,tri)
   if why:return why,proof_deps(J)
   if not top_actual and span_test(E,J,proper,must,ptri):self.infer(nexts,top,proof_deps(J),'forced-top')
  return None
 def pair_rules(self,items,nexts):
  # Direct, proof-minimized application of the clean-disjoint theorem to
  # arbitrary known actual x,y, not necessarily original minima. Fix I=x&y.
  # If every original minimum D inside U=x|y is dominated after adjoining I,
  # the relative downface [I,U] has exactly two minima x,y; so does F>=I.
  for (x,dx),(y,dy) in combinations(items,2):
   if self.sub(x,y)or self.sub(y,x):continue
   I=x&y;U=x|y
   deps={self.fact(x&~y),self.fact(y&~x)};clean=True
   for z in self.M:
    if not self.sub(z,U):deps.add(self.fact(z&~U));continue
    if self.sub(x,z|I):deps.add(self.fact(x&~(z|I)))
    elif self.sub(y,z|I):deps.add(self.fact(y&~(z|I)))
    else:clean=False;break
   if not clean:continue
   deps|=self.actualdeps(x)|self.actualdeps(y)
   for w,dw in items:
    if self.sub(I,w)and not self.sub(x,w)and not self.sub(y,w):
     return 'direct-clean-pair-witness',deps|self.actualdeps(w)|{self.fact(I&~w),self.fact(x&~w),self.fact(y&~w)}
   self.infer(nexts,U,deps,'direct-clean-pair')
  return None
 def run(self,maxround=20):
  for round in range(maxround):
   known=self.known;nexts=dict(known);items=list(known.values());A={0:0}
   result=self.pair_rules(items,nexts)
   if result:
    why,deps=result;assert all(bool(mask&self.P)==val for mask,val in deps)
    return why,deps,round,len(known)
   # All finite intersections of known actuals are candidate fixed ones.
   for x,_ in items:
    for a in list(A.values())+[self.U]:
     z=a&x;A.setdefault(self.val(z),z)
   for (x,dx),(y,dy) in combinations(items,2):
    z=x&y
    if self.val(z)in nexts:continue
    t=next((t for t,_ in items if self.sub(t,z)),None)
    if t is not None:self.infer(nexts,z,set(dx)|set(dy)|self.actualdeps(t)|{self.fact(t&~z)},'relative-meet')
   for a in A.values():
    if any(self.sub(x,a)for x in self.M):continue
    Bs={}
    for J in range(1,self.ALL+1):
     b=a
     for i,x in enumerate(self.M):
      if J>>i&1:b|=x
     Bs.setdefault(self.val(b),b)
    for b in Bs.values():
     R=self.residues(a,b)
     if not R:continue
     for i,j in combinations(range(len(R)),2):
      x,y=R[i],R[j];z=x|y
      if self.val(z)in nexts or self.val(x)not in known or self.val(y)not in known:continue
      others=[r for k,r in enumerate(R)if k not in(i,j)]
      if any(self.sub(r,z)for r in others):continue
      deps=self.residue_deps(a,b,R)|self.actualdeps(x)|self.actualdeps(y)|{self.fact(r&~z)for r in others}
      self.infer(nexts,z,deps,'clean-pair')
     if all(self.val(r)in known for r in R):
      result=self.exact(a,b,R,nexts)
      if result:
       why,deps=result
       assert all(bool(mask&self.P)==val for mask,val in deps)
       return why,deps,round,len(known)
   if nexts.keys()==known.keys():return 'survivor',set(),round,len(known)
   self.known=nexts
  return 'round-limit',set(),maxround,len(self.known)

if __name__=='__main__':
 import sys,time
 m=int(sys.argv[1]);selected=list(map(int,sys.argv[2:]));o=Oracle(m,selected);t=time.monotonic();why,deps,r,k=o.run();print(why,'facts',len(deps),'round',r,'known',k,'time',time.monotonic()-t,'inferences',dict(o.counts));print('facts',sorted(deps))
