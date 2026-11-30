#!/usr/bin/env python3
"""Exact necessary-condition filters for the 17-edge binary 21-space problem.
Requires Python 3.10+ and networkx. Input: compact graph.cpp output files.
Output: one row per high-edge-label orbit, with hole bound and edge-dimension masks.
"""
import collections,functools,itertools
import networkx as nx
PROFILES={(1,1,1,2,2,2,4,4),(1,1,1,2,2,3,3,4),(1,1,1,2,3,3,3,3),(1,1,2,2,2,2,3,4),(1,1,2,2,2,3,3,3),(1,2,2,2,2,2,3,3)}
@functools.lru_cache(None)
def triples(a,b,bound):
 return [(c,r) for c in range(max(a,b)-1,min(a,b)+1) for r in range(a+b-c,min(4,c+2)+1) if 2**r-2**a-2**b+2**c<=bound and 2**(1+c)-2**a-2**b+2**(r-1)<=bound]

def primal_filter(s):
 g=nx.Graph();g.add_nodes_from(range(21));es=[tuple(map(int,x.split(','))) for x in s.split(';') if x];g.add_edges_from(es)
 nb=[sum(1<<j for j in g[i]) for i in g];full=(1<<21)-1
 @functools.lru_cache(None)
 def cliques(s):
  v=(s&-s);n=nb[v.bit_length()-1]&s;out=[v];z=n
  while z:
   if all((z^(1<<i))&~nb[i]==0 for i in range(21) if z>>i&1):out.append(z|v)
   z=(z-1)&n
  return out
 @functools.lru_cache(None)
 def cover(s):
  if not s:return 0
  return 1+min(cover(s^t) for t in cliques(s))
 def partitions(s,k):
  if not s:
   if k==0:yield ()
   return
  if k==0 or cover(s)>k or s.bit_count()<k:return
  for t in cliques(s):
   for p in partitions(s^t,k-1):yield (t,)+p
 idx={e:i for i,e in enumerate(es)}
 nons=[];cov=[];eligible=[];forces=[];incompat=[0]*17
 for i,(u,v) in enumerate(es):
  non=full&~((1<<u)|(1<<v)|nb[u]|nb[v]);k=cover(non);nons.append(non);cov.append(k);eligible.append(k<=8)
  forces.append({idx[tuple(sorted((a,w)))] for a,b in [(u,v),(v,u)] for w in set(g[a])-{b}-set(g[b])})
 for i,non in enumerate(nons):
  if cov[i]!=8 or non.bit_count()<17:continue
  second=[j for j,(u,v) in enumerate(es) if eligible[j] and non>>u&1 and non>>v&1]
  if not second:continue
  bad=set(second)
  for p in partitions(non,8):
   # remove up to two points, no cross edges, target profile
   mapping={v:b for b,t in enumerate(p) for v in range(21) if t>>v&1}
   cross=[(u,v) for u,v in es if u in mapping and v in mapping and mapping[u]!=mapping[v]]
   viable=set()
   for rem in itertools.combinations(mapping,non.bit_count()-17):
    if any(u not in rem and v not in rem for u,v in cross):continue
    sizes=sorted((t&~sum(1<<x for x in rem)).bit_count() for t in p)
    if tuple(sizes) not in PROFILES:continue
    for j in second:
     u,v=es[j]
     if u not in rem and v not in rem:viable.add(j)
   bad &= viable
   if not bad:break
  for j in bad:incompat[i]|=1<<j;incompat[j]|=1<<i
 components=[];tri_list=[]
 for cc in nx.connected_components(g):
  eds=[i for i,(a,b) in enumerate(es) if a in cc];tris=[]
  for a,b,c in itertools.combinations(sorted(cc),3):
   if g.has_edge(a,b) and g.has_edge(a,c) and g.has_edge(b,c):tris.append((a,b,c))
  opts={}
  for vs in itertools.product(*[(1,2,3) if eligible[i] else (1,2) for i in eds]):
   d=dict(zip(eds,vs));h=sum(1<<i for i in eds if d[i]==3)
   if any(d[j]!=1 for i in eds if d[i]==3 for j in forces[i]):continue
   if any(incompat[i]&h for i in eds if d[i]==3):continue
   up=sum(2**x-1 for x in vs);pen=[];valid=True
   for a,b,c in tris:
    its=[idx[(a,b)],idx[(a,c)],idx[(b,c)]];ds=[d[i] for i in its];lb=max(0,max(ds)+sorted(ds)[1]-4)
    for i,x,y,w in [(its[0],ds[1],ds[2],c),(its[1],ds[0],ds[2],b),(its[2],ds[0],ds[1],a)]:
     if d[i]!=3:continue
     bound=8-cov[i]+bool(nb[w]&nons[i]);ps=triples(x,y,bound)
     if not ps:valid=False;break
     lb=max(lb,min(c for c,r in ps))
    if not valid:break
    pen.append(2**lb-1)
   if not valid:continue
   up-=sum(pen)-(min(pen) if len(cc)==4 and len(eds)==6 else 0)
   if up>opts.get(h,-1):opts[h]=up
  components.append(opts)
 # combine high masks and upper bound, filter incompatible
 upper=[max(o.values(),default=-10000) for o in components]
 if sum(upper)<60:return None,{'sum_upper':sum(upper),'inc':sum(x.bit_count() for x in incompat)//2}
 rem=[sum(upper[i:]) for i in range(len(upper)+1)];surv=[]
 def rec(i,h,v):
  if v+rem[i]<60:return
  if i==len(components):surv.append((h,v));return
  for k,w in components[i].items():
   if any(incompat[j]&h for j in range(17) if k>>j&1):continue
   rec(i+1,h|k,v+w)
 rec(0,0,0)
 return (surv or None),{'sum_upper':sum(upper),'inc':sum(x.bit_count() for x in incompat)//2,'cov':cov}

def dual_bin_filter(d):
 es=[tuple(map(int,x.split(','))) for x in d['s'].split(';') if x];nb=[0]*21;full=(1<<21)-1
 for u,v in es:nb[u]|=1<<v;nb[v]|=1<<u
 @functools.lru_cache(None)
 def cliques(s):
  v=s&-s;n=nb[v.bit_length()-1]&s;out=[v];z=n
  while z:
   if all((z^(1<<i))&~nb[i]==0 for i in range(21) if z>>i&1):out.append(z|v)
   z=(z-1)&n
  return out
 @functools.lru_cache(None)
 def cover(s):
  return 0 if not s else 1+min(cover(s^t) for t in cliques(s))
 def partitions(s,k):
  if not s:
   if k==0:yield ()
   return
  if k==0 or cover(s)>k or s.bit_count()<k:return
  for t in cliques(s):
   for p in partitions(s^t,k-1):yield (t,)+p
 checks=[]
 for i,(u,v) in enumerate(es):
  non=full&~((1<<u)|(1<<v)|nb[u]|nb[v]);emask=sum(1<<j for j,(a,b) in enumerate(es) if non>>a&1 and non>>b&1)
  if not any(h>>i&1 for h,w in d['survivors']):continue
  ps=set()
  for k in range(cover(non),9):
   for p in partitions(non,k):
    m={v:b for b,t in enumerate(p) for v in range(21) if t>>v&1};cross=[(a,b) for a,b in es if a in m and b in m and m[a]!=m[b]]
    inside=sum(1<<j for j,(a,b) in enumerate(es) if a in m and b in m and m[a]==m[b]);bad=0
    if k==8 and len(m)>=17:
     for rem in itertools.combinations(m,len(m)-17):
      if any(a not in rem and b not in rem for a,b in cross):continue
      sizes=sorted((t&~sum(1<<x for x in rem)).bit_count() for t in p)
      if tuple(sizes) not in PROFILES:continue
      bad|=sum(1<<j for j,(a,b) in enumerate(es) if a in m and b in m and a not in rem and b not in rem and m[a]==m[b])
    ps.add((inside,bad))
  pairs=set((emask&~(a|c))|b|e for a,b in ps for c,e in ps)
  # each is set of edges that must NOT be high; keep minimal ones
  mins=[]
  for mask in sorted(pairs,key=int.bit_count):
   if not any((old&mask)==old for old in mins):mins.append(mask)
  checks.append((i,mins))
 out=[(h,w) for h,w in d['survivors'] if all(not h>>i&1 or any(not h&m for m in masks) for i,masks in checks)]
 return out

@functools.lru_cache(None)
def triple_options(dims,bounds):
 lb=max(0,sum(sorted(dims)[1:])-4);hi=min(dims);opts=[]
 for t,tp in itertools.product(range(lb,hi+1),repeat=2):
  if t+tp<sum(dims)-4:continue
  ok=True
  for i,h in enumerate(dims):
   if h!=3:continue
   a,b=[dims[j] for j in range(3) if j!=i];r=tp+1;bound=bounds[i]
   if not a+b-t<=r<=min(4,t+2) or 2**r-2**a-2**b+2**t>bound or 2**(1+t)-2**a-2**b+2**tp>bound:ok=False;break
  if ok:opts.append((2**t-1,2**tp-1))
 return opts


def joint_cases(d):
 g=nx.Graph();g.add_nodes_from(range(21));es=[tuple(map(int,x.split(','))) for x in d['s'].split(';') if x];g.add_edges_from(es)
 nb=[sum(1<<j for j in g[i]) for i in g];full=(1<<21)-1;idx={e:i for i,e in enumerate(es)}
 cov=d['meta']['cov'];nons=[full&~((1<<u)|(1<<v)|nb[u]|nb[v]) for u,v in es]
 forces=[{idx[tuple(sorted((a,w)))] for a,b in [(u,v),(v,u)] for w in set(g[a])-{b}-set(g[b])} for u,v in es]
 components=[]
 for cc in nx.connected_components(g):
  eds=[i for i,(a,b) in enumerate(es) if a in cc];cm=sum(1<<i for i in eds);tris=[]
  for a,b,c in itertools.combinations(sorted(cc),3):
   if g.has_edge(a,b) and g.has_edge(a,c) and g.has_edge(b,c):
    inds=[idx[(a,b)],idx[(a,c)],idx[(b,c)]];bounds=tuple(8-cov[i]+bool(nb[w]&nons[i]) for i,w in zip(inds,[c,b,a]));tris.append((inds,bounds))
  @functools.lru_cache(None)
  def component(h,eds=tuple(eds),tris=tuple((tuple(i),b) for i,b in tris),k4=len(cc)==4 and len(eds)==6):
   lows=set(j for i in eds if h>>i&1 for j in forces[i]);best=-10000;mx={}
   for vs in itertools.product(*[(3,) if h>>i&1 else (1,) if i in lows else (1,2) for i in eds]):
    dd=dict(zip(eds,vs));opts=[triple_options(tuple(dd[i] for i in inds),bounds) for inds,bounds in tris]
    if any(not x for x in opts):continue
    if k4:penalty=min(sum(a+b for a,b in ts)-min(a for a,b in ts)-min(b for a,b in ts) for ts in itertools.product(*opts))
    else:penalty=sum(min(a+b for a,b in x) for x in opts)
    val=2*sum(2**x-1 for x in vs)-penalty
    best=max(best,val)
    for i,x in zip(eds,vs):mx[i,x]=max(mx.get((i,x),-10000),val)
   return best,mx
  components.append((cm,component))
 for h,w in d['survivors']:
  vals=[f(h&cm) for cm,f in components];up=sum(v for v,mx in vals);
  if up<120:continue
  rel=[0]*17
  for v,mx in vals:
   for (i,x),b in mx.items():
    if up-v+b>=120:rel[i]|=1<<(2**x-1)
  assert all(rel)
  yield h,up-120,rel,es


def orbit_cases(es, cases):
    g=nx.Graph();g.add_nodes_from(range(21));g.add_edges_from(es)
    buckets=collections.defaultdict(list)
    for h,holes,rel,edges in cases:
        for i,e in enumerate(es):g.edges[e]['h']=str((h>>i)&1)
        key=nx.weisfeiler_lehman_graph_hash(g,edge_attr='h')
        if any(nx.is_isomorphic(g,g0,edge_match=lambda a,b:a['h']==b['h']) for g0 in buckets[key]):continue
        buckets[key].append(g.copy())
        yield h,holes,rel,edges

if __name__=='__main__':
    import sys
    assert len(sys.argv)>=3
    ss=set()
    for fn in sys.argv[2:]:
        for line in open(fn):
            tag,profile,edges=line.strip().split(' ',2)
            assert tag=='G'
            ss.add(edges)
    print('distinct graph encodings:',len(ss))
    assert len(ss)==65
    n1=n2=n3=total=0
    with open(sys.argv[1],'w') as f:
        for i,s in enumerate(sorted(ss)):
            h,meta=primal_filter(s)
            if not h:continue
            n1+=1;d={'s':s,'survivors':h,'meta':meta}
            h=dual_bin_filter(d)
            if not h:continue
            n2+=1;d['survivors']=h
            cs=list(joint_cases(d))
            if not cs:continue
            n3+=1
            es=cs[0][3]
            out=list(orbit_cases(es,cs))
            total+=len(out)
            for h,holes,rel,es in out:
                f.write(f'{i} {h} {holes} '+' '.join(f'{u} {v} {r}' for (u,v),r in zip(es,rel))+'\n')
            print('graph',i,'orbits',len(out),flush=True)
    print('graph survivors after primal, dual-bin, joint excess:',n1,n2,n3,'high-label orbits:',total)
    assert (n1,n2,n3,total)==(26,23,20,77)
