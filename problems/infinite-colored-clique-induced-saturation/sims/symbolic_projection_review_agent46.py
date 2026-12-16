#!/usr/bin/env python3
"""Independent concrete-completion soundness diagnostic for the wildcard checker.
Tests negative assignment decisions against literal finite CSPs on larger actual
cores. This is supplementary evidence; the all-order proof is mathematical.
"""
import importlib.util,itertools,random,json,hashlib
from collections import Counter
from pathlib import Path
spec=importlib.util.spec_from_file_location('author',Path(__file__).with_name('three_colour_symbolic_agent8.py'))
author=importlib.util.module_from_spec(spec);spec.loader.exec_module(author)
rng=random.Random(4620261204)
stats=Counter()

def exact_cuts(V,H,a,c):
 for k in range(3):
  for S in itertools.combinations(V,k):
   if k==2 and H[S[0],S[1]]!=a: continue
   left=set(V)-set(S); comps=[]
   while left:
    seen={min(left)}; todo=list(seen);left-=seen
    for u in todo:
     add={v for v in left if H[u,v]!=c};left-=add;seen|=add;todo.extend(add)
    comps.append(tuple(sorted(seen)))
   for bits in range(1,1<<max(0,len(comps)-1)):
    A=tuple(v for j,C in enumerate(comps) if bits>>j&1 for v in C)
    B=tuple(v for j,C in enumerate(comps) if not bits>>j&1 for v in C)
    yield A,S,B

def exact_assignment(A,S,R,d,V,H):
 L=[v for v in V if v not in R]
 for T in itertools.permutations(R,len(S)):
  choices={u:[v for v in L if all(H[u,s]==H[v,t] for s,t in zip(S,T))] for u in A}
  if any(not q for q in choices.values()):continue
  assigned={}
  def dfs():
   if len(assigned)==len(A):return True
   u=min((v for v in A if v not in assigned),key=lambda v:len(choices[v]))
   for v in choices[u]:
    if all(H[u,x]==(d if v==y else H[v,y]) for x,y in assigned.items()):
     assigned[u]=v
     if dfs(): return True
     del assigned[u]
   return False
  if dfs():return True
 return False

def concretize(M):
 # Actual generic classes are larger than the represented lower samples.
 types={};actual_groups=[];v=M.B
 for t,k in enumerate(M.counts):
  z=k+(rng.randrange(1,4) if t in M.large else 0)
  ids=tuple(range(v,v+z));v+=z;actual_groups.append(ids)
  types.update({i:t for i in ids})
 V=tuple(range(v));H={}
 for i,j in itertools.combinations(V,2):
  if j<M.B:mask=1<<M.h[i,j]
  elif i<M.M:mask=1<<M.own[i]
  elif i<M.B:mask=M.profiles[types[j]][i-M.M]
  else:mask=M.P
  color=rng.choice([x for x in range(3) if mask>>x&1])
  H[i,j]=H[j,i]=color
 return V,H,types,actual_groups

def project(M,D,V,types,groups,A,S,B):
 # Preserve S, all bounded vertices, all exact types, and represent both sides.
 selected=set(x for x in D if x<M.B)
 for t,grp in enumerate(groups):
  if t not in M.large:selected.update(grp)
 # Each large type gets all shared vertices before representative completion.
 for t,grp in enumerate(groups):
  if t in M.large:selected.update(set(grp)&set(S))
 for side in (A,B):
  if not selected.intersection(side):
   # Prefer a type that has a spare slot. Projection proof guarantees one.
   opts=[x for x in side if x>=M.B and types[x] in M.large and len(selected.intersection(groups[types[x]]))<M.counts[types[x]]]
   assert opts
   selected.add(min(opts))
 for t,grp in enumerate(groups):
  if t in M.large:
   assert len(selected.intersection(grp))<=M.counts[t]
   for v in grp:
    if len(selected.intersection(grp))==M.counts[t]:break
    selected.add(v)
 # Source projection is re-labelled within each profile type. Target labels are
 # independent; the finite checker uses only uniform allowed masks.
 rho={v:v for v in D if v<M.B}
 for t,grp in enumerate(groups):
  src=sorted(selected.intersection(grp));dst=[v for v in M.G if M.typ[v]==t]
  assert len(src)==len(dst)
  rho.update(zip(src,dst))
 Ap=tuple(rho[v] for v in A if v in selected)
 Bp=tuple(rho[v] for v in B if v in selected)
 Sp=tuple(rho[v] for v in S)
 assert Ap and Bp and len(Sp)==len(S)
 return selected,rho,Ap,Sp,Bp

for case in range(120):
 own=(0,1,2);E=case%3;B=3+E
 h={p:rng.randrange(3) for p in itertools.combinations(range(B),2)}
 profiles=((7,)*E,) if case%2==0 else ((1,)*E,(6,)*E)
 counts=(3,) if len(profiles)==1 else (3,1)
 large=(0,)
 M=author.Model(own,h,E,0,[[],[],[]],profiles,counts,large)
 V,H,types,groups=concretize(M)
 # Delete bounded vertices only, always retain a W-vertex and all generic ones.
 remove=set(rng.sample(range(1,B),rng.randrange(B)))
 D=tuple(v for v in M.U if v not in remove)
 actualD=tuple(v for v in V if v not in remove)
 for a,c in itertools.product(range(3),repeat=2):
  for A,S,Bb in exact_cuts(actualD,H,a,c):
   chosen,rho,Ap,Sp,Bp=project(M,D,actualD,types,groups,A,S,Bb)
   stats['cut_projections']+=1
   # Root pairs are bounded, so source renaming leaves target root labels exact.
   roots=list(itertools.combinations([u for u in D if u<M.B],2))
   rng.shuffle(roots)
   for R in roots[:2]:
    if H[R[0],R[1]]==a:continue
    for d in range(3):
     for source,proj in ((A,Ap),(Bb,Bp)):
      actualSource=tuple(v for v in source if v in chosen)
      literal=exact_assignment(actualSource,S,R,d,actualD,H)
      relaxed_absent=M.no_cross(proj,Sp,R,d,D,False)
      stats['assignment_comparisons']+=1
      if literal:
       stats['literal_positive_assignments']+=1
       assert not relaxed_absent,(case,a,c,A,S,Bb,R,d,proj)
      if relaxed_absent:stats['relaxed_negative_decisions']+=1
 # Twin-colour possibilities cover every actual twin of each sampled type root.
 rep={v:v for v in D if v<M.B}
 for t,grp in enumerate(groups):
  dst=[v for v in M.G if M.typ[v]==t]
  rep.update(zip(dst,grp))
 for u in D:
  actualu=rep[u]
  possible=M.possible_twins(u,D,False)
  for v in actualD:
   if actualu==v:continue
   d=H[actualu,v]
   if all(H[actualu,w]==H[v,w] for w in actualD if w not in (actualu,v)):
    stats['actual_twin_pairs']+=1
    assert d in possible,(case,u,v,d)
 stats['concrete_models']+=1
print(json.dumps(dict(sorted(stats.items())),indent=2))
print('PASS: all literal positive assignments survive wildcard relaxation; all actual twin colours are retained')
