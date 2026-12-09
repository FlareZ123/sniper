#!/usr/bin/env python3
"""Structural criterion for all-increasing cactus cycle blocks.
A reference verifier uses exhaustive optional cut subsets to compute outside
profiles. The theorem permits linear rerooted message computation instead.
"""
import itertools,random,networkx as nx
from pathlib import Path
from importlib.util import spec_from_file_location,module_from_spec
spec=spec_from_file_location("profiles",Path(__file__).with_name("cactus-deletion-profiles-agent35.py"))
profiles=module_from_spec(spec);spec.loader.exec_module(profiles)
brute_M=profiles.brute_M;random_cactus=profiles.random_cactus

# Compute a directed outside profile by independent cut enumeration.
def outside_profile(G,Bedges,v):
    g=G.copy();g.remove_edges_from(Bedges);S=nx.node_connected_component(g,v);g=g.subgraph(S)
    E=list(g.edges);V=list(g);ix={x:i for i,x in enumerate(V)};n=len(V)
    def one(t):
        cap=[G.degree(x)//2-(t if x==v else 0) for x in V]
        if min(cap)<0:return None
        cur=[0]*n;ans=0
        def rec(j,F):
            nonlocal ans
            if j==len(E):
                p=list(range(n));cc=n
                def find(x):
                    while p[x]!=x:x=p[x]
                    return x
                for i,(a,b) in enumerate(E):
                    if F>>i&1:continue
                    a,b=find(ix[a]),find(ix[b])
                    if a!=b:p[a]=b;cc-=1
                ans=max(ans,cc-1);return
            rec(j+1,F);a,b=map(ix.get,E[j])
            if cur[a]<cap[a] and cur[b]<cap[b]:
                cur[a]+=1;cur[b]+=1;rec(j+1,F|(1<<j));cur[a]-=1;cur[b]-=1
        rec(0,0);return ans
    return tuple(one(t) for t in range(3))

def cycle_order(edges):
    h=nx.Graph();h.add_edges_from(edges);root=next(iter(h));seq=[root];prev=root;cur=next(iter(h[root]))
    while cur!=root:
        seq.append(cur);prev,cur=cur,next(x for x in h[cur] if x!=prev)
    return seq

def type_of(A):
    a,b,c=A
    assert a is not None and b is not None # cycle degree >=2
    c1=a-b;c2=None if c is None else a-c
    assert c1 in (0,1) and (c2 is None or c2 in (c1,c1+1))
    if c1==0:return 2 if c2==0 else 1
    if c2==1:return 'T'
    return 'B'

def classify_cycle(seq,types,even):
    """Returns bool and diagnostic; uses only cycle order/types/parities."""
    L=len(seq);ixtype=[types[x] for x in seq];ixeven=[even[x] for x in seq]
    if any(ixeven[i] and ixeven[(i+1)%L] for i in range(L)):return False,'even-even'
    if any(ixeven[i] and ixtype[i]=='B' for i in range(L)):return False,'even blocked'
    free=[i for i in range(L) if ixtype[i] in (1,2)]
    if len(free)<2:return False,'fewer than two free vertices'
    # full effective chains, each oriented forward from a free vertex.
    Hedges=[];inc={i:[] for i in free};chain_of={}
    for i in free:
        j=(i+1)%L;mid=[]
        while ixtype[j]=='T':mid.append(j);j=(j+1)%L
        if ixtype[j] in (1,2):
            assert i!=j
            k=len(Hedges);Hedges.append((i,j,mid));inc[i].append(k);inc[j].append(k)
            for w in mid:chain_of[w]=k
    if not Hedges:return False,'no effective edge'
    conflict=nx.Graph();conflict.add_nodes_from(range(len(Hedges)))
    for v in free:
        if ixtype[v]==1 and len(inc[v])==2:conflict.add_edge(*inc[v])
    flex={v:True for v in free};can_omit_pair={}
    for C in nx.connected_components(conflict):
        h=conflict.subgraph(C);n=len(C)
        if h.number_of_edges()==n:
            # cycle (simple conflict graph; parallel effective edges give K2).
            assert all(d==2 for _,d in h.degree())
            for a,b in h.edges:can_omit_pair[frozenset((a,b))]=bool(n%2)
        else:
            assert h.number_of_edges()==n-1 and all(d<=2 for _,d in h.degree())
            if n%2:return False,'odd conflict path'
            x=next(v for v,d in h.degree() if d==1);prev=None;order=[]
            while x is not None:
                order.append(x);prev,x=x,next((y for y in h[x] if y!=prev),None)
            assert len(order)==n
            for i,(a,b) in enumerate(zip(order,order[1:]),1):can_omit_pair[frozenset((a,b))]=(i%2==0)
    for v in free:
        if ixtype[v]==1 and len(inc[v])==2:flex[v]=can_omit_pair[frozenset(inc[v])]
        if ixeven[v] and not flex[v]:return False,'even free not flexible'
    for v in range(L):
        if not ixeven[v] or ixtype[v]!='T':continue
        if v not in chain_of:return False,'even transit not in full chain'
        a,b,_=Hedges[chain_of[v]]
        if not flex[a] or not flex[b]:return False,'even transit endpoint not flexible'
    return True,'all cycle edges increase'

def structural_critical(G):
    if not G.number_of_edges():return False
    for edges in nx.biconnected_component_edges(G):
        if len(edges)==1:
            u,v=edges[0];A=outside_profile(G,edges,u);B=outside_profile(G,edges,v)
            eu=None if A[1] is None else A[0]-A[1];ev=None if B[1] is None else B[0]-B[1]
            if (G.degree(u)%2==0 and eu==1) or (G.degree(v)%2==0 and ev==1) or eu==ev==0:return False
        else:
            seq=cycle_order(edges);types={v:type_of(outside_profile(G,edges,v)) for v in seq};even={v:G.degree(v)%2==0 for v in seq}
            ok,_=classify_cycle(seq,types,even)
            if not ok:return False
    return True

def check(G):
    m=brute_M(G);allinc=bool(G.number_of_edges())
    for edges in nx.biconnected_component_edges(G):
        actual=True
        for e in edges:
            g=G.copy();g.remove_edge(*e);actual &= brute_M(g)==m+1
        if len(edges)>1:
            seq=cycle_order(edges);types={v:type_of(outside_profile(G,edges,v)) for v in seq};even={v:G.degree(v)%2==0 for v in seq}
            ok,why=classify_cycle(seq,types,even)
            assert ok==actual,(list(G.edges),seq,types,even,ok,actual,why)
        allinc &= actual
    assert structural_critical(G)==allinc,(list(G.edges),allinc)

# Abstract test enumerates every possible cycle message/parity profile,
# including some that may not be realizable by an actual outside cactus.
def abstract_actual(types,even):
    L=len(types);cost={1:(0,0,1),2:(0,0,0),'T':(0,1,1),'B':(0,1,2)}
    C=[cost[x] for x in types];best=-1;opts=[]
    for F in range(1<<L):
        t=[((F>>i)&1)+((F>>((i-1)%L))&1) for i in range(L)]
        score=F.bit_count()-sum(C[i][t[i]] for i in range(L))
        if score>best:best=score;opts=[]
        if score==best:opts.append((F,t))
    if best<1:return False
    for i in range(L):
        j=(i+1)%L
        if not any(not(F>>i&1) and (not even[i] or C[i][t[i]+1]==C[i][t[i]]) and (not even[j] or C[j][t[j]+1]==C[j][t[j]]) for F,t in opts):return False
    return True

def abstract_tests():
    # Exclude adjacent even endpoints, since all-increasing is impossible
    # there for any realizable original graph. The mathematical equivalence
    # is otherwise independent of outside profile realizability.
    count=0
    for n in range(3,8):
        seq=list(range(n));par=[p for p in itertools.product((False,True),repeat=n) if not any(p[i] and p[(i+1)%n] for i in range(n))]
        for ty in itertools.product((1,2,'T','B'),repeat=n):
            if n>=7 and ty[0]!=1:continue # deterministic bounded subset
            types=dict(enumerate(ty))
            for ev in par:
                ok,why=classify_cycle(seq,types,dict(enumerate(ev)));a=abstract_actual(ty,ev)
                assert ok==a,(ty,ev,ok,a,why);count+=1
    print('abstract profiles checked',count,flush=True)

if __name__=='__main__':
    n=0
    for g in nx.graph_atlas_g():
        if all(len(S)==2 or g.subgraph(S).number_of_edges()==len(S) for S in nx.biconnected_components(g)):
            check(g);n+=1
    print('atlas cacti',n,flush=True)
    r=random.Random(3506401)
    for i in range(250):check(random_cactus(r,r.randint(3,12)))
    print('250 random cacti',flush=True)
    abstract_tests()
