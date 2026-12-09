"""Finite diagnostics for trapped singleton cuts at deleted arm gates."""
import itertools as it
import networkx as nx


def inspect(G, P):
    n=len(G); V=set(G); E=list(G.edges(keys=True))
    assert nx.node_connectivity(nx.Graph(G))>=2
    shores={r:[] for r in P}
    for mask in range(1,(1<<n)-1):
        U={v for v in V if mask>>v&1}
        crossing={i for i,(u,v,k) in enumerate(E) if (u in U)!=(v in U)}
        assert len(crossing)>=3
        if len(crossing)==3 and len(U&P)==1:
            shores[next(iter(U&P))].append((U,crossing))
    stats=[0,0,0,0,0,0,0]
    for Xtuple in it.combinations(V,2):
        X=set(Xtuple); live=P-X
        if not P&X: continue
        comps=list(nx.connected_components(G.subgraph(V-X)))
        if any(len(C&live)>1 for C in comps): continue
        stats[0]+=1
        for x in P&X:
            y=next(iter(X-{x})); S=shores[x]
            for U,F in S:
                assert x in U and y not in U
            direct=sum({u,v}==X for u,v,k in E)
            if y not in P or len(comps)!=2 or direct:
                assert len(S)<=1, (P,X,S)
                stats[1]+=len(S)
                continue
            classes={0:[],1:[]}
            for U,F in S:
                local=[{i for i in F if set(E[i][:2])&C} for C in comps]
                assert sorted(map(len,local))==[1,2]
                j=next(j for j,L in enumerate(local) if len(L)==1)
                classes[j].append((U,F,next(iter(local[j]))))
            for chain in classes.values():
                if not chain: continue
                stats[2]+=1; stats[3]+=len(chain); stats[4]=max(stats[4],len(chain))
                assert len({f for U,F,f in chain})==1
                chain.sort(key=lambda t:len(t[0])); lo,_,f=chain[0]; hi,_,_=chain[-1]
                interval=sorted([(U,F) for U,F in S if lo<=U<=hi],key=lambda t:len(t[0]))
                assert all(f in F for U,F in interval)
                for i,(U,F) in enumerate(interval):
                    for W,Q in interval[i+1:]:
                        assert U<W and F&Q=={f}
                        D=W-U
                        assert len({k for k,(u,v,_) in enumerate(E) if (u in D)!=(v in D)})==4
                        stats[5]+=1
                stats[6]+=len(interval)
    return stats


def main():
    candidates=[]
    for g in nx.graph_atlas_g():
        if len(g)>=4 and nx.node_connectivity(g)>=2 and nx.edge_connectivity(g)>=3:
            candidates.append(nx.MultiGraph(g))
    for k in (3,4,5):
        for counts in it.product((1,2),repeat=k):
            g=nx.MultiGraph(); g.add_nodes_from(range(k+2))
            for r,t in enumerate(counts,2):
                g.add_edges_from([(0,r)]*t+[(1,r)]*(3-t))
            candidates.append(g)
    # Two xy branches: one singleton s with 1+2 attachments, one arbitrarily
    # long double-link chain. Singleton-x cuts have one fixed bypass edge.
    for n in range(5,12):
        g=nx.MultiGraph(); g.add_nodes_from(range(n))
        g.add_edges_from([(0,2),(2,1),(2,1)])
        rail=[0]+list(range(3,n))+[1]
        for u,v in zip(rail,rail[1:]): g.add_edges_from([(u,v)]*2)
        candidates.append(g)
    total=[0]*7; roots=0
    for g in candidates:
        Ps=list(it.combinations(g,4)) if len(g)<=7 else [(0,1,2,len(g)-1)]
        for P in Ps:
            roots+=1; s=inspect(g,set(P))
            total=[max(a,b) if j==4 else a+b for j,(a,b) in enumerate(zip(total,s))]
    print('PASS graphs=%d root_sets=%d fan_pairs=%d finite_traps=%d bypass_classes=%d bypass_cuts=%d max_chain=%d pairwise_interval_checks=%d interval_cuts=%d' % (len(candidates),roots,*total))

if __name__=='__main__': main()
