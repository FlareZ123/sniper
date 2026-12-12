"""Exact replay of the simple planar cubic cycle-spectrum proof.
Requires Python 3.10+ and NetworkX (only for generating planarity certificates).
Run with assertions enabled: python planar_spectrum.py
"""
from itertools import combinations
from collections import Counter, defaultdict
import time
import networkx as nx

def graph(n, edges):
    g=[0]*n
    for a,b in edges:
        assert 0<=a<n and 0<=b<n and a!=b and not (g[a]>>b)&1
        g[a]|=1<<b;g[b]|=1<<a
    return tuple(g)

def edges(g):
    return [(u,v) for u in range(len(g)) for v in range(u+1,len(g)) if (g[u]>>v)&1]

def cycles(g, cap):
    n=len(g);total=0
    def dfs(s,v,free,depth):
        nonlocal total
        if depth>=3 and (g[v]>>s)&1:
            total+=1
            if total>2*cap:return
        nxt=g[v]&free
        while nxt:
            b=nxt&-nxt;nxt-=b;dfs(s,b.bit_length()-1,free^b,depth+1)
            if total>2*cap:return
    for s in range(n):
        dfs(s,s,((1<<n)-1)^((1<<(s+1))-1),1)
        if total>2*cap:return cap+1
    assert total%2==0
    return total//2

def k_connected(g,k):
    n=len(g)
    if n<=k:return False
    for deleted in combinations(range(n),k-1):
        rem=((1<<n)-1)^sum(1<<v for v in deleted);seen=rem&-rem;front=seen
        while front:
            x=front&-front;front-=x;new=g[x.bit_length()-1]&rem&~seen;seen|=new;front|=new
        if seen!=rem:return False
    return True

# exact canonical label by equitable partitions and exhaustive individualization
# canonical key includes n and upper triangle rows.
def canon(g):
 n=len(g)
 def refine(p):
  while True:
   masks=[sum(1<<v for v in cell) for cell in p]
   q=[]
   for cell in p:
    groups=defaultdict(list)
    for v in cell:groups[tuple((g[v]&mask).bit_count() for mask in masks)].append(v)
    q.extend(tuple(groups[k]) for k in sorted(groups))
   if len(q)==len(p):return q
   p=q
 def ir(p):
  p=refine(p)
  if len(p)==n:
   order=[x[0] for x in p];return tuple(sum(1<<j for j,v in enumerate(order) if g[u]>>v&1) for u in order)
  j=min((i for i in range(len(p)) if len(p[i])>1),key=lambda i:(len(p[i]),i));cell=p[j]
  return min(ir(p[:j]+[(v,),tuple(w for w in cell if w!=v)]+p[j+1:]) for v in cell)
 return ir([tuple(range(n))])
def planar(g):
 h=nx.Graph();h.add_nodes_from(range(len(g)));h.add_edges_from(edges(g))
 ok, cert=nx.check_planarity(h,counterexample=True)
 if ok:
  # Independently check the rotation system and Euler characteristic.
  rot={u:list(cert.neighbors_cw_order(u)) for u in h}
  assert all(len(rot[u])==len(set(rot[u])) and set(rot[u])==set(h[u]) for u in h)
  darts={(u,v) for u,v in h.edges for u,v in ((u,v),(v,u))};f=0
  while darts:
   start=next(iter(darts));u,v=start;f+=1
   while True:
    assert (u,v) in darts;darts.remove((u,v));u,v=v,rot[v][(rot[v].index(u)+1)%len(rot[v])]
    if (u,v)==start:break
  assert len(h)-h.number_of_edges()+f==2
 else:
  # Kuratowski subgraph of a cubic graph must subdivide K_{3,3}.
  k=nx.Graph(cert)
  assert all(h.has_edge(u,v) for u,v in k.edges)
  while any(k.degree[u]==2 for u in k):
   u=next(u for u in k if k.degree[u]==2);v,w=list(k[u]);assert v!=w and not k.has_edge(v,w)
   k.remove_node(u);k.add_edge(v,w)
  assert len(k)==6 and k.number_of_edges()==9 and nx.is_bipartite(k) and all(k.degree[u]==3 for u in k)
 return ok
def children(g):
 n=len(g);ee=edges(g)
 for i,j in combinations(range(len(ee)),2):
  a,b=ee[i];c,d=ee[j]
  yield graph(n+2,[e for k,e in enumerate(ee) if k not in (i,j)]+[(a,n),(b,n),(c,n+1),(d,n+1),(n,n+1)])
def primes(cap=131):
 level={canon(graph(4,combinations(range(4),2)))};allg=[]
 while level:
  nxt=set();hist=Counter();seen=set()
  for g in level:
   c=cycles(g,cap);assert c<=cap and k_connected(g,3) and planar(g);hist[c]+=1;allg.append(g)
   for h in children(g):
    if cycles(h,cap)>cap:continue
    hh=canon(h)
    if hh in seen:continue
    seen.add(hh)
    if k_connected(hh,3) and planar(hh):nxt.add(hh)
  print('n',len(next(iter(level))), 'primes',len(level),'next',len(nxt),'hist',sorted(hist.items()),flush=True);level=nxt
 return allg
def cycle_masks(g):
    n=len(g);es=edges(g);idx={e:i for i,e in enumerate(es)};out=[]
    def dfs(st,v,free,depth,mask,first):
        if depth>=3 and (g[v]>>st)&1 and first<v:
            out.append(mask|(1<<idx[tuple(sorted((st,v))) ]))
        nxt=g[v]&free
        while nxt:
            b=nxt&-nxt;nxt-=b;u=b.bit_length()-1
            dfs(st,u,free^b,depth+1,mask|(1<<idx[tuple(sorted((v,u))) ]),u if depth==1 else first)
    for st in range(n):dfs(st,st,((1<<n)-1)^((1<<(st+1))-1),1,0,-1)
    assert len(out)==cycles(g,10**9)
    return es,out

def states(gs, cap):
    cores=[]
    for g in gs:
        es,cs=cycle_masks(g)
        contain=[[j for j,c in enumerate(cs) if c>>i&1] for i in range(len(es))]
        # include all distinguished edges, no orbit reduction
        cores.append((g,es,cs,contain))
    S={} # (p,c,adjacent): witness structure
    def add(T,w):
        p,c,a=T
        if p+c<=cap and T not in S: S[T]=w
    start=time.time();iteration=0
    while True:
        n0=len(S);old=list(S);opts=sorted(set((p,c) for p,c,a in old));
        # series closure
        for i,(p,c) in enumerate(opts):
            for q,d in opts[i:]:add((p*q,c+d,False),('series',(p,c),(q,d)))
        # theta root, at most one direct branch
        op=[(1,0)]+opts
        for i,(p,c) in enumerate(op):
            for q,d in op[i:]:
                if p==q==1:continue
                add((p+q,c+d+p*q,p==1 or q==1),('theta',(p,c),(q,d)))
        # simple prime roots; enumerate non-direct replacements only, with closure cutoff
        for g,es,cs,contain in cores:
            # one assignment applies to all still-direct edges as possible marked root edges
            n=len(es);vals=[1]*len(cs)
            def rec(start,cycs,total,internal,used,assign):
                # cycles through an unexpanded edge e give p for root
                for e in range(n):
                    if used>>e&1:continue
                    p=sum(cycs[j] for j in contain[e]);add((p,total-p,False),('core',g,e,tuple(assign)))
                for e in range(start,n):
                    indices=contain[e];p0=sum(cycs[j] for j in indices)
                    for p,c in opts:
                        if (p-1)*p0>cap-total:break
                        newtotal=total+(p-1)*p0+c
                        if newtotal>cap:continue
                        cy=cycs.copy()
                        for j in indices:cy[j]*=p
                        rec(e+1,cy,newtotal,internal+c,used|(1<<e),assign+[(e,p,c)])
            rec(0,vals,len(cs),0,0,[])
        print('round',iteration,'states',len(S),'new',len(S)-n0,'secs',round(time.time()-start,3),flush=True);iteration+=1
        if len(S)==n0:break
    spectrum={p+c for p,c,a in S if not a}
    print('spectrum',sorted(spectrum),'missing',[c for c in range(1,cap+1) if c not in spectrum],flush=True)
    return S


def multi_from_edges(n,es):
 a=[[] for _ in range(n)]
 for u,v in es:
  assert u!=v
  a[u].append(v);a[v].append(u)
 return tuple(tuple(sorted(row)) for row in a)
def multi_edges(g):return [(u,v) for u,row in enumerate(g) for v in row if u<v]
def multi_cycles(g,cap):
 n=len(g);total=2*sum(k*(k-1)//2 for u,row in enumerate(g) for v,k in Counter(row).items() if u<v)
 if total>2*cap:return cap+1
 # DFS weighted adjacency via repeated multi_edges; length>=3 multi_cycles only.
 def dfs(s,v,free,depth):
  nonlocal total
  if depth>=3:
   total+=g[v].count(s)
   if total>2*cap:return
  for u in g[v]:
   if free>>u&1:
    dfs(s,u,free^(1<<u),depth+1)
    if total>2*cap:return
 for s in range(n):
  dfs(s,s,((1<<n)-1)^((1<<(s+1))-1),1)
  if total>2*cap:return cap+1
 assert total%2==0
 return total//2

def multi_canon(g):
 n=len(g)
 def refine(p):
  while True:
   colors=[0]*n
   for i,cell in enumerate(p):
    for v in cell:colors[v]=i
   q=[]
   for cell in p:
    groups=defaultdict(list)
    for v in cell:groups[tuple(sorted(colors[u] for u in g[v]))].append(v)
    q.extend(tuple(groups[k]) for k in sorted(groups))
   if len(q)==len(p):return q
   p=q
 def ir(p):
  p=refine(p)
  if len(p)==n:
   order=[x[0] for x in p];idx=[0]*n
   for j,v in enumerate(order):idx[v]=j
   return tuple(tuple(sorted(idx[v] for v in g[u])) for u in order)
  j=min((i for i in range(len(p)) if len(p[i])>1),key=lambda i:(len(p[i]),i));cell=p[j]
  return min(ir(p[:j]+[(v,),tuple(w for w in cell if w!=v)]+p[j+1:]) for v in cell)
 return ir([tuple(range(n))])
def multi_planar(g):
 return planar(graph(len(g),set(multi_edges(g))))
def multi_children(g):
 n=len(g);ee=multi_edges(g);seen=set()
 # same-edge operation inserts two vertices with double edge between them
 for i,(a,b) in enumerate(ee):
  if (a,b) in seen:continue
  seen.add((a,b));yield multi_from_edges(n+2,ee[:i]+ee[i+1:]+[(a,n),(n,n+1),(n,n+1),(n+1,b)])
 seen=set()
 for i,j in combinations(range(len(ee)),2):
  a,b=ee[i];c,d=ee[j]
  if ((a,b),(c,d)) in seen:continue
  seen.add(((a,b),(c,d)))
  yield multi_from_edges(n+2,[e for k,e in enumerate(ee) if k not in (i,j)]+[(a,n),(b,n),(c,n+1),(d,n+1),(n,n+1)])
def multi_simple(g):return all(len(set(row))==3 for row in g)
def ear_check(cap=131):
 level={multi_from_edges(2,[(0,1)]*3)};tot=Counter();witness={};start=time.time();sizes=[]
 while level:
  nxt=set();hist=Counter();seen=set()
  for g in level:
   c=multi_cycles(g,cap);assert c<=cap
   if multi_simple(g):hist[c]+=1;witness.setdefault(c,g)
   for h in multi_children(g):
    if multi_cycles(h,cap)>cap:continue
    hh=multi_canon(h)
    if hh in seen:continue
    seen.add(hh)
    if multi_planar(hh):nxt.add(hh)
  sizes.append(len(level));tot.update(hist)
  print('n',len(next(iter(level))), 'graphs',len(level),'multi_simple',sum(hist.values()),'next',len(nxt),'secs',round(time.time()-start,2),flush=True);level=nxt
 print('ear levels',sizes,'possible',sorted(tot),flush=True)
 assert cap==42 and sizes==[1,2,4,13,40,40,18] and sorted(tot)==[7,14,22,26,28,30,38,39,41]

def ladder_coverage(gs, cap=2498):
    opts=set()
    for g in gs:
        es,cs=cycle_masks(g)
        for i in range(len(es)):
            p=sum(1 for c in cs if c>>i&1)
            q=len(cs)-p; w=p*(p-1)//2-q
            assert p>1 and w>=0
            opts.add((p,w))
    assert len(opts)==68
    maxS=150
    P=[defaultdict(int) for _ in range(maxS+1)];P[0][(0,0)]=1
    for S in range(maxS+1):
        for (g,k),bits in list(P[S].items()):
            for p,w in [(1,0)]+sorted(opts):
                if S+p<=maxS:
                    P[S+p][(min(2,g+(p>1)),min(4,k+1))]|=bits<<w
    covered=set()
    for S in range(maxS+1):
        bits=P[S][(2,4)]
        while bits:
            b=bits&-bits;bits-=b;d=b.bit_length()-1;C=S*(S-1)//2-d
            if 1<=C<=cap:covered.add(C)
    assert len(covered)==2383
    return covered

MISSING={1,2,3,4,5,6,8,9,10,11,12,13,15,16,17,18,19,20,21,23,24,25,27,29,31,32,33,34,35,36,37,40,42,43,44,45,48,51,54,56,58,59,62,64,67,68,70,75,78,86,90,107,112,115,123,131}

def check_residues():
    found=set()
    for a in range(45):
        for b in range(10):
            for c in range(7):
                W=3*a+14*b+22*c
                if W<=132 and 77*(4*a+7*b+8*c)<=14*W+3122:found.add(W%77)
    assert found==set(range(77))
    assert (77*(73-10)-3122)//14==123
    assert (77*(74-10)-3122)//14>=73+55
    assert 73*72//2-6-123==2499

if __name__=='__main__':
    check_residues()
    ear_check(42)
    gs=primes(213)
    assert Counter(map(len,gs))=={4:1,6:1,8:2,10:5,12:14,14:50}
    S=states(gs,213)
    N={p+c for p,c,a in S if not a}
    L=ladder_coverage([g for g in gs if cycles(g,131)<=131])
    assert set(range(1,214))-N==MISSING, sorted(set(range(1,214))-N)
    assert N|L==set(range(1,2499))-MISSING, sorted(set(range(1,2499))-N-L)
    print('PASS: exact spectrum through 2498; missing',sorted(MISSING),flush=True)
