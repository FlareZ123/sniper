"""Deterministic polynomial-time witnesses for sharp ZIR lower bounds.
NetworkX supplies general-graph maximum cardinality matching. Vertices are
arbitrary hashables externally; internal arithmetic uses contiguous integers.
"""
from collections import defaultdict
import random
import networkx as nx


def closure(G, seeds, disabled=()):
    A=set(disabled); C=set(seeds)
    while True:
        targets=set()
        for v in C-A:
            white=set(G[v])-C
            if len(white)==1:targets.update(white)
        if targets<=C:return C
        C.update(targets)


def check(G,S,A=()):
    return all(x not in closure(G,S-{x},A) for x in S)


def minimum_core(H,A):
    """Minimize edges, then A--B edges, by a max 2-matching in H[B]."""
    B=set(H)-A; gadget=nx.Graph(); ed=list(H.subgraph(B).edges())
    for v in sorted(B):gadget.add_nodes_from([(0,v,0),(0,v,1)])
    for j,(u,v) in enumerate(ed):
        x,y=(1,j,0),(1,j,1);gadget.add_edge(x,y)
        for i in (0,1):gadget.add_edge(x,(0,u,i));gadget.add_edge(y,(0,v,i))
    pairs=nx.max_weight_matching(gadget,maxcardinality=True)
    match={x:y for e in pairs for x,y in (e,e[::-1])}
    chosen={v:set() for v in B};mutual=0
    for j,(u,v) in enumerate(ed):
        x,y=(1,j,0),(1,j,1)
        if x in match and y in match and match[x][0]==match[y][0]==0:
            chosen[u].add(v);chosen[v].add(u);mutual+=1
    assert len(pairs)==len(ed)+mutual # partial incidence matches contribute 1
    F=nx.Graph();F.add_nodes_from(H)
    for v in sorted(B):
        for u in sorted(set(H[v])-chosen[v],key=lambda u:(u in A,u)):
            if len(chosen[v])==2:break
            chosen[v].add(u)
        assert len(chosen[v])==2
        F.add_edges_from((v,u) for u in sorted(chosen[v]))
    assert F.number_of_edges()==2*len(B)-mutual
    assert sum((u in A)!=(v in A) for u,v in F.edges())==sum(max(0,2-len(set(H[v])&B)) for v in B)
    return F


def low_paths(F,P):
    """Paths with internal degree-two vertices, plus all-low cycles."""
    used=set();paths=[];cycles=[]
    for u in sorted(P):
        for v in sorted(F[u]):
            if v in P or v in used:continue
            p=[];last,cur=u,v
            while cur not in P:
                assert cur not in used and F.degree(cur)==2
                p.append(cur);used.add(cur)
                nxt=next(iter(set(F[cur])-{last}));last,cur=cur,nxt
            paths.append((u,cur,p))
    for v in sorted(set(F)-P-used):
        if v in used:continue
        cyc=[];last,cur=None,v
        while True:
            assert cur not in used and F.degree(cur)==2
            cyc.append(cur);used.add(cur)
            nxt=min(set(F[cur])-{last});last,cur=cur,nxt
            if cur==v:break
        cycles.append(cyc)
    return paths,cycles


def structure(F,A):
    P=A|{v for v in set(F)-A if F.degree(v)>=3}
    assert not any(u in P and v in P for u,v in F.edges())
    paths,cycles=low_paths(F,P)
    E1=nx.Graph();E1.add_nodes_from(sorted(P));E1.add_edges_from((u,v) for u,v,p in paths if len(p)==1)
    components=sorted((set(c) for c in nx.connected_components(E1)),key=min)
    idx={v:j for j,c in enumerate(components) for v in c}
    n=len(components);pcount=[0]*n;q=[0]*n;r=[0]*n
    K=nx.MultiGraph();K.add_nodes_from(range(n))
    for u,v,p in paths:
        i,j=idx[u],idx[v]
        if len(p)==1:pcount[i]+=1
        elif len(p) in (2,4):
            if i==j:(q if len(p)==2 else r)[i]+=1
            else:K.add_edge(i,j,weight=len(p)//2)
    good=set();bad=set()
    for j,c in enumerate(components):
        h=len(c-A);s=len(c)
        d=2*s-h-2*pcount[j]-q[j]-2*r[j]
        if pcount[j]==s-1 and h<=1 and not q[j] and not r[j]:good.add(j)
        if pcount[j]==s-1 and not h and q[j]==1 and not r[j]:bad.add(j)
        assert (d>0)==(j in good|bad)
    deficient=[]
    for c in nx.connected_components(K):
        if c<=bad and sum(w['weight'] for _,_,w in K.subgraph(c).edges(data=True))==len(c)-1:
            deficient.append(set(c))
    potential=(len(deficient),sum(len(components[j]) for c in deficient for j in c))
    return paths,cycles,components,idx,K,good,deficient,potential


def weighted_witness(H,A):
    """Input integer vertices; return A-ZIr S with 3|S|>=2|A|+|B|."""
    A=set(A);assert all(H.degree(v)>=2 for v in set(H)-A)
    F=minimum_core(H,A);steps=0
    st=structure(F,A)
    while True:
        improved=False
        for x in sorted(set(H)-A):
            if F.degree(x)!=2:continue
            for u in sorted(set(F[x])&A):
                for y in sorted((set(H[x])&A)-set(F[x])):
                    F.remove_edge(x,u);F.add_edge(x,y);other=structure(F,A)
                    if other[-1]<st[-1]:
                        st=other;improved=True;steps+=1;break
                    F.remove_edge(x,y);F.add_edge(x,u)
                if improved:break
            if improved:break
        if not improved:break
    assert steps<=(len(H)+1)**2
    paths,cycles,comp,idx,K,good,deficient,_=st
    # Min-degree greedy meets the Caro--Wei sum by charging the removed
    # closed neighborhood at most one unit per step.
    Q=nx.Graph(K.subgraph(good));J=set()
    while Q:
        v=min(Q,key=lambda v:(Q.degree(v),v));J.add(v);Q.remove_nodes_from(set(Q[v])|{v})
    roots={min(c) for c in deficient};active=J|roots
    S=set().union(*(comp[j] for j in J))
    for u,v,p in paths:
        i,j=idx[u],idx[v];l=len(p)
        if l==1:
            if i not in J:S.add(p[0])
        elif l in (2,4):
            if l==2 and i==j and i in roots:S.update(p)
            else:
                assert not(i in active and j in active)
                S.update((p[::-1] if i in active else p)[::2])
        else:S.update(p[1:-1:2])
    for cyc in cycles:S.update(cyc[:2*(len(cyc)//2):2])
    assert 3*len(S)>=len(H)+len(A)
    return S


def _universal(G):
    if not G:return set()
    if len(G)<=2:return {min(G)} if nx.is_connected(G) else set(G)
    comps=list(nx.connected_components(G))
    if len(comps)>1:return set().union(*(_universal(G.subgraph(c).copy()) for c in comps))
    leaves={v for v in G if G.degree(v)==1};supports=defaultdict(set)
    for v in leaves:supports[next(iter(G[v]))].add(v)
    for u,L in sorted(supports.items()):
        if len(L)>=2:
            return _universal(G.subgraph(set(G)-L-{u}).copy())|(L-{min(L)})
    return weighted_witness(G.subgraph(set(G)-leaves).copy(),set(supports))


def universal_witness(G):
    labels=list(G);H=nx.relabel_nodes(G,{v:i for i,v in enumerate(labels)},copy=True)
    S=_universal(H);assert 3*len(S)>=len(G)
    return {labels[i] for i in S}


def pendant_pairs(G):
    if len(G)<4:return []
    out=set()
    for v in G:
        if G.degree(v)!=2:continue
        u,w=sorted(G[v])
        if not G.has_edge(u,w):continue
        for a,b in [(u,w),(w,u)]:
            if G.degree(a)==2:out.add(tuple(sorted((v,a))))
    return sorted(out)


def triangle_minimal(G):
    """Local triangle/edge-decreasing moves sufficient for Agent22 lemma."""
    F=G.copy()
    while True:
        bridges={frozenset(e) for e in nx.bridges(F)}
        found=False
        for u,v in sorted(F.edges()):
            if F.degree(u)>=3 and F.degree(v)>=3 and frozenset((u,v)) not in bridges:
                F.remove_edge(u,v);found=True;break
        if found:continue
        for v in sorted(F):
            if F.degree(v)!=2:continue
            u,w=sorted(F[v])
            if not F.has_edge(u,w):continue
            if F.degree(u)==2:u,w=w,u
            if F.degree(u)<3 or F.degree(w)!=2:continue
            extra=set(G[v])-{u,w}
            if extra:
                F.remove_edge(u,v);F.add_edge(v,min(extra));found=True;break
        if not found:return F


def two_fifths_witness(G):
    F=triangle_minimal(G);P={v for v in F if F.degree(v)>=3}
    paths,cycles=low_paths(F,P)
    if not P:return set(cycles[0][:2*(len(cycles[0])//2):2])
    forest=F.subgraph(P);components=sorted((set(c) for c in nx.connected_components(forest)),key=min)
    index={v:i for i,c in enumerate(components) for v in c};color={}
    for c in components:color.update(nx.algorithms.bipartite.color(forest.subgraph(c)))
    def complete(high):
        S=set(high)
        for u,v,p in paths:S.update(p[(u in high):len(p)-(v in high):2])
        return S
    def expectation(assigned):
        # All probabilities are dyadic with denominator <=4, so exact floats.
        prob={v:(float(color[v]==assigned[index[v]]) if index[v] in assigned else .5) for v in P}
        E=sum(prob.values())
        for u,v,p in paths:
            l=len(p)
            if u==v:E+=(l+1)//2-prob[u]
            else:
                assert index[u]!=index[v]
                E+=l//2+((1-prob[u])*(1-prob[v]) if l%2 else -prob[u]*prob[v])
        return E
    assigned={}
    for i in range(len(components)):
        assigned[i]=0;v0=expectation(assigned);assigned[i]=1;v1=expectation(assigned)
        if v0>=v1:assigned[i]=0
    S=max((complete(set()),complete({v for v in P if color[v]==assigned[index[v]]})),key=len)
    assert 5*len(S)>=2*len(G)-len(pendant_pairs(G))
    return S


def min_degree_two_witness(G):
    assert nx.is_connected(G) and min(dict(G.degree()).values())>=2
    labels=list(G);H=nx.relabel_nodes(G,{v:i for i,v in enumerate(labels)},copy=True)
    if len(H)==3:return set(labels[:2])
    pairs=pendant_pairs(H);removed={v for p in pairs for v in p}
    assert len(removed)==2*len(pairs)
    S=max((two_fifths_witness(H),_universal(H.subgraph(set(H)-removed).copy())|{u for u,v in pairs}),key=len)
    assert 8*len(S)>=3*len(G)
    return {labels[i] for i in S}


def diagnostic():
    nall=0;n2=0
    for G in nx.graph_atlas_g():
        S=universal_witness(G);assert check(G,S);nall+=1
        if G and nx.is_connected(G) and min(dict(G.degree()).values())>=2:
            S=min_degree_two_witness(G);assert check(G,S);n2+=1
    print(f'PASS atlas={nall} min_degree_two_atlas={n2}',flush=True)
    rng=random.Random(251225);large=0;weighted=0;n2large=0
    for n in (15,25,40,60,100):
        for j in range(8):
            p=rng.choice([.04,.08,.15,.3] if n<=40 else [.02,.04,.06])
            G=nx.fast_gnp_random_graph(n,p,seed=rng.randrange(1<<32))
            S=universal_witness(G);assert check(G,S);large+=1
            A={v for v in G if G.degree(v)<2 or rng.random()<.4}
            S=weighted_witness(G,A);assert check(G,S,A);weighted+=1
            H=nx.cycle_graph(n);H.add_edges_from(G.edges())
            S=min_degree_two_witness(H);assert check(H,S);n2large+=1
        print(f'size {n} PASS cumulative={large}',flush=True)
    print(f'PASS larger={large} weighted={weighted} min_degree_two_larger={n2large}')


if __name__=='__main__':diagnostic()
