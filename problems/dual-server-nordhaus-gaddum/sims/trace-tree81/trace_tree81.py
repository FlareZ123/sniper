#!/usr/bin/env python3
"""Exact necessary CNF for low-domination restored cores of order 18.
F has N vertices; T has d labels; u has full T trace and no F neighbor.
Only F edges and F--T incidences are variables. T internal edges are relaxed to clique.
All nontrivial fixed-star cuts must contain oppositely forced leaves in one star.
"""
import argparse,itertools,json
from pathlib import Path
from math import comb
class CNF:
 def __init__(self): self.n=0; self.cl=[]; self.cache={}
 def var(self): self.n+=1; return self.n
 def add(self,*a):
  a=tuple(dict.fromkeys(a))
  if any(-x in a for x in a): return
  self.cl.append(a)
 def conj(self,ls):
  ls=tuple(sorted(set(ls)))
  if len(ls)==1:return ls[0]
  if ls in self.cache:return self.cache[ls]
  v=self.var();self.cache[ls]=v
  for x in ls:self.add(-v,x)
  self.add(v,*(-x for x in ls));return v
 def disj(self,ls):return -self.conj(-x for x in ls)
 def lex(self,a,b):
  # a <=lex b, false<true
  prefix=[]
  for x,y in zip(a,b):
   if x==y:continue
   self.add(*(-v for v in prefix),-x,y)
   z=self.disj([self.conj([x,y]),self.conj([-x,-y])]);prefix.append(z)
 def at_least(self,ls,k):
  if k<=0:return
  if k>len(ls):self.add();return
  # at least k using DP of exact prefix threshold atoms
  old=[None]+[False]*k
  for x in ls:
   new=[None]
   for j in range(1,k+1):
    p=old[j]; q=x if j==1 else (False if old[j-1] is False else self.conj([x,old[j-1]]))
    z=q if p is False else (p if q is False else self.disj([p,q]))
    new.append(z)
   old=new
  self.add(old[k])
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cl)

def generate(d,shape,output,profiles_path=None):
 c=len(shape);N=c+sum(shape);assert N+d==17 and c+d==9 and sum(shape)==8
 cn=CNF(); e={}; t={}
 for i,j in itertools.combinations(range(N),2): e[i,j]=cn.var()
 def E(i,j):return e[min(i,j),max(i,j)]
 for i in range(N):
  for a in range(d): t[i,a]=cn.var()
 def T(i,a):return t[i,a]
 stars=[];q=c
 for h,k in enumerate(shape):
  L=list(range(q,q+k));q+=k;stars.append(L)
  for v in L:cn.add(E(h,v))
  for v,w in itertools.combinations(L,2):
   for a in range(d):cn.add(-T(v,a),-T(w,a))
 # min degree and nonempty traces
 for v in range(N):
  cn.add(*(T(v,a) for a in range(d)))
  cn.at_least([E(v,w) for w in range(N) if w!=v]+[T(v,a) for a in range(d)],d)
 # pair common in F and singleton with own T label; relaxing internal T edges to complete
 for v,w in itertools.combinations(range(N),2):
  cn.add(*(cn.conj([E(v,z),E(w,z)]) for z in range(N) if z not in (v,w)),*(cn.conj([T(v,a),T(w,a)]) for a in range(d)))
 for v in range(N):
  for a in range(d):
   cn.add(*(T(v,b) for b in range(d) if b!=a),*(cn.conj([E(v,w),T(w,a)]) for w in range(N) if w!=v))
 # no ordinary dominating (c-1)-set of F: monochromatic T and u selected in other color
 for S in itertools.combinations(range(N),c-1):
  cn.add(*(cn.conj([-E(v,w) for w in S]) for v in range(N) if v not in S))
 # each T label must occur as singleton trace on a leaf, by singleton cut
 for a in range(d):
  cn.add(*(cn.conj([T(v,a),*[-T(v,b) for b in range(d) if b!=a]]) for v in range(c,N)))
 # every split of T has a star with a forced red leaf AND forced blue leaf
 for mask in range(1,1<<(d-1)):
  red=[a for a in range(d) if mask>>a&1];blue=[a for a in range(d) if not mask>>a&1]
  forces=[]
  for L in stars:
   if len(L)<2:continue
   R=cn.disj([cn.conj([-T(v,a) for a in blue]) for v in L])
   B=cn.disj([cn.conj([-T(v,a) for a in red]) for v in L])
   forces.append(cn.conj([R,B]))
  cn.add(*forces)
 # any two stars sharing two possible labels on different leaves create a rainbow 4-cycle
 for L,M in itertools.combinations(stars,2):
  for v,w in itertools.permutations(L,2):
   for x,y in itertools.permutations(M,2):
    for a,b in itertools.combinations(range(d),2):
     cn.add(-T(v,a),-T(w,b),-T(x,a),-T(y,b))
 if profiles_path:
  # Canonicalize ONLY the leaf traces, not the entire edge vector.  Any
  # graph with an obstructing forest can be relabeled to one of these patterns.
  profiles=json.loads(Path(profiles_path).read_text()); selectors=[]
  Ls=list(range(c,N)); own={v:j for j,L in enumerate(stars) for v in L}
  def is_tree(assign,center):
   # d+c vertices, eight edges; union-find cycle test suffices.
   par=list(range(d+c))
   def root(x):
    while par[x]!=x:x=par[x]
    return x
   for v,a in zip(Ls,assign):
    x,y=root(center[v]),root(c+a)
    if x==y:return False
    par[x]=y
   return True
  def alt_impossible(assignments,updates):
   # Equivalent exact cut test, much faster for four-label profiles.
   group=[sum(1<<(v-c) for v in L) for L in stars]
   for v,j in updates.items():
    bit=1<<(v-c);group[own[v]]^=bit;group[j]|=bit
   return any(not any((g&R) and (g&B) for g in group) for R,B in cut_masks)
  total_transfer=total_swap=total_many=0
  for pat in profiles:
   assert len(pat)==8
   sel=cn.var();selectors.append(sel)
   for v,m in zip(Ls,pat):
    for a in range(d):cn.add(-sel,T(v,a) if m>>a&1 else -T(v,a))
   assignments=list(itertools.product(*[[a for a in range(d) if m>>a&1] for m in pat]))
   assert all(is_tree(a,own) for a in assignments)
   cut_masks=[];full=(1<<d)-1
   for A in range(1,1<<(d-1)):
    B=full^A
    cut_masks.append((sum(1<<j for j,m in enumerate(pat) if not m&B),sum(1<<j for j,m in enumerate(pat) if not m&A)))
   # Every valid transfer that keeps every star nonempty must preserve
   # all-transversal trees.  A disconnected/cyclic transversal forbids it.
   for v in Ls:
    i=own[v]
    if len(stars[i])<2:continue
    for j in range(c):
     if j!=i and alt_impossible(assignments,{v:j}):
      cn.add(-sel,-E(v,j));total_transfer+=1
   # A two-leaf swap always preserves nonempty star sizes.
   for v,w in itertools.combinations(Ls,2):
    i,j=own[v],own[w]
    if i!=j and alt_impossible(assignments,{v:j,w:i}):
     cn.add(-sel,-E(v,j),-E(w,i));total_swap+=1
   # Every full re-assignment of the eight leaves to these c centers
   # with nonempty stars is another proper spanning star forest.  A
   # forbidden assignment yields a necessary clause on its changed edges.
   # Restrict to at most three changed leaves; larger changes can be tested
   # by the full coloring oracle.  Avoid supersets of earlier clauses.
   small=[]
   for k in (1,2,3):
    for V in itertools.combinations(Ls,k):
     for J in itertools.product(*[tuple(j for j in range(c) if j!=own[v]) for v in V]):
      updates=dict(zip(V,J));sizes=list(shape)
      for v,j in updates.items():sizes[own[v]]-=1;sizes[j]+=1
      if 0 in sizes:continue
      changed=frozenset((v,j) for v,j in updates.items())
      if any(x<=changed for x in small):continue
      if alt_impossible(assignments,updates):
       small.append(changed)
       if k>=2:cn.add(-sel,*(-E(v,j) for v,j in updates.items()));total_many+=1
  cn.add(*selectors)
  # Recenter a star at one leaf that is adjacent to all other leaves.
  # New leaves are the former center and all other original leaves.
  # Their traces must be pairwise disjoint; clauses are conditional on
  # all the recentering edges being present.
  for i,L in enumerate(stars):
   for v in L:
    others=[w for w in L if w!=v]
    for w in others:
     for a in range(d):cn.add(-T(i,a),-T(w,a),*(-E(v,x) for x in others))
  print('profile selectors',len(profiles),'transfer',total_transfer,'swap',total_swap,'multi',total_many)
 else:
  # symmetry: global lex min full F+T edge vector under leaf swaps and T swaps and equal-size star swaps.
  # Using a fixed global coordinate order ensures all constraints simultaneously valid.
  coords=[('e',i,j) for i,j in itertools.combinations(range(N),2)]+[('t',i,a) for i in range(N) for a in range(d)]
  base=[E(i,j) if kind=='e' else T(i,j) for kind,i,j in coords]
  def lex_perm(p,q):
   perm=[E(p[i],p[j]) if kind=='e' else T(p[i],q[j]) for kind,i,j in coords]
   cn.lex(base,perm)
  for L in stars:
   for v,w in zip(L,L[1:]):
    p=list(range(N));p[v],p[w]=p[w],p[v];lex_perm(p,list(range(d)))
  for a in range(d-1):
   q=list(range(d));q[a],q[a+1]=q[a+1],q[a];lex_perm(list(range(N)),q)
  for i in range(c-1):
   if shape[i]==shape[i+1]:
    p=list(range(N));p[i],p[i+1]=p[i+1],p[i]
    for v,w in zip(stars[i],stars[i+1]):p[v],p[w]=p[w],p[v]
    lex_perm(p,list(range(d)))
  # For a one-leaf star, flip endpoints. Preserves full graph obstruction and fixed-star clauses.
  for i,L in enumerate(stars):
   if len(L)==1:
    p=list(range(N));v=L[0];p[i],p[v]=p[v],p[i];lex_perm(p,list(range(d)))
 cn.write(output)
 print('base',d,shape,N,cn.n,len(cn.cl))

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('d',type=int);p.add_argument('out');p.add_argument('shape',type=int,nargs='+');p.add_argument('--profiles');a=p.parse_args();generate(a.d,a.shape,a.out,a.profiles)
