"""Independent exact diagnostics for Agent1 temporal companion theorems."""
from itertools import combinations, product
from functools import lru_cache
import random
import networkx as nx

def reverse_masks(n, timed, strict=False):
    R = [1 << i for i in range(n)]
    for t in sorted(set(t for _, _, t in timed)):
        if strict:
            T=R.copy()
            for a,b,x in timed:
                if x==t: T[a]|=R[b]; T[b]|=R[a]
            R=T
            continue
        G = nx.Graph()
        G.add_edges_from((a,b) for a,b,x in timed if x==t)
        for C in nx.connected_components(G):
            v=0
            for i in C: v |= R[i]
            for i in C: R[i]=v
    return R

def min_cover(R, weights=None):
    n=len(R); weights=[1]*n if weights is None else weights
    A=[sum(1<<j for j in range(n) if R[j]>>i&1) for i in range(n)]
    @lru_cache(None)
    def dp(U):
        if not U: return 0
        j=min((i for i in range(n) if U>>i&1),key=lambda j:R[j].bit_count())
        return min(weights[i]+dp(U&~A[i]) for i in range(n) if R[j]>>i&1)
    return dp((1<<n)-1)

def pack(G):
    V=list(G); n=len(V); idx={v:i for i,v in enumerate(V)}
    D=[sum(1<<idx[u] for u in nx.single_source_shortest_path_length(G,v,cutoff=2)) for v in V]
    @lru_cache(None)
    def rec(U):
        if not U:return 0
        i=max((j for j in range(n) if U>>j&1),key=lambda j:(D[j]&U).bit_count())
        return max(rec(U&~(1<<i)),1+rec(U&~D[i]))
    return rec((1<<n)-1)

def cactus(t):
    E=[]
    for j in range(t):
        x=12*j
        E += [(x+i,x+(i+1)%6,1+i%2) for i in range(6)]
        for i in range(3):
            r=x+2*i+1; p=x+6+2*i; q=p+1
            E += [(r,p,3),(p,q,1)]
        if j: E.append((x-2,x+6,2)) # previous last parent to current first
    return E

def test_cactus():
    for t in range(1,9):
        E=cactus(t); G=nx.Graph((a,b) for a,b,_ in E); n=12*t
        assert len(G)==n and nx.is_connected(G) and nx.is_bipartite(G)
        assert max(dict(G.degree()).values())==3
        assert len(nx.cycle_basis(G))==t
        for v in G:
            ts=[z for a,b,z in E if v==a or v==b]; assert len(set(ts))==len(ts)
        R=reverse_masks(n,E)
        for j in range(t):
            x=12*j
            for i in range(3):
                p=x+6+2*i;q=p+1
                assert R[q]==(1<<p)|(1<<q)
            masks=[R[x+i] for i in (0,2,4)]
            assert all(m&~(((1<<6)-1)<<x)==0 for m in masks)
            assert not (masks[0]&masks[1]&masks[2])
        if t<=4:
            assert pack(G)==4*t
            assert min_cover(R)==5*t
        print('cactus',t,'rho',4*t,'M',5*t,flush=True)

def hard_instance(G):
    G=nx.disjoint_union(G,nx.complete_graph(3)); G=nx.convert_node_labels_to_integers(G)
    H=nx.Graph(); H.add_nodes_from(G); z=len(G); H.add_node(z)
    for i,(a,b) in enumerate(G.edges(),z+1):H.add_edges_from([(a,i),(b,i),(z,i)])
    return G,H

def test_sparse():
    c=0
    for G in nx.graph_atlas_g():
        if not len(G) or len(G)>6 or min(dict(G.degree()).values())==0:continue
        A,H=hard_instance(G); a=nx.algorithms.clique.graph_clique_number(nx.complement(A)) if hasattr(nx.algorithms.clique,'graph_clique_number') else max(map(len,nx.find_cliques(nx.complement(A))))
        assert nx.is_connected(H) and nx.is_bipartite(H) and max(nx.core_number(H).values())<=3
        assert pack(H)==a+1
        c+=1
    print('sparse packing reduction instances',c,flush=True)

def weighted(items, flags):
    E=[]; w=[]; aux=[]; K=1+sum(items); BIG=3*K
    def vertex(weight, extra=False):
        i=len(w);w.append(weight)
        if extra:aux.append(i)
        return i
    A=vertex(K); B=vertex(K); z=vertex(BIG)
    def arc(x,y,t1,t2):
        p=vertex(BIG,True);E.extend([(x,p,t1),(p,y,t2)])
    arc(A,z,1,2);arc(B,z,1,2)
    pairs=[]
    for item,f in zip(items,flags):
        u=vertex(BIG,True);v=vertex(BIG,True); a=vertex(item);b=vertex(item);pairs.append((a,b))
        arc(A,u,3,4);arc(B,u,1,2); E.append((u,v,5 if f else 3))
        arc(v,a,6,7);arc(v,b,4,5);arc(A,b,1,2);arc(B,a,1,2)
    E.append((A,B,8))
    edge_set={frozenset((i,j)) for i,j,_ in E}
    for i in aux:
        h=B if frozenset((A,i)) in edge_set else A
        assert frozenset((h,i)) not in edge_set
        E.append((h,i,9))
    return E,w,pairs,z,K

def test_weighted():
    rng=random.Random(1712); cnt=0
    for n in range(1,7):
        for _ in range(10):
            items=[rng.randint(1,20) for _ in range(n)]; W=sum(items)
            opt=0
            for f in product((0,1),repeat=n):
                E,w,pairs,z,K=weighted(items,f);R=reverse_masks(len(w),E)
                RR=reverse_masks(len(w),E,strict=True)
                # For all affordable seed choices, both variants agree on each target.
                affordable=sum(1<<j for j,x in enumerate(w) if x<2*K)
                assert all((R[j]&affordable)==(RR[j]&affordable) for j in [z]+[x for p in pairs for x in p])
                assert all((RR[j]&3)==3 for j in range(len(w)) if j not in {x for p in pairs for x in p})
                assert R[z]&((1<<0)|(1<<1))==3
                for i,(a,b) in enumerate(pairs):
                    assert bool(R[a]&1)==bool(f[i]) and R[a]&2
                    assert bool(R[b]&2)==(not f[i]) and R[b]&1
                    # No target seed reaches another target, or the sentinel.
                    S=sum((1<<x)|(1<<y) for x,y in pairs)
                    assert R[a]&S==1<<a and R[b]&S==1<<b
                assert not R[z]&S
                v=K+min(sum(x for x,y in zip(items,f) if y),sum(x for x,y in zip(items,f) if not y))
                # Exclude unaffordable vertices by the explicit feasible upper bound <2K.
                low=[i for i,x in enumerate(w) if x<2*K]
                best=2*K
                for mask in range(1<<len(low)):
                    cost=sum(w[x] for i,x in enumerate(low) if mask>>i&1)
                    if cost>=best:continue
                    bits=sum(1<<x for i,x in enumerate(low) if mask>>i&1)
                    if all(bits&r for r in R):best=cost
                assert best==v
                opt=max(opt,v);cnt+=1
            assert opt==K+max(min(s,W-s) for s in {sum(items[i] for i in range(n) if mask>>i&1) for mask in range(1<<n)})
    print('weighted list exact comparisons',cnt,flush=True)

if __name__=='__main__':
    test_cactus();test_sparse();test_weighted()
