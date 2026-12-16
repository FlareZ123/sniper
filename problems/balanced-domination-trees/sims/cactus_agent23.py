"""Bounded-width exact equality menus and cactus BDF DP."""
from fractions import Fraction
from itertools import product
from random import Random
import heapq
import networkx as nx
from linear_max_agent23 import select,quadratic,LABELS
def hull(x):
    h=[]
    for a,b in sorted(x.items()):
        while len(h)>=2 and (h[-1][1]-h[-2][1])*(a-h[-1][0]) <= (b-h[-1][1])*(h[-1][0]-h[-2][0]):h.pop()
        h.append((a,b))
    return h
def width_combine(items,t):
    if any(not x for x in items):return None
    keys=[sorted(x) for x in items]
    lower=sum(k[0] for k in keys);upper=sum(k[-1] for k in keys)
    W=max((k[-1]-k[0] for k in keys),default=0)
    if not lower<=t<=upper:return None
    if t==lower:return sum(x[k[0]] for x,k in zip(items,keys))
    if t==upper:return sum(x[k[-1]] for x,k in zip(items,keys))
    slopes=[]
    for x in items:
        h=hull(x)
        for (a,b),(c,d) in zip(h,h[1:]):slopes.extend([Fraction(d-b,c-a)]*(c-a))
    lam=select(slopes,upper-t);num,den=lam.numerator,lam.denominator
    tied=[]
    for x in items:
        m=max(den*w-num*y for y,w in x.items())
        tied.append(sorted(y for y,w in x.items() if den*w-num*y==m))
    base=[k[0] for k in tied];r=t-sum(base)
    assert 0<=r<=sum(k[-1]-k[0] for k in tied)
    for i,k in enumerate(tied):
        gap=k[-1]-k[0]
        if gap<=r:base[i]=k[-1];r-=gap
    assert 0<=r<W
    value=sum(x[y] for x,y in zip(items,base))
    if not r:return value
    L=2*W-1;best={}
    for i,x in enumerate(items):
        y=base[i]
        for z,s in x.items():
            if z==y:continue
            delta=z-y;loss=den*(x[y]-s)+num*delta
            assert loss>=0
            q=best.setdefault(delta,[]);item=(-loss,-i)
            if len(q)<L:heapq.heappush(q,item)
            elif item>q[0]:heapq.heapreplace(q,item)
    grouped={}
    for delta,heap in best.items():
        for loss,i in heap:grouped.setdefault(-i,[]).append((delta,-loss))
    dp={(0,0):0}
    for moves in grouped.values():
        nd=dp.copy()
        for (cnt,s),w in dp.items():
            if cnt==L:continue
            for d,c in moves:
                key=(cnt+1,s+d);v=w+c
                if key not in nd or v<nd[key]:nd[key]=v
        dp=nd
    loss=min((w for (cnt,s),w in dp.items() if s==r),default=None)
    if loss is None:return None
    assert (num*r-loss)%den==0
    return value+(num*r-loss)//den
def cactus_dp(g,weight=None,combine=width_combine):
    if weight is None:weight={v:1 for v in g}
    if not g:return 0
    if not nx.is_connected(g):return sum(cactus_dp(g.subgraph(c),weight,combine) for c in nx.connected_components(g))
    blocks=[];inc={v:[] for v in g}
    for edges in nx.biconnected_component_edges(g):
        adj={}
        for u,v in edges:adj.setdefault(u,[]).append(v);adj.setdefault(v,[]).append(u)
        if len(adj)>2 and not all(len(a)==2 for a in adj.values()):raise ValueError('not cactus')
        i=len(blocks);blocks.append(adj)
        for v in adj:inc[v].append(i)
    root=next(iter(g));vp={root:None};bp={};order=[(0,root)]
    for typ,v in order:
        if typ==0:
            for i in inc[v]:
                if i!=vp[v]:bp[i]=v;order.append((1,i))
        else:
            for u in blocks[v]:
                if u!=bp[v]:vp[u]=v;order.append((0,u))
    VD={};BM={}
    for typ,v in reversed(order):
        if typ==0:
            tab={}
            for x in LABELS:
                menus=[BM[i][x] for i in inc[v] if i!=vp[v]]
                for p in range(-2,3):
                    w=combine(menus,-p-x);tab[p,x]=None if w is None else weight[v]*x+w
            VD[v]=tab
        else:
            adj=blocks[v];parent=bp[v];tab={x:{} for x in LABELS}
            if len(adj)==2:
                u=adj[parent][0]
                for x in LABELS:tab[x]={y:w for y in LABELS if (w:=VD[u][x,y]) is not None}
            else:
                cycle=[parent];prev=parent;cur=adj[parent][0]
                while cur!=parent:
                    cycle.append(cur);nxt=next(u for u in adj[cur] if u!=prev);prev,cur=cur,nxt
                assert len(cycle)==len(adj)
                l=len(cycle)
                for x,a,b in product(LABELS,repeat=3):
                    dp={(x,a):0}
                    for i in range(1,l):
                        nd={};allowed=(x,) if i==l-1 else (b,) if i==l-2 else LABELS
                        for (p,y),w in dp.items():
                            for z in allowed:
                                u=VD[cycle[i]][p+z,y]
                                if u is None:continue
                                key=(y,z);s=w+u
                                if key not in nd or s>nd[key]:nd[key]=s
                        dp=nd
                    if dp:
                        val=max(dp.values());s=a+b
                        if s not in tab[x] or val>tab[x][s]:tab[x][s]=val
            BM[v]=tab
    return max(VD[root][0,x] for x in LABELS if VD[root][0,x] is not None)
def brute(g,weight):
    vs=list(g);ix={v:i for i,v in enumerate(vs)};neigh=[[ix[u] for u in g[v]] for v in vs]
    return max(sum(weight[v]*f[i] for i,v in enumerate(vs)) for f in product(LABELS,repeat=len(vs)) if all(f[i]+sum(f[j] for j in ns)==0 for i,ns in enumerate(neigh)))
def random_cactus(n,rng):
    g=nx.Graph();g.add_node(0)
    while len(g)<n:
        u=rng.randrange(len(g));a=len(g);k=rng.randrange(1,min(6,n-a)+1)
        if k==1:g.add_edge(u,a)
        else:nx.add_cycle(g,[u]+list(range(a,a+k)))
    return g
def check():
    rng=Random(23028803)
    for W in range(1,9):
        for _ in range(2000):
            n=rng.randrange(13);items=[]
            for i in range(n):
                a=rng.randrange(-5,6);items.append({y:rng.randrange(-20,21) for y in range(a,a+W+1) if rng.randrange(3)})
            t=rng.randrange(-5*n-1,(5+W)*n+2)
            assert width_combine(items,t)==quadratic(items,t)
    print('bounded-width equality menus: 16000')
    atlas=0
    for g in nx.graph_atlas_g():
        if not g or not nx.is_connected(g):continue
        if any(len(c)>1 and len(c)!=len(set(v for e in c for v in e)) for c in nx.biconnected_component_edges(g)):continue
        for w in ({v:1 for v in g},{v:rng.randrange(-5,6) for v in g}):
            assert cactus_dp(g,w)==brute(g,w)
        atlas+=1
    print('all connected unlabeled cacti through 7:',atlas)
    for n in range(1,11):
        for _ in range(20):
            g=random_cactus(n,rng);w={v:rng.randrange(-4,5) for v in g}
            assert cactus_dp(g,w)==brute(g,w)
    print('200 random weighted brute checks')
    for n in (20,100,500,2000):
        for _ in range(10):
            g=random_cactus(n,rng);w={v:rng.randrange(-100,101) for v in g}
            assert cactus_dp(g,w)==cactus_dp(g,w,quadratic)
    print('40 larger weighted quadratic comparisons')
    g=nx.Graph();g.add_node(0)
    for i in range(1,10001):nx.add_cycle(g,[0,2*i-1,2*i])
    assert cactus_dp(g)==0
    g=nx.cycle_graph(3)
    for v in range(3):
        for _ in range(3):a=len(g);nx.add_cycle(g,[v,a,a+1])
    assert cactus_dp(g)==6
    print('20001-vertex windmill and 21-vertex example pass')
if __name__=='__main__':check()
