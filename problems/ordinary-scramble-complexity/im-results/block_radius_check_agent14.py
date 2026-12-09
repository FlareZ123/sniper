"""Finite exact tests of block-radius disjunctive context reduction.
NetworkX >=3.4. No Courcelle implementation: optional marks and bounded
transversals are enumerated, and serial records are computed explicitly.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random
import networkx as nx


def oracle(g, k, allowed=None):
    n=len(g)
    if n<k:return False
    if k==1:return bool(g) and (allowed is None or bool(allowed))
    vs=list(g); ids={v:i for i,v in enumerate(vs)}; V=(1<<n)-1
    adj=[0]*n; es=[]
    for u,v,d in g.edges(data=True):
        a,b=1<<ids[u],1<<ids[v]
        adj[ids[u]]|=b; adj[ids[v]]|=a
        es.append((a,b,d.get('weight',1)))
    D=V if allowed is None else sum(1<<ids[v] for v in allowed if v in ids)
    def comps(S):
        out=[]
        while S:
            todo=S&-S; C=0
            while todo:
                x=todo&-todo;todo^=x
                if C&x:continue
                C|=x;todo|=adj[x.bit_length()-1]&S&~C
            if C&D:out.append(C)
            S^=C
        return out
    fams=[tuple(comps(V^sum(1<<i for i in H))) for H in combinations(range(n),k-1)]
    if not all(fams):return False
    cuts=[]
    for S in range(1,V,2):
        c=sum(w for a,b,w in es if bool(a&S)!=bool(b&S))
        if c>=k:continue
        T=V^S
        if S.bit_count()<k and T.bit_count()<k:return False
        cuts.append((T,) if S.bit_count()<k else (S,) if T.bit_count()<k else (S,T))
    cuts.sort(key=len)
    def dfs(i,fs):
        if i==len(cuts):return True
        for side in cuts[i]:
            gs=[tuple(C for C in fam if C&side) for fam in fs]
            if all(gs) and dfs(i+1,gs):return True
        return False
    return dfs(0,fams)


def saturate(g, core, k, stats, external=None):
    # external[v] records labeled external neighbors of v, disjoint from g.
    external=external or {}
    groups=defaultdict(list)
    for C in nx.connected_components(g.subgraph(set(g)-core)):
        anchors=set().union(*(set(g[v])&core for v in C))
        anchors|=set().union(*(set(external.get(v,())) for v in C))
        groups[frozenset(anchors)].append(C)
    keep=set(core)
    for cs in groups.values():
        stats['deleted_components']+=max(0,len(cs)-k)
        for C in cs[:k]:keep|=C
    h=g.subgraph(keep).copy()
    assert nx.is_connected(h)
    return h


def transversal(g, marks, k, bound):
    for j in range(min(bound,len(g))+1):
        for H in combinations(g,j):
            if all(len(C&marks)<k for C in nx.connected_components(g.subgraph(set(g)-set(H)))):
                return set(H)
    return None


def local_block(g, T, k, stats):
    # Below the treewidth/no-heavy-packing gate this finds a valid bounded
    # transversal. Use a generous finite regression width bound len(g).
    c=min(nx.eccentricity(g),key=nx.eccentricity(g).get)
    R=nx.eccentricity(g,c); A=set(T)|{c}; h=g.copy()
    for i in range(R):
        if len(A)==len(h):break
        P=set(A)
        for a in A:
            X=transversal(h.subgraph(set(h)-A),set(h[a])-A,k,len(g)*(k-1))
            assert X is not None
            P|=X
        h=saturate(h,P,k,stats)
        A=P|set().union(*(set(h[a]) for a in A))
        assert all(v in A for v in h if nx.shortest_path_length(g,c,v)<=i+1)
    assert A==set(h) and set(T)<=set(h)
    stats['block_compressions']+=1
    stats['block_vertices_removed']+=len(g)-len(h)
    return h


def normalize(g, P, k, stats):
    """Marked block tree; serial mincuts first, bounded-radius blocks last."""
    if len(P)==1:return g.subgraph(P).copy()
    blocks=list(nx.biconnected_components(g))
    tree=nx.Graph(); tree.add_nodes_from(('v',v) for v in g)
    for i,B in enumerate(blocks):
        tree.add_edges_from((('b',i),('v',v)) for v in B)
    assert nx.is_tree(tree)
    r=('v',min(P)); used={r}
    for v in P:used.update(nx.shortest_path(tree,r,('v',v)))
    sub=tree.subgraph(used)
    branching={v for v in sub if v[0]=='b' and sub.degree(v)>=3}
    sig={('v',v) for v in P}|{v for v in sub if v[0]=='v' and sub.degree(v)>=3}
    for b in branching:sig.update(sub[b])
    out=nx.Graph();out.add_nodes_from(v for _,v in sig)
    new_index=max(g)+1
    def link(u,v,w):
        assert u!=v
        if out.has_edge(u,v):out[u][v]['weight']+=w
        else:out.add_edge(u,v,weight=w)
    def keep_block(i,T):
        h=local_block(g.subgraph(blocks[i]).copy(),T,k,stats)
        out.add_nodes_from(h)
        for u,v,d in h.edges(data=True):link(u,v,d.get('weight',1))
    for _,i in branching:keep_block(i,[v for _,v in sub[('b',i)]])
    for u,v in combinations(sorted(sig),2):
        path=nx.shortest_path(sub,u,v)
        if any(x in sig or x in branching for x in path[1:-1]):continue
        assert len(path)>=3 and len(path)%2==1
        chain=[(path[j][1],path[j-1][1],path[j+1][1]) for j in range(1,len(path),2)]
        ms=[min(k,int(nx.minimum_cut_value(g.subgraph(blocks[i]),a,b,capacity='weight'))) for i,a,b in chain]
        def reduce(lo,hi):
            nonlocal new_index
            if lo>=hi:return
            m=min(ms[lo:hi]); i=ms.index(m,lo,hi);j=max(x for x in range(i,hi) if ms[x]==m)
            reduce(lo,i);reduce(j+1,hi)
            bi,a,x=chain[i];bj,y,b=chain[j]
            if i==j:keep_block(bi,[a,x]);return
            if m==1:
                if all(z==1 for z in ms[i:j+1]):link(a,b,1);stats['unit_path']+=1
                else:
                    p,q=new_index,new_index+1;new_index+=2
                    link(a,p,1);link(p,q,2);link(q,b,1);stats['unit_triangle']+=1
                return
            keep_block(bi,[a,x]);keep_block(bj,[y,b])
            if j>i+1:link(x,y,min(ms[i+1:j]));stats['shielded_middle']+=1
        reduce(0,len(chain))
    assert nx.is_connected(out) and P<=set(out)
    return out


def join(region, ext, attachments):
    # artificial serial vertices may coincide with exterior IDs; relabel only
    # artificial ones, which have no attachment in attachments.
    overlap=set(region)&set(ext)
    if overlap:
        assert not overlap & set(attachments)
        m=max(set(region)|set(ext))+1
        region=nx.relabel_nodes(region,{v:m+i for i,v in enumerate(sorted(overlap))})
    h=nx.compose(region,ext)
    for v,es in attachments.items():
        if v in region:
            for a,w in es.items():h.add_edge(v,a,weight=w)
    return h


def one_case(C,E,attachments,k,rng,stats):
    # External vertex IDs are negative; all internal IDs nonnegative.
    assert nx.is_connected(C)
    ext_neigh={v:set(attachments.get(v,{})) for v in C}
    A=set(E)
    J=set()
    for a in A:
        J|=transversal(C,{v for v in C if a in ext_neigh[v]},k,len(C)*(k-1))
    original=join(C,E,attachments)
    # Test arbitrary directional mark sets, not only ones witnessing YES.
    for _ in range(3):
        Z=set(rng.sample(list(C),rng.randrange(1,min(3,len(C))+1)))
        B=J|Z|{min(C)}
        Cp=saturate(C,B,k,stats,ext_neigh)
        P=B|{v for v in Cp if ext_neigh[v]}
        bound=(2*max((nx.radius(C.subgraph(W)) for W in nx.biconnected_components(C)),default=0)+1)*(len(B)+1)-1
        for W in nx.biconnected_components(C):
            Wp=set(W)&set(Cp)
            if Wp:
                assert nx.is_connected(Cp.subgraph(Wp))
                assert nx.diameter(Cp.subgraph(Wp))<=bound
                stats['block_diameter_checks']+=1
        # First saturation must preserve directed threshold exactly.
        expected=oracle(original,k,A|B)
        mid=join(Cp,E,attachments)
        assert oracle(mid,k,A|B)==expected
        H=normalize(Cp,P,k,stats)
        # Artificial vertices must not reuse deleted original IDs, whose
        # attachment dictionaries belong to the old graph. Remap if necessary.
        # normalize creates IDs > max(Cp), which can overlap deleted C IDs.
        # Use the known surviving protected attachments only.
        kept_attach={v:attachments[v] for v in P if v in attachments}
        new=join(H,E,kept_attach)
        assert oracle(new,k,A|B)==expected,(C.edges(),E.edges(),attachments,k,B,H.edges())
        assert not oracle(new,k) or oracle(original,k)
        stats['directed_equivalences']+=1
        stats['unconditional_reverse_checks']+=1
        stats['strict_reductions']+=len(H)<len(C)
        stats['positive_directional']+=expected


def weighted(g,rng):
    for u,v in g.edges:g[u][v]['weight']=rng.randrange(1,4)
    return g


def run():
    rng=random.Random(141950);stats=Counter()
    atlas=[g for g in nx.graph_atlas_g() if 1<=len(g)<=7 and nx.is_connected(g)]
    for C in rng.sample(atlas,400):
        E=weighted(nx.path_graph([-2,-1]),rng)
        at={v:{a:rng.randrange(1,4) for a in E if rng.random()<.14} for v in C}
        if not any(at.values()):at[min(C)]={-1:1}
        one_case(weighted(C.copy(),rng),E,at,rng.choice([4,5]),rng,stats)
        stats['cases']+=1
    # Serial cases: weighted paths/triangles with terminal marks at ends;
    # isolate exact unit and shielded branches with small contexts.
    for _ in range(600):
        n=rng.randrange(4,9);C=nx.path_graph(n)
        for u,v in C.edges:C[u][v]['weight']=rng.randrange(1,4)
        if rng.random()<.5:
            j=rng.randrange(n-2);C.add_edge(j,j+2,weight=rng.randrange(1,4))
        E=weighted(nx.path_graph([-2,-1]),rng)
        at={0:{-1:rng.randrange(1,4)},n-1:{-2:rng.randrange(1,4)}}
        one_case(C,E,at,rng.choice([4,5]),rng,stats)
        stats['cases']+=1
    # Force saturation at low k on stars and fans (skip serial compression for k<4).
    for _ in range(400):
        n=rng.randrange(5,11);C=nx.star_graph(n-1)
        if rng.random()<.5:
            for i in range(1,n-1):C.add_edge(i,i+1)
        weighted(C,rng);B={0};H=saturate(C,B,2,stats)
        R=max((nx.radius(C.subgraph(W)) for W in nx.biconnected_components(C)),default=0)
        for W in nx.biconnected_components(C):
            Wp=set(W)&set(H)
            if Wp:
                assert nx.is_connected(H.subgraph(Wp));assert nx.diameter(H.subgraph(Wp))<=(2*R+1)*(len(B)+1)-1
                stats['block_diameter_checks']+=1
        stats['structural_cases']+=1
    # Nonvacuous local block compression: many two-port leaves, but the
    # initial core contains only one hub, so initial saturation does not prune.
    for _ in range(120):
        C=weighted(nx.complete_bipartite_graph(2,rng.randrange(6,10)),rng)
        E=weighted(nx.path_graph([-2,-1]),rng)
        at={0:{-1:rng.randrange(1,4)},2:{-2:rng.randrange(1,4)}}
        B={0,2}; k=4
        H=normalize(C,B,k,stats)
        original=join(C,E,at); reduced=join(H,E,at)
        assert oracle(original,k,set(E)|B)==oracle(reduced,k,set(E)|B)
        assert not oracle(reduced,k) or oracle(original,k)
        stats['local_port_cases']+=1
    assert stats['block_vertices_removed']>0
    print(dict(stats));print('PASS')

if __name__=='__main__':run()
