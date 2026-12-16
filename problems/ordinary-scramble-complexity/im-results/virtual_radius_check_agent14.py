"""Finite regressions for k-edge-class virtual radius and block kernels.
Virtual edges are metric/structural only, never actual scramble edges.
Exact small oracle from block_radius_check_agent14 and radius_scramble_check_agent14.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random
import networkx as nx
import block_radius_check_agent14 as base
import kernel_radius_check_agent14 as kern
import radius_scramble_check_agent14 as rad


def augmented(g,k):
    h=nx.Graph(g)
    if len(g)<2:return h,[set(g)]
    tree=nx.gomory_hu_tree(g,capacity='weight')
    tree.remove_edges_from([(u,v) for u,v,d in tree.edges(data=True) if d['weight']<k])
    classes=list(nx.connected_components(tree))
    for C in classes:h.add_edges_from(combinations(C,2))
    return h,classes


def weight(g,u,v):return g[u][v].get('weight',1)


def low_sat(g,P,k,stats,external=None):
    external=external or {}
    H,classes=augmented(g,k)
    groups=defaultdict(list); keep=set(P)
    for C in nx.connected_components(g.subgraph(set(g)-P)):
        cap=sum(weight(g,u,v) for u in C for v in g[u] if v in P)
        cap+=sum(sum(external.get(u,{}).values()) for u in C)
        if cap>=k:keep|=C;continue
        assert all(not C&D or D<=C for D in classes)
        S=set().union(*(set(g[u])&P for u in C))
        S|=set().union(*(set(external.get(u,{})) for u in C))
        groups[frozenset(S)].append(C)
    for cs in groups.values():
        stats['low_components_deleted']+=max(0,len(cs)-k)
        for C in cs[:k]:keep|=C
    g1=g.subgraph(keep).copy(); H1,_=augmented(g1,k)
    assert nx.is_connected(g1)
    assert all(not C&keep or C<=keep for C in classes)
    assert set(map(frozenset,H1.edges))==set(map(frozenset,H.subgraph(keep).edges))
    # all retained non-core vertices retain all original virtual neighbors
    assert all(set(H[v])<=keep for v in keep-P)
    stats['class_closed_saturation']+=1
    return g1


def virt_word(g,T,k,stats):
    H,_=augmented(g,k)
    if len(g)<=2:return g.copy()
    assert nx.is_biconnected(H)
    Q={v for v in H if H.degree(v)>=3}
    if not Q and any(not g.has_edge(u,v) for u,v in H.edges):
        assert len(H)==3
        stats['virtual_triangles']+=1
        return g.copy()
    B=Q|set(T)
    if len(B)<2:B.update(sorted(set(H)-B)[:2-len(B)])
    h=nx.Graph();h.add_nodes_from(B)
    retained_virtual=[]
    def link(u,v,w):
        if h.has_edge(u,v):h[u][v]['weight']=min(k,h[u][v]['weight']+w)
        else:h.add_edge(u,v,weight=min(k,w))
    for u,v in H.edges:
        if u in B and v in B:
            if g.has_edge(u,v):link(u,v,weight(g,u,v))
            else:retained_virtual.append((u,v))
    for C in nx.connected_components(H.subgraph(set(H)-B)):
        N=set().union(*(set(H[v])&B for v in C));assert len(N)==2
        a,b=sorted(N); pathg=H.subgraph(C|N).copy()
        if pathg.has_edge(a,b):pathg.remove_edge(a,b)
        path=nx.shortest_path(pathg,a,b);assert set(path)==C|N
        pairs=list(zip(path,path[1:]))
        if any(not g.has_edge(u,v) for u,v in pairs):
            assert len(path)==3 and a in Q and b in Q
            stats['virtual_segments']+=1
            h.add_nodes_from(path)
            for u,v in pairs:
                if g.has_edge(u,v):link(u,v,weight(g,u,v))
                else:retained_virtual.append((u,v))
            continue
        ws=[min(k,weight(g,u,v)) for u,v in pairs];links=[]
        def reduce(lo,hi):
            if lo>=hi:return
            m=min(ws[lo:hi]); i=ws.index(m,lo,hi);j=max(x for x in range(i,hi) if ws[x]==m)
            reduce(lo,i)
            if i==j:links.append((path[i],path[i+1],m))
            elif m>=2 or all(w==1 for w in ws[i:j+1]):links.append((path[i],path[j+1],m))
            else:links.extend([(path[i],path[i+1],1),(path[i+1],path[j],2),(path[j],path[j+1],1)])
            reduce(j+1,hi)
        reduce(0,len(ws))
        assert len(links)<=len(ws) and len(links)<=3*(2**k-1)
        for u,v,w in links:link(u,v,w)
    assert nx.is_connected(h) and set(T)<=set(h)
    h_aug,_=augmented(h,k)
    for u,v in retained_virtual:
        assert h_aug.has_edge(u,v)
        stats['virtual_links_preserved']+=1
    r=nx.radius(kern.kernel(H))
    assert nx.radius(h_aug)<=(r+1)*(len(T)+2)*3*(2**k-1)
    stats['virtual_words']+=1;stats['word_vertices_removed']+=len(g)-len(h)
    return h


def local_virtual(g,T,k,stats):
    g=virt_word(g,T,k,stats)
    H,classes=augmented(g,k)
    c=min(nx.eccentricity(H),key=nx.eccentricity(H).get)
    A=set(T)|{c};h=g.copy();R=nx.eccentricity(H,c)
    for i in range(R):
        if len(A)==len(h):break
        P=set(A)
        for a in A:
            X=base.transversal(h.subgraph(set(h)-A),set(h[a])-A,k,len(g)*(k-1));assert X is not None
            P|=X
        h=low_sat(h,P,k,stats)
        A=P|set().union(*(set(H[a])&set(h) for a in A))
        assert all(v in A for v in h if nx.shortest_path_length(H,c,v)<=i+1)
        assert all(set(H[v])<=set(h) for v in set(h)-A)
    assert A==set(h) and set(T)<=set(h)
    stats['local_virtual_blocks']+=1
    stats['local_vertices_removed']+=len(g)-len(h)
    return h


def normalize(g,P,k,stats):
    if len(P)==1:return g.subgraph(P).copy()
    H,_=augmented(g,k)
    blocks=list(nx.biconnected_components(H))
    tree=nx.Graph();tree.add_nodes_from(('v',v) for v in g)
    for i,B in enumerate(blocks):
        assert nx.is_connected(g.subgraph(B))
        tree.add_edges_from((('b',i),('v',v)) for v in B)
    assert nx.is_tree(tree)
    r=('v',min(P));used={r}
    for v in P:used.update(nx.shortest_path(tree,r,('v',v)))
    sub=tree.subgraph(used)
    branching={v for v in sub if v[0]=='b' and sub.degree(v)>=3}
    sig={('v',v) for v in P}|{v for v in sub if v[0]=='v' and sub.degree(v)>=3}
    for b in branching:sig.update(sub[b])
    out=nx.Graph();out.add_nodes_from(v for _,v in sig);new_index=max(g)+1
    def link(u,v,w):
        if out.has_edge(u,v):out[u][v]['weight']+=w
        else:out.add_edge(u,v,weight=w)
    def keep_block(i,T):
        h=local_virtual(g.subgraph(blocks[i]).copy(),T,k,stats)
        out.add_nodes_from(h)
        for u,v,d in h.edges(data=True):link(u,v,d['weight'])
    for _,i in branching:keep_block(i,[v for _,v in sub[('b',i)]])
    for u,v in combinations(sorted(sig),2):
        path=nx.shortest_path(sub,u,v)
        if any(x in sig or x in branching for x in path[1:-1]):continue
        chain=[(path[j][1],path[j-1][1],path[j+1][1]) for j in range(1,len(path),2)]
        ms=[min(k,int(nx.minimum_cut_value(g.subgraph(blocks[i]),a,b,capacity='weight'))) for i,a,b in chain]
        for (i,a,b),m in zip(chain,ms):
            assert m>=2 or len(blocks[i])==2
        def reduce(lo,hi):
            nonlocal new_index
            if lo>=hi:return
            m=min(ms[lo:hi]); i=ms.index(m,lo,hi);j=max(x for x in range(i,hi) if ms[x]==m)
            reduce(lo,i);reduce(j+1,hi)
            bi,a,x=chain[i];bj,y,b=chain[j]
            if i==j:keep_block(bi,[a,x]);return
            if m==1:
                if all(z==1 for z in ms[i:j+1]):link(a,b,1)
                else:
                    p,q=new_index,new_index+1;new_index+=2
                    link(a,p,1);link(p,q,2);link(q,b,1)
                return
            keep_block(bi,[a,x]);keep_block(bj,[y,b])
            if j>i+1:link(x,y,min(ms[i+1:j]))
        reduce(0,len(chain))
    assert nx.is_connected(out) and P<=set(out)
    return out


def stability(C,B,k,stats,external=None):
    H,classes=augmented(C,k)
    R=kern.block_kernel_radius(H)
    Cp=low_sat(C,B,k,stats,external)
    Hp,_=augmented(Cp,k)
    bound=max(1,(2*(R+len(B)+1)+1)*(len(B)+1)-1)
    for W in nx.biconnected_components(Hp):
        assert nx.diameter(kern.kernel(Hp.subgraph(W)))<=bound
        assert nx.is_connected(Cp.subgraph(W))
        Hlocal,_=augmented(Cp.subgraph(W).copy(),k)
        assert set(map(frozenset,Hlocal.edges))==set(map(frozenset,Hp.subgraph(W).edges))
        stats['virtual_block_checks']+=1
    stats['structural_cases']+=1
    stats['virtual_edges_seen']+=H.number_of_edges()-C.number_of_edges()
    return Cp


class FocusedVirtual(rad.Graph):
    def branches(self,V,A,F,k,stats):
        children=super().branches(V,A,F,k,stats)
        if children is None:return None
        out=[]
        for V1,A1,F1 in children:
            for C in self.classes:
                assert not C&V1 or C&V1==C
            for a in range(self.n):
                if A>>a&1:A1|=self.virtual_adj[a]&V1
            assert all(not (V1^A1)>>v&1 or self.virtual_adj[v]&~V1==0 for v in range(self.n))
            out.append((V1,A1,F1))
        return out
    def run_virtual(self,g,k,stats):
        H,Cs=augmented(g,k)
        if any(len(C)>=k for C in Cs):
            assert self.oracle(self.V,k,self.V)
            stats['class_yes']+=1
            return True
        self.classes=[sum(1<<v for v in C) for C in Cs]
        self.virtual_adj=[sum(1<<u for u in H[v]) for v in range(self.n)]
        stats['shortened_radius']+=nx.radius(H)<nx.radius(g)
        return self.reduction(H,k,stats)


def run():
    rng=random.Random(141727);stats=Counter()
    atlas=[g for g in nx.graph_atlas_g() if 1<=len(g)<=7 and nx.is_connected(g)]
    for C0 in rng.sample(atlas,350):
        C=C0.copy()
        for u,v in C.edges:C[u][v]['weight']=rng.randrange(1,6)
        G=FocusedVirtual(C)
        for k in range(2,min(len(C),5)+1):
            assert G.run_virtual(C,k,stats)==G.oracle(G.V,k,G.V)
            stats['focused_thresholds']+=1
        E=base.weighted(nx.path_graph([-2,-1]),rng)
        B=set(rng.sample(list(C),min(2,len(C))))
        at={v:{a:rng.randrange(1,4)} for v,a in zip(sorted(B),E)}
        for k in (4,5):
            Cp=stability(C,B,k,stats,at)
            h=normalize(Cp,B,k,stats)
            original=base.join(C,E,at);new=base.join(h,E,at)
            assert base.oracle(original,k,set(E)|B)==base.oracle(new,k,set(E)|B)
            assert not base.oracle(new,k) or base.oracle(original,k)
            stats['context_directed']+=1;stats['context_reverse']+=1
    # Nonreal virtual edges across articulation chains, and long theta lanes.
    for _ in range(200):
        n=rng.randrange(4,11); C=nx.path_graph(n)
        for u,v in C.edges:C[u][v]['weight']=rng.choice([1,2,4,5])
        if rng.random()<.5:
            a,b=rng.sample(list(C),2);C.add_edge(a,b,weight=rng.randrange(1,4))
        E=base.weighted(nx.path_graph([-2,-1]),rng);B={0,n-1};at={0:{-1:2},n-1:{-2:2}}
        k=rng.choice([4,5]);Cp=stability(C,B,k,stats,at);h=normalize(Cp,B,k,stats)
        original=base.join(C,E,at);new=base.join(h,E,at)
        assert base.oracle(original,k,set(E)|B)==base.oracle(new,k,set(E)|B)
        assert not base.oracle(new,k) or base.oracle(original,k)
        stats['context_directed']+=1;stats['context_reverse']+=1
    for _ in range(250):
        C=nx.Graph();C.add_nodes_from([0,1]);n=2
        for i in range(rng.randrange(4,10)):
            L=rng.randrange(2,7);p=[0]+list(range(n,n+L-1))+[1];n+=L-1
            for u,v in zip(p,p[1:]):C.add_edge(u,v,weight=1)
        k=rng.choice([4,5]);B={0,1}|set(rng.sample(range(2,n),rng.randrange(0,3)))
        Cp=stability(C,B,k,stats)
        h=virt_word(Cp,B,k,stats)
        assert nx.is_connected(h)
    # Focused NO-rich cases: many common degree-two neighbors of two
    # k-inseparable, nonadjacent poles, plus short low-cut attachments.
    for _ in range(160):
        k=rng.choice([3,4,5]);m=rng.randrange(k,8)
        C=nx.complete_bipartite_graph(2,m)
        for u,v in C.edges:C[u][v]['weight']=1
        if len(C)<10 and rng.random()<.5:C.add_edge(len(C),rng.choice(list(C)),weight=1)
        G=FocusedVirtual(C)
        assert G.run_virtual(C,k,stats)==G.oracle(G.V,k,G.V)
        stats['focused_thresholds']+=1;stats['focused_planted']+=1
    assert stats['virtual_links_preserved'] and stats['shortened_radius'] and stats['low_components_deleted']
    print(dict(stats));print('PASS')

if __name__=='__main__':run()
