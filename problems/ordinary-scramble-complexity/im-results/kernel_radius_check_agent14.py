"""Finite regression for suppressed-block-kernel radius extension.
The base module contains the exact scramble oracle and block normalizer.
This adds concrete weighted-path words and kernel-radius stability checks.
"""
from collections import Counter
from itertools import combinations
import random
import networkx as nx
import block_radius_check_agent14 as base


def kernel(g):
    """Underlying simple kernel of a connected nontrivial block."""
    if len(g)<=2:return g.copy()
    Q={v for v in g if g.degree(v)>=3}
    if not Q:
        return nx.path_graph(2) # cycle convention
    h=nx.Graph();h.add_nodes_from(Q)
    h.add_edges_from((u,v) for u,v in g.edges if u in Q and v in Q)
    for C in nx.connected_components(g.subgraph(set(g)-Q)):
        N=set().union(*(set(g[v])&Q for v in C))
        assert len(N)==2,(g.edges(),Q,C,N)
        h.add_edge(*N)
    assert nx.is_connected(h)
    return h


def block_kernel_radius(g):
    return max((nx.radius(kernel(g.subgraph(B))) for B in nx.biconnected_components(g)),default=0)


def word_compress(g,T,k,stats):
    """Agent 48's exact weighted word, with original position placeholders."""
    if len(g)<=2:return g.copy()
    Q={v for v in g if g.degree(v)>=3}
    B=Q|set(T)
    if len(B)<2:B.update(sorted(set(g)-B)[:2-len(B)])
    h=nx.Graph();h.add_nodes_from(B)
    def link(u,v,w):
        assert u!=v
        if h.has_edge(u,v):h[u][v]['weight']=min(k,h[u][v]['weight']+w)
        else:h.add_edge(u,v,weight=min(k,w))
    for u,v,d in g.edges(data=True):
        if u in B and v in B:link(u,v,d.get('weight',1))
    for C in nx.connected_components(g.subgraph(set(g)-B)):
        N=set().union(*(set(g[v])&B for v in C))
        assert len(N)==2
        a,b=sorted(N)
        pathg=g.subgraph(C|N).copy()
        if pathg.has_edge(a,b):pathg.remove_edge(a,b)
        path=nx.shortest_path(pathg,a,b)
        assert set(path)==C|N
        ws=[min(k,g[u][v].get('weight',1)) for u,v in zip(path,path[1:])]
        links=[]
        def reduce(lo,hi):
            if lo>=hi:return
            m=min(ws[lo:hi]);i=ws.index(m,lo,hi);j=max(x for x in range(i,hi) if ws[x]==m)
            reduce(lo,i)
            if i==j:links.append((path[i],path[i+1],m))
            elif m>=2 or all(w==1 for w in ws[i:j+1]):
                links.append((path[i],path[j+1],m));stats['word_bundle']+=1
            else:
                assert j>=i+2
                links.extend([(path[i],path[i+1],1),(path[i+1],path[j],2),(path[j],path[j+1],1)])
                stats['word_triangle']+=1
            reduce(j+1,hi)
        reduce(0,len(ws))
        assert len(links)<=len(ws) and len(links)<=3*(2**k-1)
        assert links[0][0]==a and links[-1][1]==b
        assert all(x[1]==y[0] for x,y in zip(links,links[1:]))
        for u,v,w in links:link(u,v,w)
    assert nx.is_connected(h) and set(T)<=set(h)
    r=nx.radius(kernel(g))
    assert nx.radius(h)<=(r+1)*(len(T)+1)*3*(2**k-1)
    stats['word_blocks']+=1;stats['word_removed_vertices']+=len(g)-len(h)
    return h


old_local=base.local_block

def local_block(g,T,k,stats):
    h=word_compress(g,T,k,stats)
    return old_local(h,T,k,stats)


def subdivide(g, lengths, rng):
    h=nx.Graph();h.add_nodes_from(g);n=max(g)+1
    for (u,v),L in zip(g.edges,lengths):
        path=[u]+list(range(n,n+L-1))+[v];n+=L-1
        for a,b in zip(path,path[1:]):h.add_edge(a,b,weight=rng.randrange(1,4))
    return h


def stability(C,B,k,stats,ext=None):
    R=block_kernel_radius(C)
    Cp=base.saturate(C,B,k,stats,ext)
    bound=max(1,(2*(R+len(B)+1)+1)*(len(B)+1)-1)
    for W in nx.biconnected_components(Cp):
        assert nx.diameter(kernel(Cp.subgraph(W)))<=bound
        stats['kernel_stability_checks']+=1
    stats['kernel_stability_cases']+=1
    stats['kernel_stability_strict']+=len(Cp)<len(C)
    return Cp


def run():
    rng=random.Random(141420);stats=Counter()
    base.local_block=local_block
    # Small weighted subdivided cycles, fans, theta cores and atlas graphs.
    atlas=[g for g in nx.graph_atlas_g() if 3<=len(g)<=6 and nx.is_biconnected(g)]
    for _ in range(600):
        g=rng.choice(atlas).copy()
        lengths=[1]*g.number_of_edges()
        for i in range(rng.randrange(0,5)):
            lengths[rng.randrange(len(lengths))]+=1
        C=subdivide(g,lengths,rng)
        E=base.weighted(nx.path_graph([-2,-1]),rng)
        marks=set(rng.sample(list(C),2))
        at={v:{a:rng.randrange(1,4)} for v,a in zip(sorted(marks),[-2,-1])}
        B=marks|{min(C)}
        for k in (4,5):
            Cp=stability(C,B,k,stats,{v:set(es) for v,es in at.items()})
            H=base.normalize(Cp,B,k,stats)
            original=base.join(C,E,at);reduced=base.join(H,E,at)
            exp=base.oracle(original,k,set(E)|B)
            assert exp==base.oracle(reduced,k,set(E)|B),(C.edges(),B,k,H.edges())
            assert not base.oracle(reduced,k) or base.oracle(original,k)
            stats['directed_equivalences']+=1;stats['unconditional_reverse_checks']+=1
            stats['positive_directional']+=exp
            stats['strict_reductions']+=len(H)<len(C)
    # Long subdivided fan cores: radius one, unbounded unsubdivided distance.
    for _ in range(200):
        m=rng.randrange(5,16);g=nx.path_graph(range(1,m));g.add_edges_from((0,v) for v in range(1,m))
        C=subdivide(g,[rng.randrange(1,7) for _ in g.edges],rng)
        B=set(rng.sample(list(C),rng.randrange(1,6)))
        stability(C,B,rng.randrange(2,6),stats)
    # Many internally disjoint paths of varying lengths: force saturation.
    for _ in range(200):
        C=nx.Graph();C.add_nodes_from([0,1]);n=2
        for _ in range(rng.randrange(7,15)):
            L=rng.randrange(2,7);path=[0]+list(range(n,n+L-1))+[1];n+=L-1
            C.add_edges_from(zip(path,path[1:]))
        base.weighted(C,rng)
        B={0,1}|set(rng.sample(range(2,n),rng.randrange(0,3)))
        stability(C,B,rng.randrange(2,6),stats)
    # Planted long weighted words inside two-port kernels, with alternating
    # minima and high links, exercising actual removal and unit triangles.
    for _ in range(200):
        n=rng.randrange(6,11);C=nx.cycle_graph(n);base.weighted(C,rng)
        T={0,n//2};k=4
        H=word_compress(C,T,k,stats)
        E=base.weighted(nx.path_graph([-2,-1]),rng)
        at={0:{-1:2},n//2:{-2:2}}
        old=base.join(C,E,at);new=base.join(H,E,at)
        assert base.oracle(old,k,set(E)|T)==base.oracle(new,k,set(E)|T)
        assert not base.oracle(new,k) or base.oracle(old,k)
        stats['planted_word_cases']+=1
    assert stats['word_removed_vertices'] and stats['kernel_stability_strict'] and stats['word_triangle']
    print(dict(stats));print('PASS')

if __name__=='__main__':run()
