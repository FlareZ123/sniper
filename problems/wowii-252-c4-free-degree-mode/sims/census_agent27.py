#!/usr/bin/env python3
"""WOWII 252: local neighborhood-domain census, minimal-order classes."""
from itertools import combinations, permutations
from collections import Counter, defaultdict
import argparse, json

H = {'2K2': [(0,1),(2,3)], 'P4': [(0,1),(1,2),(2,3)],
     'star': [(0,1),(0,2),(0,3)], 'paw': [(0,1),(0,2),(1,2),(0,3)]}
def pc(m): return m.bit_count()
def pairmask(m): return sum(1<<i for i,(a,b) in enumerate(combinations(range(4),2)) if m>>a&1 and m>>b&1)

def bases(n):
 for name,edges in H.items():
  adj=[0]*4
  for a,b in edges: adj[a]|=1<<b;adj[b]|=1<<a
  used=0
  for m in adj: assert not used & pairmask(m);used|=pairmask(m)
  opts=[m for m in range(1,16) if pc(m)>1 and not pairmask(m)&used]
  seen=set()
  for mask in range(1<<len(opts)):
   t=[];p=used;valid=True
   for j,m in enumerate(opts):
    if mask>>j&1:
     if p&pairmask(m): valid=False;break
     t.append(m);p|=pairmask(m)
   if not valid:continue
   counts=[5-pc(adj[i])-sum(m>>i&1 for m in t) for i in range(4)]
   if min(counts)<0 or len(t)+sum(counts)!=n-4:continue
   attach=[1<<i for i,c in enumerate(counts) for _ in range(c)]+t
   reps=[]
   for perm in permutations(range(4)):
    def tr(m): return sum(1<<perm[i] for i in range(4) if m>>i&1)
    if all(tr(adj[i])==adj[perm[i]] for i in range(4)):
     reps.append(tuple(sorted(map(tr,attach))))
   key=min(reps)
   if key in seen:continue
   seen.add(key)
   yield name,adj,attach

def domains(adj,a):
 l=len(a); allp=(1<<l)-1; res=[]
 for v,m in enumerate(a):
  blocked=0
  for s in range(4):
   if m>>s&1: blocked|=adj[s]
  opts=[u for u in range(l) if u!=v and not (blocked&a[u])]
  vv=[]
  for d in range(0,5-pc(m)):
   for z in combinations(opts,d):
    mask=blocked;ok=True
    for u in z:
     if mask&a[u]:ok=False;break
     mask|=a[u]
    if ok:vv.append(sum(1<<u for u in z))
  res.append(vv)
 # Symmetric admissibility (in fact already implied by H undirected).
 return res

def solve(adj,a,full,stop=1,callback=None):
 l=len(a); ds=domains(adj,a); deg=[pc(m) for m in a]; nodes=0; found=0; sample=None
 # Each assigned domain contains all neighbors of that vertex. Propagate
 # reciprocity and, if requested, common-neighbor budget on outside pairs.
 def rec(ds, assigned, counts, used):
  nonlocal nodes,found,sample
  nodes+=1
  if found>=stop:return
  if not assigned:
   found+=1;sample=list(ds)
   if callback: callback([z[0] for z in ds])
   return
  # Degree-slot Hall on every subset of 4 allowed values.
  poss=[]
  for v in assigned:
   dd={deg[v]+pc(m) for m in ds[v] if counts[deg[v]+pc(m)]<3}
   if not dd:return
   poss.append(sum(1<<(d-1) for d in dd))
  for mask in range(1,16):
   if sum(not (p&~mask) for p in poss)>sum(3-counts[d] for d in range(1,5) if mask>>(d-1)&1):return
  v=min(assigned,key=lambda x:len(ds[x])); tail=[u for u in assigned if u!=v]
  for m in ds[v]:
   d=deg[v]+pc(m)
   if counts[d]==3:continue
   pairs=[(i,j) for i,j in combinations(range(l),2) if m>>i&1 and m>>j&1] if full else []
   if any(p in used for p in pairs):continue
   nused=used|set(pairs)
   nxt=ds.copy();nxt[v]=[m];nc=counts.copy();nc[d]+=1
   ok=True
   for u in tail:
    z=[p for p in ds[u] if bool(p>>v&1)==bool(m>>u&1) and nc[deg[u]+pc(p)]<3]
    if full:
     z=[p for p in z if all(not(p>>i&1 and p>>j&1) for i,j in nused)]
    if not z:ok=False;break
    nxt[u]=z
   if ok:rec(nxt,tail,nc,nused)
   if found>=stop:return
 rec(ds,list(range(l)),[0]*5,set())
 return found,nodes,sample


def transform(z,p):
 out=[0]*len(z)
 for i,m in enumerate(z):
  out[p[i]]=sum(1<<p[j] for j in range(len(z)) if m>>j&1)
 return tuple(out)

def group_generators(adj,a):
 l=len(a); groups=defaultdict(list)
 for i,m in enumerate(a): groups[m].append(i)
 generators=[]
 for g in groups.values():
  for x,y in zip(g,g[1:]):
   p=list(range(l)); p[x],p[y]=p[y],p[x];generators.append(p)
 for h in permutations(range(4)):
  def tr(m): return sum(1<<h[i] for i in range(4) if m>>i&1)
  if not all(tr(adj[i])==adj[h[i]] for i in range(4)):continue
  if sorted(map(tr,a))!=sorted(a):continue
  p=list(range(l))
  for m,g in groups.items():
   for x,y in zip(g,groups[tr(m)]):p[x]=y
  if p!=list(range(l)): generators.append(p)
 return generators

def edges(adj,a,z):
 e=[(i,j) for i in range(4) for j in range(i+1,4) if adj[i]>>j&1]
 for i,m in enumerate(a):
  e.extend((s,i+4) for s in range(4) if m>>s&1)
 for i,m in enumerate(z):
  e.extend((i+4,j+4) for j in range(i+1,len(z)) if m>>j&1)
 return e

def verify(e):
 N=[set() for _ in range(16)]
 for u,v in e: N[u].add(v);N[v].add(u)
 assert Counter(map(len,N))=={1:3,2:3,3:3,4:3,5:4}
 assert all(len(N[u]&N[v])<=1 for u in range(16) for v in range(u+1,16))
 assert all(N[u]&set(range(4)) for u in range(16))
 seen={0};queue=[0]
 for u in queue:
  for v in N[u]-seen: seen.add(v);queue.append(v)
 assert len(seen)==16



def witness():
 e=[(0,1),(0,2),(0,3),(0,4),(1,4),(0,5),(2,5),(1,6),(1,7),(1,8),
    (7,8),(2,9),(7,9),(2,10),(8,10),(2,11),(10,11),(3,12),(8,12),
    (10,12),(3,13),(9,13),(12,13),(3,14),(3,15)]
 verify(e)


def main():
 parser=argparse.ArgumentParser();parser.add_argument('--reps',help='optional path for representative JSON');args=parser.parse_args()
 witness();print('Director explicit witness PASS')
 for n in (14,15):
  rows=[]
  for i,(name,adj,a) in enumerate(bases(n),1):
   relaxed,nr,_=solve(adj,a,False)
   full,nf,_=solve(adj,a,True)
   print(n,i,name,'singles',[a.count(1<<j) for j in range(4)],'nonsingle',[m for m in a if pc(m)>1], 'local',relaxed,nr,'full',full,nf,flush=True)
   assert full==0 and relaxed==(n==15 and name=='paw')
   rows.append(name)
  assert len(rows)==(2 if n==14 else 7)
 reps=[];total=0;basecounts=[];orbitcounts=[]
 for i,(name,adj,a) in enumerate(bases(16),1):
  lab=[];found,nodes,_=solve(adj,a,True,10**18,lab.append);total+=found;basecounts.append(found)
  sol=set(map(tuple,lab));assert len(sol)==found;orig=sol.copy();gen=group_generators(adj,a);sizes=[]
  while sol:
   root=min(sol);q=[root];orb={root};sol.remove(root)
   for z in q:
    for p in gen:
     w=transform(z,p);assert w in orig
     if w not in orb: orb.add(w);q.append(w);sol.remove(w)
   e=edges(adj,a,root);verify(e)
   reps.append({'base':i,'hub':name,'orbit_size':len(orb),'edges':e});sizes.append(len(orb))
  assert sum(sizes)==found;orbitcounts.append(len(sizes))
  print(16,i,name,'singles',[a.count(1<<j) for j in range(4)],'nonsingle',[m for m in a if pc(m)>1], 'labelled',found,'nodes',nodes,'classes',len(sizes),'sizes',dict(Counter(sizes)),flush=True)
 assert basecounts==[0,0,480,0,0,288,0,0,0,0,10368,0]
 assert orbitcounts==[0,0,6,0,0,6,0,0,0,0,10,0]
 assert total==11136 and len(reps)==22
 print('Total labelled completions across representative bases:',total,'; isomorphism classes:',len(reps))
 if args.reps:
  with open(args.reps,'w') as f:json.dump(reps,f,indent=2);f.write('\n')

if __name__=='__main__':main()
