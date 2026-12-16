from itertools import combinations, permutations, product
from collections import defaultdict, Counter
from functools import lru_cache
N=7
E=list(combinations(range(N),2)); ID={e:i for i,e in enumerate(E)}
def mask(es): return sum(1<<ID[tuple(sorted(e))] for e in set(map(tuple,es)))
def edges(g): return [e for i,e in enumerate(E) if g>>i&1]
def rows(g):
 a=[0]*N
 for i,(u,v) in enumerate(E):
  if g>>i&1: a[u]|=1<<v;a[v]|=1<<u
 return tuple(a)
def deg(g):return tuple(x.bit_count() for x in rows(g))
def relabel(g,p): return mask((p[u],p[v]) for u,v in edges(g))
@lru_cache(None)
def perms(d):
 groups=[list(i for i in range(N) if d[i]==x) for x in sorted(set(d))]
 order=[]
 for G in groups:order.append(list(permutations(G)))
 out=[]
 for group in product(*order):
  P=[0]*N
  for G,images in zip(groups,group):
   for a,b in zip(G,images):P[a]=b
  out.append(tuple(P))
 return out
def canonical(g):
 d=deg(g); p=sorted(range(N),key=lambda i:(d[i],i));inv=[0]*N
 for i,v in enumerate(p):inv[v]=i
 h=relabel(g,inv);return min(relabel(h,q) for q in perms(tuple(sorted(d))))
def dds(g):
 a=rows(g);ans=[]
 for s in range(N):
  cur=1<<s;seen=cur;z=[]
  while cur:
   new=0
   for v in range(N):
    if cur>>v&1:new|=a[v]
   cur=new&~seen;seen|=cur
   if cur:z.append(cur.bit_count())
  ans.append(tuple(z))
 return tuple(sorted(ans))

def templates(base, kind):
 # fixed base on k vertices, leave extra vertices isolated
 a=list(base);k=1+max(max(e) for e in a); out=[mask(a)]
 for edge in a:
  u,v=edge;b=[e for e in a if e!=edge]+[(u,k),(k,v)];out.append(mask(b))
  if kind=='K5':
   out.append(mask([e for e in a if e!=edge]+[(u,k),(k,k+1),(k+1,v)]))
   for f in a:
    if f<=edge:continue
    x,y=f
    out.append(mask([e for e in a if e!=edge and e!=f]+[(u,k),(k,v),(x,k+1),(k+1,y)]))
 return out

def all_labeled(ts):
 out=set()
 # use canonical templates only
 for g in {canonical(x) for x in ts}:
  out.update(relabel(g,p) for p in permutations(range(N)))
 return out

def supergraphs(ts):
 out=set()
 for g in ts:
  free=[i for i in range(len(E)) if not (g>>i&1)]
  for k in range(min(15-g.bit_count(),len(free))+1):
   for co in combinations(free,k):out.add(g|sum(1<<i for i in co))
 return out

def degree_graphs(d):
 # force edges to later vertices using residual degrees
 def rec(i,d,g):
  if i==N:
   if not any(d):yield g
   return
  t=d[i];cand=[j for j in range(i+1,N) if d[j]>0]
  if t<0 or t>len(cand):return
  for c in combinations(cand,t):
   e=list(d);e[i]=0;h=g
   for j in c:e[j]-=1;h|=1<<ID[i,j]
   if any(x<0 or x>N-i-2 for x in e[i+1:]):continue
   yield from rec(i+1,e,h)
 yield from rec(0,d,0)

def main():
 k5=templates(list(combinations(range(5),2)),'K5');k33=templates([(i,j) for i in range(3) for j in range(3,6)],'K33')
 print('template counts',len(k5),len(k33),'canonical',len({canonical(x) for x in k5}),len({canonical(x) for x in k33}))
 # generate K5-containing graphs up to isomorphism by adding arbitrary edges to only 5 canonical templates
 T5={canonical(x) for x in k5}; T33={canonical(x) for x in k33}
 sg=supergraphs(T5);nc={canonical(g) for g in sg};print('fixed supergraphs',len(sg),'nonplanar classes',len(nc))
 nd=defaultdict(list)
 for g in sorted(nc):nd[dds(g)].append(g)
 print('nonplanar DDS',len(nd),'degree lists',len({deg(g) for g in nc}))
 # classify all degree-sequence-matching labeled graphs by exact K5/K33 masks
 o5=all_labeled(T5);o33=all_labeled(T33);print('literal forbidden masks',len(o5),len(o33)); obs=o5|o33
 dset=sorted({deg(g) for g in nc});count=0;allc=set();P=defaultdict(list)
 for d in dset:
  gs=list(degree_graphs(d));count+=len(gs)
  for g in gs:allc.add(canonical(g))
 for g in sorted(allc):
  key=dds(g)
  if key in nd and not any(g&o==o for o in obs):P[key].append(g)
 print('sorted degree labeled',count,'isom classes',len(allc),'matching planar classes',sum(map(len,P.values())),'matching nonplanar classes',sum(len(nd[x]) for x in P),'profiles',len(P),'pairs',sum(len(p)*len(nd[x]) for x,p in P.items()))
 for k in sorted(P):
  print('PROFILE',','.join(str(r)+'x'+str(c) for r,c in sorted(Counter(k).items())), 'P',','.join(map(str,P[k])), 'N',','.join(map(str,nd[k])))
 # atlas independent check
 try:
  import networkx as nx
  A=[g for g in nx.graph_atlas_g() if len(g)==7];D=defaultdict(list);NN=defaultdict(list)
  for g in A:
   h=canonical(mask(g.edges()));key=dds(h)
   if key not in nd:continue
   if nx.check_planarity(g)[0]:D[key].append(h)
   elif h in nc:NN[key].append(h)
  assert {k:sorted(v) for k,v in D.items()}==dict(P)
  assert {k:sorted(v) for k,v in NN.items()}==dict(nd)
  print('atlas crosscheck PASS')
 except ImportError:pass
if __name__=='__main__':main()
