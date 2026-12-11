#!/usr/bin/env python3
"""Necessary literal-core packing test for rank-3 max-two U=5.
All outside aligned duplicate pairs are deliberately relaxed. No SAT result
constitutes a matroid or an exchange-distance counterexample.
"""
import itertools as it
from collections import defaultdict, Counter
from functools import lru_cache


def expand(m):
 return [[(i,j) for i,j,k in m['e'][z] for _ in range(k)] for z in range(2)]

def check_graph(m,n,stop_first=True):
 # Expand repeated edges into separate literal labels. Source core labels U..U+D-1;
 # unmatched target slots get fresh labels. Unmatched labels live in exterior at other end.
 U=len(m['s'][0]);ed=expand(m);D=len(ed[0]);assert D==len(ed[1])==(3*n-U)//2
 o=list(map(set,m['o']));h=[set(range(n))-s for s in o];M=[set(map(tuple,x)) for x in m['m']];B=[set(map(tuple,x)) for x in m['b']]
 ss=m['s'];es=[list(map(set,z)) for z in ed];stats=Counter()
 # For a nonidentical double pair, each parallel label is required to map across core,
 # H target holder must be at a source third-label spare holder; never same-blocker HH.
 req=[set(),set()];parallel=[{},{}];residual=[{},{}]
 for z in range(2):
  cnt=Counter(ed[z])
  for i,s in enumerate(ed[z]):
   if cnt[s]==2:
    req[z].add(i);parallel[z][i]=s
    a=set(s);residual[z][i]=set.union(set(),*[q-a for q in es[z] if q!=a and q&a])
  for i,s in enumerate(ed[z]):
   if s in B[z]:req[z].add(i)
 def allowed(i,j):
  if es[0][i]&es[1][j]:return False
  # B edges prohibit all literal cross-transfers between endpoints.
  for z in range(2):
   for a,b in B[z]:
    if (a in es[0][i] and b in es[1][j]) or (b in es[0][i] and a in es[1][j]):return False
  for z,a,b in [(0,i,j),(1,j,i)]:
   w=1-z
   if a in parallel[z]:
    if ed[w][b] in M[w]:return False
    if not (es[w][b]&h[w])<=residual[z][a]:return False
   # Distinct blocker edge must map to the parallel source pair whose residual neighbors
   # are its endpoints. The other parallel label necessarily maps to an O-O edge.
   if ed[z][a] in B[z]:
    if b not in parallel[w] or residual[w][b]!=es[z][a]:return False
  return True
 # All cut upper bounds on sum of matched-label overlap contributions.
 # 2 delta = monochromatic B - 2 C for cut splitting every exterior pair.
 constraints=[]
 for mask in range(1,1<<(n-1)):
  mono=[[sum(1 for i,j in ed[z] if (mask>>i&1)==(mask>>j&1)==side) for side in (0,1)] for z in range(2)]
  b=sum(map(sum,mono))+sum((mask>>i&1)!=(mask>>j&1) for i,j in zip(*ss))
  minimum=6 if min(sum(mono,[]))==0 else 4
  cap=(b-minimum)//2
  if cap<0:stats['graph_cut_reject']+=1;return stats,None
  p=[]
  for i,j in it.product(range(D),repeat=2):
   a,b0=ed[0][i];c,d=ed[1][j]
   if (mask>>a&1)==(mask>>b0&1)==(mask>>c&1)==(mask>>d&1):p.append((i,j,1))
  if p and cap<len(p):constraints.append((cap,p))
 # Ordinary core-only cuts (no outside rows selected): defect=3|S|-overlap.
 for mask in range(1,(1<<n)-1):
  count=mask.bit_count();pure=any(not any(mask>>i&1 and mask>>j&1 for i,j in ed[z]) for z in range(2))
  # Size 2..5 side or pure side: forbidden defect <=2; other sides forbidden <=1.
  min_def=3 if count<=5 or pure else 2
  base=sum((mask>>i&1) and (mask>>j&1) for i,j in zip(*ss));cap=3*count-min_def-base
  if cap<0:stats['ordinary_graph_cut_reject']+=1;return stats,None
  p=[]
  for i,j in it.product(range(D),repeat=2):
   u=sum(mask>>a&1 for a in ed[0][i]);v=sum(mask>>a&1 for a in ed[1][j]);c=min(u,v)
   if c:p.append((i,j,c))
  if p and cap<sum(x[2] for x in p):constraints.append((cap,p))
 # Filter match pairs using all zero/small capacity cuts.
 domain=[set(j for j in range(D) if allowed(i,j)) for i in range(D)]
 for cap,p in constraints:
  for i,j,c in p:
   if c>cap:domain[i].discard(j)
 # Enforce B companion mappings through a literal pair condition.
 companions={}
 for z in range(2):
  for i in parallel[z]:
   comp=next(j for j in parallel[z] if j!=i and parallel[z][i]==parallel[z][j]);companions[z,i]=comp
 for i in range(D):
  for j in list(domain[i]):
   if ed[0][i] in B[0] and not any(l!=i and es[0][l]<=o[0] and j in parallel[1] and companions[1,j] in domain[l] for l in range(D)):domain[i].discard(j)
   elif ed[1][j] in B[1] and not any(l!=j and es[1][l]<=o[1] and i in parallel[0] and l in domain[companions[0,i]] for l in range(D)):domain[i].discard(j)
 if any(not domain[i] for i in req[0]) or any(not any(j in d for d in domain) for j in req[1]):stats['required_domain_empty']+=1;return stats,None
 # In target H row at most one incidence from all parallel source labels.
 for z in range(2):
  w=1-z
  for a in h[w]:
   p=[]
   for i in parallel[z]:
    for j in range(D):
     if a in es[w][j]:p.append((i,j,1) if z==0 else (j,i,1))
   if p:constraints.append((1,p))
 # Only active pairs influence the capacities; encode exact sparse incidence.
 effects=defaultdict(list);caps=[]
 for cap,p in constraints:
  p=[(i,j,c) for i,j,c in p if j in domain[i]]
  if not p:continue
  # Cheap upper bound valid for injective assignments.
  by_i=defaultdict(list);by_j=defaultdict(list)
  for i,j,c in p:by_i[i].append(c);by_j[j].append(c)
  if min(sum(map(max,by_i.values())),sum(map(max,by_j.values())))<=cap:continue
  k=len(caps);caps.append(cap)
  for i,j,c in p:effects[i,j].append((k,c))
 # Match mandatory X edges first, then those with smallest domains. Mandatory Y
 # coverage checked by remaining-domain feasibility throughout.
 order=sorted(range(D),key=lambda i:(i not in req[0],len(domain[i]),-sum(j in req[1] for j in domain[i])))
 choices=[-2]*D;rev=[-2]*D;used=set();found=None
 def companion_ok(i,j):
  # If one label of a source parallel pair maps to a B edge, other must be O-O.
  if i in parallel[0]:
   k=companions[0,i];l=choices[k]
   if ed[1][j] in B[1] and l!=-2 and (l<0 or not es[1][l]<=o[1]):return False
   if l>=0 and ed[1][l] in B[1] and not es[1][j]<=o[1]:return False
  if j in parallel[1]:
   l=companions[1,j];k=rev[l]
   if ed[0][i] in B[0] and k!=-2 and (k<0 or not es[0][k]<=o[0]):return False
   if k>=0 and ed[0][k] in B[0] and not es[0][i]<=o[0]:return False
  return True
 def dfs(d):
  nonlocal found
  stats['matching_nodes']+=1
  if d==D:
   if not req[1]<=used:return False
   stats['cut_matchings']+=1
   rows=[[set() for _ in range(n)] for z in range(2)]
   for z in range(2):
    for l,a in enumerate(ss[z]):rows[z][a].add(l)
   for i,s in enumerate(ed[0]):
    for a in s:rows[0][a].add(U+i)
   for j,s in enumerate(ed[1]):
    l=U+rev[j] if rev[j]>=0 else U+D+j
    for a in s:rows[1][a].add(l)
   if any(len(row)!=3 for z in rows for row in z):raise AssertionError(rows)
   if any(a&b for a,b in zip(*rows)):raise AssertionError(rows)
   cert=packing(rows,m,stats)
   if cert:
    stats['packing_survivors']+=1;found=dict(rows=[[sorted(a) for a in z] for z in rows],matching=choices[:],certificate=cert)
    if stop_first:return True
   return False
  i=order[d]
  # Every still-mandatory target must have at least one unused source candidate.
  remaining=order[d:]
  if any(not any(j in domain[a] for a in remaining) for j in req[1]-used):return False
  for j in sorted(domain[i]-used,key=lambda j:(j not in req[1],j)):
   if not companion_ok(i,j):continue
   ef=effects[i,j]
   if any(caps[k]<c for k,c in ef):continue
   for k,c in ef:caps[k]-=c
   choices[i]=j;rev[j]=i;used.add(j)
   if dfs(d+1):return True
   used.remove(j);rev[j]=-2;choices[i]=-2
   for k,c in ef:caps[k]+=c
  if i not in req[0]:
   choices[i]=-1
   if dfs(d+1):return True
   choices[i]=-2
  return False
 dfs(0);return stats,found

def packing(rows,m,stats):
 n=len(rows[0]);U=len(m['s'][0]);O=list(map(set,m['o']));M=[set(map(tuple,x)) for x in m['m']];B=[set(map(tuple,x)) for x in m['b']]
 bases={tuple(sorted(r)) for z in rows for r in z}
 holders=[defaultdict(list),defaultdict(list)]
 for z in range(2):
  for a,r in enumerate(rows[z]):
   for l in r:holders[z][l].append(a)
 def forbid_map(triples):
  d={}
  for t in triples:
   if t in bases:return None
   for a,b,c in [(t[0],t[1],t[2]),(t[0],t[2],t[1]),(t[1],t[2],t[0])]:
    k=(a,b)
    if k in d and d[k]!=c:return None
    d[k]=c
  return d
 def t3(s):assert len(s)==3;return tuple(sorted(s))
 opts=[]
 for z in range(2):
  w=1-z
  for i in range(n):
   new,old=rows[z][i],rows[w][i];oo=[]
   if i not in O[z]:
    for blocker in sorted(old):
     ff=set()
     for l in new:
      for j in holders[w][l]:
       donor=rows[w][j]
       if blocker not in donor:ff.add(t3((donor-{l})|{blocker}))
     f=forbid_map(ff)
     if f is not None:oo.append((blocker,f,ff,set(),None,None))
   else:
    singles=sorted(l for l in new if l<U);terminal=len(singles)==1
    for l in singles:
     donor=rows[w][holders[w][l][0]];assert len(holders[w][l])==1
     if not donor&old:continue
     # Terminal witness donor contains no other desired label (Theorem 6).
     if terminal and len(donor&new)!=1:continue
     for accept in sorted(old-donor):
      aa=t3((donor-{l})|{accept})
      ff={t3((donor-{l})|{x}) for x in old-donor-{accept}}
      if terminal:
       pp=list(it.combinations(sorted(new),2));other=tuple(sorted(new-{l}));idx=pp.index(other)
       perms=[p for p in it.permutations(sorted(old)) if p[idx]==accept]
      else:pp=[];perms=[()]
      for p in perms:
       fff=ff|{tuple(sorted(pair+(x,))) for pair,x in zip(pp,p)}
       if aa in fff:continue
       f=forbid_map(fff)
       if f is not None:oo.append((None,f,fff,{aa},l,accept))
   if not oo:stats['row_options_empty']+=1;return None
   opts.append(oo)
 # Pairwise compatibility, with common blocker equality / distinct inequality.
 # Forbidden-pair packing and allowed/forbidden conflicts are pairwise conditions.
 comp={}
 for a,b in it.combinations(range(2*n),2):
  z,i=divmod(a,n);w,j=divmod(b,n);same=z==w;pair=tuple(sorted((i,j)))
  masks=[];rev=[0]*len(opts[b])
  for x,(u,f,ff,aa,_,__) in enumerate(opts[a]):
   mask=0
   for y,(v,g,gg,bb,_,__) in enumerate(opts[b]):
    if same and pair in M[z] and u!=v:continue
    if same and pair in B[z] and u==v:continue
    if ff&bb or gg&aa:continue
    if any(k in g and g[k]!=c for k,c in f.items()):continue
    mask|=1<<y;rev[y]|=1<<x
   masks.append(mask)
  comp[a,b]=masks;comp[b,a]=rev
 # Arc consistency and exact MRV DFS.
 ds=[(1<<len(q))-1 for q in opts];chosen={}
 def bits(x):
  while x:
   b=x&-x;yield b.bit_length()-1;x^=b
 def solve(ds):
  stats['packing_nodes']+=1
  while True:
   changed=False
   for a in range(2*n):
    for b in range(2*n):
     if a==b:continue
     d=ds[a];allowed=0
     for x in bits(d):
      if comp[a,b][x]&ds[b]:allowed|=1<<x
     if not allowed:return None
     if d!=allowed:ds[a]=allowed;changed=True
   if not changed:break
  i=min((i for i in range(2*n) if ds[i].bit_count()>1),key=lambda i:ds[i].bit_count(),default=-1)
  if i<0:return [d.bit_length()-1 for d in ds]
  for x in bits(ds[i]):
   d=ds[:];d[i]=1<<x;r=solve(d)
   if r is not None:return r
  return None
 q=solve(ds)
 if q is None:stats['packing_incompatible']+=1;return None
 return [dict(blocker=opts[i][x][0],forbidden=sorted(opts[i][x][2]),allowed=sorted(opts[i][x][3]),witness=opts[i][x][4],accept=opts[i][x][5]) for i,x in enumerate(q)]

if __name__=='__main__':
 import sys,json
 for line in sys.stdin:
  if not line.startswith('{'):continue
  m=json.loads(line);n=max(max(i,j) for z in m['e'] for i,j,k in z)+1
  stats,res=check_graph(m,n);print(json.dumps(dict(stats=stats,model=m,survivor=res)),flush=True)
