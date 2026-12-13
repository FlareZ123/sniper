"""Finite diagnostics for the cubic maximum-attainment construction.
Run Python 3 + networkx. The unbounded tiling and forbidden-family proof is separate.
"""
from functools import lru_cache
import networkx as nx

EDGES=[(0,8),(0,3),(0,9),(1,3),(1,9),(1,7),(2,4),(2,13),(2,12),(4,9),(4,5),(5,14),(5,8),(6,10),(6,16),(6,15),(7,12),(7,8),(10,11),(10,17),(11,14),(11,15),(12,13),(13,15),(14,16),(16,17)]
TILES=[(2,4,2,1),(2,2,2,0),(1,1,3,1),(1,2,3,2),(3,1,3,3),(0,1,3,1),(0,0,0,1),(3,1,0,2),(0,2,1,2),(1,2,1,4),(3,3,1,2)]
H=nx.Graph(); H.add_nodes_from(range(18)); H.add_edges_from(EDGES)
assert nx.is_connected(H)
assert all(H.degree(v)==(2 if v in (3,17) else 3) for v in H)
# Independent enumeration, separate from the Lean recurrence.
counts=[[0,0],[0,0]]
edge_masks=[(1<<u)|(1<<v) for u,v in EDGES]
for s in range(1<<18):
    if all(s&m!=m for m in edge_masks):counts[(s>>3)&1][(s>>17)&1]+=1
assert counts==[[1273,603],[608,288]],counts
print('H terminal-state counts by exhaustive 2^18 subsets:',counts)
K=nx.disjoint_union(H,H);K.add_edge(17,35)
assert sorted(v for v in K if K.degree(v)==2)==[3,21]
assert nx.shortest_path_length(K,3,21)==13
# Independently count the joined connector with optional terminal deletions.
def Z(G,removed=()):
    vs=list(G);pos={v:i for i,v in enumerate(vs)}
    ad=[sum(1<<pos[u] for u in G[v]) for v in vs]
    @lru_cache(None)
    def go(s):
        if not s:return 1
        i=max((i for i in range(len(vs)) if s>>i&1),key=lambda j:(ad[j]&s).bit_count())
        return go(s^(1<<i))+go(s&~((1<<i)|ad[i]))
    return go(((1<<len(vs))-1)&~sum(1<<pos[u] for u in removed))
for u,v in [(False,False),(False,True),(True,False),(True,True)]:
    expected=703*(67 if u else 99)*(67 if v else 99)
    assert Z(K,([3] if u else [])+([21] if v else []))==expected
print('36-vertex connector all four conditioned counts verified by recurrence')

def on_short_cycle(G,v):
    # A cycle through v of length <=5 iff two distinct neighbors can
    # be joined avoiding v by a path of length <=3.
    neigh=list(G[v]);targets=set(neigh)
    for u in neigh:
        seen={v,u};front={u}
        for _ in range(3):
            front={w for z in front for w in G[z] if w not in seen}
            if front & (targets-{u}):return True
            seen |= front
    return False
assert all(on_short_cycle(H,v) for v in H)

def gaps(t,s=11):return (1,3,5,4*s+5) if t is None else (1,3,2*t+5,4*s+3-2*t)
def code(t,s=11):
    gs=gaps(t,s);q=sum(gs);assert all(g%2==1 for g in gs) and list(gs)==sorted(set(gs));positions=[0]
    for g in gs[:-1]:positions.append(positions[-1]+g)
    internal=[]
    for p,g in zip(positions,gs):
        internal.extend(((p+j)%q,(p+j+1)%q) for j in range(1,g,2))
    return q,positions,internal

def decode_cycle(GU,comp,partners):
    u=next(iter(comp));prev=None;cy=[]
    while True:
        cy.append(u);ns=[v for v in GU[u] if v!=prev];v=ns[0]
        if v==cy[0]:break
        assert v not in cy
        prev,u=u,v
    assert set(cy)==set(comp)
    ext={u for u in comp if partners[u] not in comp};assert len(ext)==4
    matches=[]
    for seq in (cy,cy[::-1]):
        for i,u in enumerate(seq):
            if u not in ext:continue
            rr=seq[i:]+seq[:i];p=[j for j,w in enumerate(rr) if w in ext]
            gs=[p[j+1]-p[j] for j in range(3)]+[len(rr)-p[-1]]
            if gs==sorted(set(gs)):matches.append((rr,p,gs))
    assert len(matches)==1,matches
    rr,p,gs=matches[0];q=len(rr);t=None if q==58 else (gs[2]-5)//2
    assert gs==list(gaps(t)) and sum(gs)==q
    if t is not None:assert 0<=t<11
    for a,g in zip(p,gs):
        for j in range(1,g,2):assert partners[rr[(a+j)%q]]==rr[(a+j+1)%q]
    return t,[rr[j] for j in p]

def make_patch(n):
    # Tiles stored E,N,W,S. Grid index y increases northward.
    a={}
    def search(i):
        if i==n*n:return True
        x,y=i%n,i//n
        for t,(e,nn,w,s) in enumerate(TILES):
            if x and TILES[a[x-1,y]][0]!=w:continue
            if y and TILES[a[x,y-1]][1]!=s:continue
            a[x,y]=t
            if search(i+1):return True
            del a[x,y]
        return False
    assert search(0)
    return a

def make_torus(L):
    patch=make_patch(L-2);G=nx.Graph();modules={};ports={};pairs=[];cursor=0
    for y in range(L):
        for x in range(L):
            t=patch.get((x-1,y-1));q,p,internal=code(t)
            us=list(range(cursor,cursor+q));cursor+=q
            modules[x,y]=us;ports[x,y]=[us[i] for i in p]
            G.add_edges_from((us[i],us[(i+1)%q]) for i in range(q))
            pairs.extend((us[i],us[j]) for i,j in internal)
    for y in range(L):
        for x in range(L):
            N,E,S,W=ports[x,y]
            pairs.append((N,ports[x,(y+1)%L][2]));pairs.append((E,ports[(x+1)%L,y][3]))
    P=cursor;assert len(pairs)*2==P and len(set(sum(([u,v] for u,v in pairs),[])))==P
    for u,v in pairs:
        b=cursor;cursor+=36;G.add_edges_from((b+a,b+c) for a,c in K.edges());G.add_edge(u,b+3);G.add_edge(v,b+21)
    assert len(G)==19*P and all(G.degree(v)==3 for v in G) and nx.is_connected(G)
    # Recover everything from the uncolored graph alone.
    short={v for v in G if on_short_cycle(G,v)};U=set(G)-short;assert U==set(range(P));GU=G.subgraph(U)
    partner={}
    for comp in nx.connected_components(G.subgraph(short)):
        sub=G.subgraph(comp);assert len(comp)==36 and nx.is_isomorphic(sub,K)
        tt=[v for v in comp if sub.degree(v)==2];a,b=[next(w for w in G[v] if w not in comp) for v in tt]
        partner[a]=b;partner[b]=a
    assert set(partner)==U
    recover={};label={}
    for comp in nx.connected_components(GU):
        t,ps=decode_cycle(GU,comp,partner);m=min(comp);recover[m]=(t,ps)
        for j,p in enumerate(ps):label[p]=(m,j)
    assert len(recover)==L*L
    maps={}
    for m,(t,ps) in recover.items():
        nn=[]
        for j,p in enumerate(ps):
            m2,j2=label[partner[p]];assert j2==(j+2)%4
            t2=recover[m2][0]
            if t is not None and t2 is not None:
                # N,E,S,W to E,N,W,S indices.
                ix=[1,0,3,2];assert TILES[t][ix[j]]==TILES[t2][ix[j2]]
            nn.append(m2)
        maps[m]=nn
    for m,ns in maps.items():assert maps[ns[0]][1]==maps[ns[1]][0]
    print(f'{L}x{L} torus: {len(G)} vertices, {len(recover)} recovered modules, {len(short)//36} connectors; all rules verified')
    return G

for t in range(11):
    q,ps,internal=code(t);assert q==56 and len(internal)==26
assert code(None)[0]==58
make_torus(3);make_torus(5)
