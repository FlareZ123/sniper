"""Independent exact regression for odd K4 loss-one chord families.

Python 3; NetworkX only for the optional atlas census. The all-order theorem
is in the manuscript, not inferred from these finite checks.
"""
from itertools import combinations
from functools import lru_cache

PAIRS = tuple(combinations(range(4), 2))
def comps(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for tail in comps(n-i, k-1):
                yield (i,) + tail

def subdivision(lengths):
    paths, pref, E = {}, list(range(4)), []
    for (a,b),l in zip(PAIRS,lengths):
        path = [a]+list(range(len(pref),len(pref)+2*l))+[b]
        pref += [b,a]*l
        paths[a,b] = path
        E.extend(tuple(sorted((u,v))) for u,v in zip(path,path[1:]))
    return len(pref), set(E), pref, paths

def max_sets(n, E):
    """Literal independent-set branching: return maximum size and every mask."""
    adj = [0]*n
    for u,v in E:
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    @lru_cache(None)
    def go(mask):
        if not mask: return 0,(0,)
        u=(mask&-mask).bit_length()-1
        tail=mask^(1<<u)
        s0,A=go(tail)
        s1,B=go(tail&~adj[u]); s1+=1
        if s1<s0:return s0,A
        B=tuple(x|(1<<u) for x in B)
        if s0<s1:return s1,B
        return s0,A+B
    return go((1<<n)-1)

def predicted_families(E,pref,paths):
    """Only the direct branch edge or the two extreme even cuts qualify."""
    out={e:set() for e in E}
    for (a,b),P in paths.items():
        A={i for i,p in enumerate(pref) if p==a}
        B={i for i,p in enumerate(pref) if p==b}
        if len(P)==2:
            out[tuple(sorted((a,b)))]= {tuple(sorted((u,v))) for u in A for v in B}-E
        else:
            out[tuple(sorted(P[:2]))]={tuple(sorted((P[1],u))) for u in A-set(P)}-E
            out[tuple(sorted(P[-2:]))]={tuple(sorted((P[-2],v))) for v in B-set(P)}-E
    return out

def run_subdivisions(max_l=6):
    count=chords=families=surviving=0
    for L in range(max_l+1):
        for ls in comps(L,6):
            n,E,pref,paths=subdivision(ls); a=L+1
            assert max_sets(n,E)[0]==a
            all_pairs=set(combinations(range(n),2))-E
            killed={p:set() for p in all_pairs}
            witnesses={}
            for e in E:
                z,S=max_sets(n,E-{e}); assert z==a+1
                witnesses[e]=S
                F=(1<<n)-1
                for w in S:F&=w
                for u,v in all_pairs:
                    if (F>>u)&1 and (F>>v)&1:killed[u,v].add(e)
            pred=predicted_families(E,pref,paths)
            actual={e:{p for p,es in killed.items() if es=={e}} for e in E}
            assert actual==pred,(ls,actual,pred)
            assert all(killed.values())
            for e,C in pred.items():
                if not C: continue
                families+=1
                cm=[(1<<u)|(1<<v) for u,v in C]
                # Maximal family is strongest simultaneous survival test.
                for f,S in witnesses.items():
                    survives=any(all(w&m!=m for m in cm) for w in S)
                    assert survives==(e!=f),(ls,e,f,C)
                    surviving+=1
                assert max_sets(n,E|C)[0]==a
            count+=1; chords+=len(all_pairs)
    return dict(subdivisions=count,nonedge_pairs=chords,nonempty_maximal_families=families,simultaneous_deletion_checks=surviving)

def atlas_check():
    import networkx as nx
    def par(G):
        n=len(G); E={tuple(sorted(e)) for e in G.edges()}
        return n-max_sets(n,E)[0]-len(nx.max_weight_matching(G,maxcardinality=True))
    def counts(G):
        a=0;b=0
        for u,v in list(G.edges()):
            G.remove_edge(u,v);a+=par(G)==0;G.add_edge(u,v)
        for u in G:
            H=nx.convert_node_labels_to_integers(G.subgraph(set(G)-{u}))
            b+=par(H)==0
        return a,b
    # Generate every labeled candidate on <=7 vertices; only mu=3 can occur.
    candidates=[]
    for ls in comps(1,6):
        n,E,pref,paths=subdivision(ls)
        for C in predicted_families(E,pref,paths).values():
            C=sorted(C)
            for mask in range(1,1<<len(C)):
                for N in (6,7):
                    G=nx.Graph();G.add_nodes_from(range(N));G.add_edges_from(E|{e for i,e in enumerate(C) if mask>>i&1})
                    if not any(nx.is_isomorphic(G,H) for H in candidates):candidates.append(G)
    vcandidates=[]
    for mu in (2,3):
        c=2*mu-1
        E={tuple(sorted((i,(i+1)%c))) for i in range(c)}
        for mask in range(1,1<<c):
            N={i for i in range(c) if mask>>i&1}
            # Directly check for an independent (mu-1)-set avoiding N.
            if not any(all(tuple(sorted((u,v))) not in E for u,v in combinations(S,2))
                       for S in combinations(set(range(c))-N,mu-1)):
                continue
            for n in range(2*mu+1,8):
                G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(E|{(c,c+1)}|{(i,c) for i in N})
                if not any(nx.is_isomorphic(G,H) for H in vcandidates):vcandidates.append(G)
    one_ke=near=vnear=0; observed=[]; vobserved=[]
    for G in nx.graph_atlas_g():
        if par(G)!=1:continue
        one_ke+=1;mu=len(nx.max_weight_matching(G,maxcardinality=True));r,v=counts(G.copy())
        if mu>=2 and not v and r==2*mu+1:
            near+=1;observed.append(G)
            assert any(nx.is_isomorphic(G,H) for H in candidates)
        if mu>=2 and v and r==2*mu:
            vnear+=1;vobserved.append(G)
            assert any(nx.is_isomorphic(G,H) for H in vcandidates)
    assert all(any(nx.is_isomorphic(G,H) for H in observed) for G in candidates)
    assert all(any(nx.is_isomorphic(G,H) for H in vobserved) for G in vcandidates)
    return dict(one_ke_graphs=one_ke,nonvertex_near_extremal_types=near,generated_types=len(candidates),vertex_near_extremal_types=vnear,vertex_generated_types=len(vcandidates))

if __name__=='__main__':
    print(run_subdivisions())
    print(atlas_check())
