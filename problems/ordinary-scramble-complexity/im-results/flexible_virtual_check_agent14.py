"""Finite regression for optional safe shortcuts. See virtual_radius_check_agent14.
Use deterministic edge choices so induced class-closed subsets retain the
same chosen geometry; the theorem allows any choices.
"""
from collections import Counter
from itertools import combinations
import random
import networkx as nx
import virtual_radius_check_agent14 as virt
import block_radius_check_agent14 as base
import kernel_radius_check_agent14 as kern

full_augmented=virt.augmented
seed=0
forced=None

def partial(g,k):
    H,C=full_augmented(g,k)
    for u,v in list(H.edges):
        if g.has_edge(u,v):continue
        a,b=sorted((u,v))
        if forced is not None:
            if (a,b) not in forced:H.remove_edge(u,v)
        elif ((a*73856093)^(b*19349663)^(seed*83492791))%5>=2:H.remove_edge(u,v)
    return H,C


def word(g,T,k,stats):
    H,classes=partial(g,k)
    if len(g)<=2:return g.copy()
    assert nx.is_biconnected(H)
    Q={v for v in H if H.degree(v)>=3}
    if not Q and any(not g.has_edge(u,v) for u,v in H.edges):
        assert len(classes)==1 and all(d['weight']>=k for _,_,d in g.edges(data=True))
        stats['broken_cycles']+=1
        return g.copy()
    B=Q|set(T)
    if len(B)<2:B.update(sorted(set(H)-B)[:2-len(B)])
    h=nx.Graph();h.add_nodes_from(B);virtual=[]
    def link(u,v,w):
        if h.has_edge(u,v):h[u][v]['weight']=min(k,h[u][v]['weight']+w)
        else:h.add_edge(u,v,weight=min(k,w))
    for u,v in H.edges:
        if u in B and v in B:
            if g.has_edge(u,v):link(u,v,virt.weight(g,u,v))
            else:virtual.append((u,v))
    for C in nx.connected_components(H.subgraph(set(H)-B)):
        N=set().union(*(set(H[v])&B for v in C));assert len(N)==2
        a,b=sorted(N); pathg=H.subgraph(C|N).copy()
        if pathg.has_edge(a,b):pathg.remove_edge(a,b)
        path=nx.shortest_path(pathg,a,b);assert set(path)==C|N
        pairs=list(zip(path,path[1:]));missing=[(u,v) for u,v in pairs if not g.has_edge(u,v)]
        if missing:
            assert len(missing)==1 and any(set(path)<=D for D in classes)
            assert all(virt.weight(g,u,v)>=k for u,v in pairs if g.has_edge(u,v))
            stats['broken_segments']+=1;stats['max_broken_length']=max(stats['max_broken_length'],len(pairs))
            h.add_nodes_from(path)
            for u,v in pairs:
                if g.has_edge(u,v):link(u,v,virt.weight(g,u,v))
                else:virtual.append((u,v))
            continue
        ws=[min(k,virt.weight(g,u,v)) for u,v in pairs];links=[]
        def reduce(lo,hi):
            if lo>=hi:return
            m=min(ws[lo:hi]); i=ws.index(m,lo,hi);j=max(x for x in range(i,hi) if ws[x]==m)
            reduce(lo,i)
            if i==j:links.append((path[i],path[i+1],m))
            elif m>=2 or all(w==1 for w in ws[i:j+1]):links.append((path[i],path[j+1],m))
            else:links.extend([(path[i],path[i+1],1),(path[i+1],path[j],2),(path[j],path[j+1],1)])
            reduce(j+1,hi)
        reduce(0,len(ws))
        for u,v,w in links:link(u,v,w)
    assert nx.is_connected(h) and set(T)<=set(h)
    h_aug,_=full_augmented(h,k)
    assert all(h_aug.has_edge(u,v) for u,v in virtual)
    stats['virtual_links_preserved']+=len(virtual)
    stats['word_vertices_removed']+=len(g)-len(h)
    stats['word_operations']+=1
    r=nx.radius(kern.kernel(H));maxclass=max(map(len,classes))
    assert nx.radius(h_aug)<=(r+1)*(len(T)+2)*max(maxclass,3*(2**k-1))
    return h


def run():
    global seed,forced
    rng=random.Random(141925);stats=Counter()
    virt.augmented=partial;virt.virt_word=word
    atlas=[g for g in nx.graph_atlas_g() if 1<=len(g)<=7 and nx.is_connected(g)]
    for C0 in rng.sample(atlas,350):
        seed=rng.randrange(1<<24);C=C0.copy()
        for u,v in C.edges:C[u][v]['weight']=rng.randrange(1,6)
        E=base.weighted(nx.path_graph([-2,-1]),rng);B=set(rng.sample(list(C),min(2,len(C))))
        at={v:{a:rng.randrange(1,4)} for v,a in zip(sorted(B),E)}
        for k in (4,5):
            Cp=virt.stability(C,B,k,stats,at);h=virt.normalize(Cp,B,k,stats)
            original=base.join(C,E,at);new=base.join(h,E,at)
            assert base.oracle(original,k,set(E)|B)==base.oracle(new,k,set(E)|B)
            assert not base.oracle(new,k) or base.oracle(original,k)
            stats['directed']+=1;stats['reverse']+=1
    # Force class size >=4 for long broken segments; the analytic YES gate
    # would already terminate for classes of size >=k, but the lemma is valid.
    for _ in range(250):
        seed=rng.randrange(1<<24);n=rng.randrange(5,11);C=nx.path_graph(n)
        for u,v in C.edges:C[u][v]['weight']=rng.choice([1,4,5])
        k=rng.choice([4,5]);B={0,n-1};Cp=virt.stability(C,B,k,stats)
        h=virt.normalize(Cp,B,k,stats)
        assert base.oracle(C,k,B)==base.oracle(h,k,B)
        assert not base.oracle(h,k) or base.oracle(C,k)
        stats['directed']+=1;stats['reverse']+=1
    # One long missing-link segment within a class of size k-1, below the
    # singleton YES gate. Two heavy tails meet only by a chosen virtual link.
    k=7;C=nx.Graph();C.add_weighted_edges_from([(0,1,k),(1,2,k),(3,4,k),(4,5,k),(0,5,k),(0,6,1),(5,6,1)])
    forced={(2,3)};B={0,5};h=word(C,B,k,stats)
    assert base.oracle(C,k,B)==base.oracle(h,k,B)
    assert not base.oracle(h,k) or base.oracle(C,k)
    stats['directed']+=1;stats['reverse']+=1;stats['planted_long_broken']+=1
    assert stats['max_broken_length']>=5
    print(dict(stats));print('PASS')

if __name__=='__main__':run()
