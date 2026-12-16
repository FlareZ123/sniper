"""Construct the mixed-multiplicity three-palette parity theorem.
Input: finite simple NetworkX graph, positive bouquet multiplicities, proper
four-coloring of the two induced core-degree parity layers (0,1,2,3).
Here 1,2 are the two allowed nonbackground core markers, 3 is their sum.
This implements the new mixed case; no-M components use the earlier theorem.
"""
from collections import Counter, deque
from itertools import combinations
from random import Random
import networkx as nx

def edge(u,v):
    return frozenset((u,v))

def tjoin(g, target):
    """Return actual edges with prescribed mod-2 degree on every vertex."""
    chosen=set()
    for comp in nx.connected_components(g):
        root=next(iter(comp)); par={root:None}; order=[root]
        for u in order:
            for v in g[u]:
                if v not in par: par[v]=u;order.append(v)
        q={u:int(target[u]) for u in comp}
        for u in reversed(order[1:]):
            if q[u]:
                v=par[u]; chosen.add(edge(u,v));q[v]^=1
        assert not q[root]
    return chosen

def solve_mixed(g,k,p):
    assert nx.is_connected(g) and not nx.number_of_selfloops(g)
    even={v for v in g if g.degree(v)%2==0}
    M={v for v in even if k[v]%2==0}; assert M
    h=g.subgraph(even);p=dict(p)
    assert all(p[u]!=p[v] for u,v in g.edges if (u in even)==(v in even))
    # Kempe improvements, each strictly increases #M-zero or decreases #M-c.
    if not any(p[v]==0 for v in M):
        col=p[next(iter(M))]
        for v in even:
            if p[v]==col:p[v]=0
            elif p[v]==0:p[v]=col
    swaps=0
    while True:
        changed=False
        for x,y,source,target in [(0,1,1,0),(0,2,2,0),(1,3,3,1),(2,3,3,2)]:
            for C in nx.connected_components(h.subgraph([v for v in even if p[v] in (x,y)])):
                if any(v in M and p[v]==source for v in C) and not any(v in M and p[v]==target for v in C):
                    for v in C:p[v]=y if p[v]==x else x
                    swaps+=1;changed=True;break
            if changed:break
        if not changed:break
    assert swaps<=2*len(M)
    roots={v for v in M if p[v]==0};assert roots
    G=[];reach=[]
    for bit in (1,2):
        J=nx.Graph();J.add_nodes_from(g)
        J.add_edges_from((u,v) for u,v in h.edges if frozenset((p[u],p[v])) in (frozenset((0,bit)),frozenset((bit,3))))
        R=set().union(*(C for C in nx.connected_components(J) if C & roots))
        assert all(v in R for v in M if p[v]&bit)
        F=nx.Graph();F.add_nodes_from(g);F.add_edges_from(J.subgraph(R).edges)
        G.append(F);reach.append(R)
    # Multi-source forest extension: no protected edge touches an uncovered vertex.
    typ={v:0 if v in reach[0] else 1 for v in reach[0]|reach[1]}
    Q=deque(typ)
    while Q:
        u=Q.popleft();i=typ[u]
        for v in g[u]:
            if v not in typ:
                typ[v]=i;G[i].add_edge(u,v);reach[i].add(v);Q.append(v)
    assert len(typ)==len(g)
    assert not {edge(u,v) for u,v in G[0].edges}&{edge(u,v) for u,v in G[1].edges}
    s={v:(p[v] if v in M else 0) for v in g}
    for v in g:
        if p[v]==0 and k[v]==1:s[v]=1<<typ[v]
    labels={edge(u,v):0 for u,v in g.edges}
    for i,J in enumerate(G):
        bit=1<<i
        target={v:bool(s[v]&bit) for v in g}
        for C in nx.connected_components(J):
            if sum(target[v] for v in C)%2:
                r=next(iter(C&roots));target[r]=not target[r];s[r]^=bit
        for e in tjoin(J,target):
            assert labels[e]==0;labels[e]=bit
    # Verify actual core boundary before constructing triangles.
    for v in g:
        z=0
        for w in g[v]:z^=labels[edge(v,w)]
        assert z==s[v]
    return p,s,labels,swaps

def port_sums(n,t):
    """n nonzero vectors with given XOR t, for n>=2."""
    if n==2:return next([a,b] for a in (1,2,3) for b in (1,2,3) if a^b==t)
    if n%2==0:return port_sums(2,t)+[1]*(n-2)
    return port_sums(2,t^1)+[1]*(n-2)

def literal_check(g,k,p,s,labels):
    """Build all actual private vertices/edges; compare 3 count bits on each edge."""
    eds=[(u,v,labels[edge(u,v)]) for u,v in g.edges]
    for v in g:
        if g.degree(v)%2==0 and p[v]!=0:
            ts=[p[v]]*k[v]
        elif k[v]==1:ts=[p[v]^s[v]]
        else:ts=port_sums(k[v],p[v]^s[v])
        assert len(ts)==k[v] and all(ts)
        for j,t in enumerate(ts):
            a,b=next((x,y) for x,y in combinations((0,1,2),2) if x^y==t)
            c=next(x for x in (0,1,2) if x not in (a,b));u=(v,j,0);w=(v,j,1)
            eds.extend([(v,u,a),(v,w,b),(u,w,c)])
    masks=Counter()
    for u,v,c in eds:
        bit=1<<(0 if c==0 else 1 if c==1 else 2)
        masks[u]^=bit;masks[v]^=bit
    assert all(masks[u]!=masks[v] for u,v,c in eds)
    for v in g:assert ((masks[v]>>1)&3)==p[v]
    return len(eds)

def proper_layers(g):
    p={}
    for parity in (0,1):
        H=g.subgraph(v for v in g if g.degree(v)%2==parity)
        c=nx.coloring.greedy_color(H,strategy='saturation_largest_first')
        if c and max(c.values())>=4:return None
        p.update(c)
    return p

def main():
    rng=Random(16161208); stats=Counter()
    # Every mixed 1/2/3-type pattern on all connected atlas cores through 5.
    for g in nx.graph_atlas_g():
        if not 1<=len(g)<=5 or not nx.is_connected(g):continue
        p=proper_layers(g)
        if p is None:continue
        import itertools
        for vals in itertools.product((1,2,3),repeat=len(g)):
            k=dict(zip(g,vals))
            if not any(g.degree(v)%2==0 and k[v]%2==0 for v in g):continue
            P,S,L,W=solve_mixed(g,k,p)
            stats['atlas cases']+=1;stats['literal edges']+=literal_check(g,k,P,S,L);stats['Kempe swaps']+=W
    # General mixed-degree graphs (whole core need not be 4-colorable).
    for j in range(800):
        n=rng.randrange(5,80);density=rng.uniform(.04,.45)
        g=nx.gnp_random_graph(n,density,seed=rng.randrange(2**32))
        for C in nx.connected_components(g):
            h=g.subgraph(C).copy();p=proper_layers(h)
            if p is None:continue
            k={v:rng.randrange(1,12) for v in h}
            if not any(h.degree(v)%2==0 and k[v]%2==0 for v in h):continue
            P,S,L,W=solve_mixed(h,k,p)
            stats['random cases']+=1;stats['literal edges']+=literal_check(h,k,P,S,L);stats['Kempe swaps']+=W
    print(dict(stats));print('PASS')

if __name__=='__main__':main()
