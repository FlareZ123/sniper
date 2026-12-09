"""Exact diagnostics of mixed-target saturated-row exchange/deficit bounds.
Python 3 + networkx. Analytic proof does not depend on these tests."""
import itertools
import random
import networkx as nx

SEED = 120116304

def evaluate(g, X):
    n=len(X)
    xs=sorted(X)
    bits={v:1<<i for i,v in enumerate(xs)}
    rows={v:({v}|set(g[v])) & X for v in g}
    masks=[sum(bits[w] for w in rows[v]) for v in g]
    maxima=[]
    for k in range(n,-1,-1):
        for choice in itertools.combinations(xs,k):
            mask=sum(bits[v] for v in choice)
            if all((mask & row).bit_count()<=2 for row in masks):
                maxima.append(set(choice))
        if maxima: break
    # Deduplicate rows, discard size <=3 for surplus (can never increase it).
    big=sorted(set(mask for mask in masks if mask.bit_count()>3))
    B=0
    Wsurplus=0
    # Weighted surplus B2 can use rows of size 3 as well.
    big2=sorted(set(mask for mask in masks if mask.bit_count()>2))
    for rows_,cost in [(big,3),(big2,2)]:
        dp=[0]*(1<<len(rows_));opt=0
        for m in range(1,len(dp)):
            low=m&-m;dp[m]=dp[m^low]|rows_[low.bit_length()-1]
            opt=max(opt,dp[m].bit_count()-cost*m.bit_count())
        if cost==3:B=opt
        else:Wsurplus=opt
    f=g.subgraph(X).number_of_edges()
    H=sum(max(0,len(rows[c])-2) for c in set(g)-X)
    W=n-Wsurplus
    for T in maxima:
        R=X-T;delta=len(R)
        saturated={c for c,row in rows.items() if len(row&T)==2}
        blockers={r:{c for c in saturated if r in rows[c]} for r in R}
        assert all(blockers.values())
        unique={r for r in R if len(blockers[r])==1}
        forced={next(iter(blockers[r])) for r in unique}
        pairs=[rows[c]&T for c in forced]
        assert sum(map(len,pairs))==len(set().union(*pairs)), (g.edges(),X,T,forced,pairs)
        R0,R1,R2=({r for r in R if len(set(g[r])&T)==i} for i in range(3))
        D0=R0 & unique
        U1={r for r in R1 if not (blockers[r]-T)}
        C0={next(iter(blockers[r])) for r in D0}
        C1={next(iter(blockers[r])) for r in U1}
        k_ext=len(C0-X)
        k_T=len(C1)
        mt=g.subgraph(T).number_of_edges()
        extra=f+H-(2*len(R2)+len(R1)+2*len(R0)-len(D0)+len(R1)-len(U1)+mt)
        assert extra>=0
        union=set().union(*(rows[c] for c in C0|C1))
        assert len(union)-3*len(C0|C1)>=len(D0)+len(U1)-k_ext-k_T
        assert 2*delta-f-H<=B+k_ext-(mt-k_T)-extra
        cover=set().union(*(rows[c] for c in forced))
        assert W-k<=len(R-cover)
        assert H>=k_ext
    return len(maxima),W-k, max((len({r for r in X-T if len({c for c,row in rows.items() if r in row and len(row&T)==2})==1}) for T in maxima), default=0)

def high_girth_random(n,rng):
    g=nx.empty_graph(n)
    edges=list(itertools.combinations(range(n),2));rng.shuffle(edges)
    target=rng.randrange(0,2*n+1)
    for u,v in edges:
        if g.number_of_edges()>=target:break
        if not nx.has_path(g,u,v) or nx.shortest_path_length(g,u,v)>=6:
            g.add_edge(u,v)
    return g

def main():
    rng=random.Random(SEED)
    cases=[]
    for g in nx.graph_atlas_g():
        if len(g) and all(len(c)>=7 for c in nx.minimum_cycle_basis(g)):
            for k in range(1,len(g)+1):
                cases.extend((g,set(X)) for X in itertools.combinations(g,k))
    for _ in range(1800):
        g=high_girth_random(rng.randint(7,15),rng)
        X={v for v in g if rng.random()<rng.uniform(.3,.95)}
        if X:cases.append((g,X))
    stats=[evaluate(g,X) for g,X in cases]
    print(f'PASS cases={len(stats)} maximum_sets={sum(x[0] for x in stats)} positive_W_minus_L={sum(x[1]>0 for x in stats)} max_gap={max(x[1] for x in stats)} seed={SEED}')
if __name__=='__main__':main()
