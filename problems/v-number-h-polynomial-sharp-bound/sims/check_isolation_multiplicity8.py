"""Exact graph-level diagnostics for truncated Hall multiplicity and color averaging.
Run from sims with Python 3 + NetworkX 3.6.1 and check_bounded_deficit8.py.
The graph proof is analytic; these finite checks are not a completeness claim.
"""
import itertools
import random
import networkx as nx
from check_bounded_deficit8 import exact_v_alpha


def greedy(g):
    left = set(g)
    centers, blocks = [], []
    while left:
        x = max(left, key=lambda a: (len(set(g[a]) & left), -a))
        block = set(g[x]) & left
        if len(block) < 2:
            break
        centers.append(x)
        blocks.append(block)
        left -= block | {x}
    K = set().union(*blocks)
    assert K == set().union(*(set(g[x]) for x in centers))
    edges = list(g.subgraph(left).edges)
    assert all(g.subgraph(left).degree(x) <= 1 for x in left)
    D = sum(len(b)-1 for b in blocks)
    i = len(left)-2*len(edges)
    assert len(g) == 2*len(centers)+D+2*len(edges)+i
    return centers, blocks, K, left, edges, D, i


def test(g, v, alpha, A, color=None):
    n = len(g)
    d = n-2*v
    kap = n-alpha-v
    r = max(1,min(dict(g.degree()).values())-1)
    S, blocks, K, left, E, D, i = greedy(g)
    s,m = len(S),len(E)
    assert d == D+i+2*(s+m-v)
    neighbors = {e: (set(g[e[0]])|set(g[e[1]]))&K for e in E}
    assert all(len(N)>=r for N in neighbors.values())
    P,good = K.copy(),set(E)
    while P:
        b=nx.Graph()
        xs=[('v',x) for x in sorted(P)]
        b.add_nodes_from(xs,bipartite=0)
        b.add_nodes_from([('e',e) for e in good],bipartite=1)
        b.add_edges_from((('v',x),('e',e)) for e in good for x in neighbors[e]&P)
        M=nx.algorithms.bipartite.maximum_matching(b,top_nodes=xs)
        free=[x for x in xs if x not in M]
        if not free:
            break
        seen,todo=set(free),list(free)
        while todo:
            for e in b[todo.pop()]:
                if e in M and M[e] not in seen:
                    seen.add(M[e]);todo.append(M[e])
        U={x[1] for x in seen}
        doomed={e for e in good if neighbors[e]&U}
        assert len(doomed)<len(U)
        P-=U;good-=doomed
    assert len(E)-len(good)<=len(K)
    owner={}
    if P:
        owner.update({M[('v',x)][1]:x for x in P})
    for e in good-owner.keys():
        owner[e]=min(neighbors[e])
    assert set(owner)==good and set(owner.values())==P
    assert all(neighbors[e]<=P for e in good)
    # Choose exactly r distinct neighbors including the Hall owner.
    trunc={e:{x}|set(sorted(neighbors[e]-{x})[:r-1]) for e,x in owner.items()}
    assert all(len(B)==r for B in trunc.values())
    owned={x:{e for e in good if owner[e]==x} for x in P}
    incidence={x:{e for e in good if x in trunc[e]} for x in P}
    bad={x:{y for y in P-{x} if all(x in trunc[e] for e in owned[y])} for x in P}
    assert sum(map(len,incidence.values()))==r*len(good)
    assert sum(map(len,bad.values()))<=(r-1)*len(P)
    q=len(P)-sum(b<=P for b in blocks)
    C=set(g)-A
    Q=len(P&C)-sum(b<=P&C for b in blocks)
    assert 0<=Q<=q
    B=d-q
    Kcap=kap-Q
    for x in P:
        W={x}
        for y in sorted(P-{x}):
            if not any(g.has_edge(y,z) for z in W): W.add(y)
        touched={e for e in good if neighbors[e]&W}
        assert len(touched)>=len(incidence[x])+len(W)-1-len(bad[x])
        assert 2*(len(touched)-len(W))<=B
        assert len(touched)-len(W)<=Kcap
        assert 2*(len(incidence[x])-1-len(bad[x]))<=B
        assert len(incidence[x])-1-len(bad[x])<=Kcap
    assert r*n<=q*(d-q+2)+(11*r-2)*d
    assert 4*r*n<=(d+22*r-2)**2-(22*r-2)**2+4
    assert r*n-(16*r-2)*d<=Q*(d-Q+2)
    assert r*n-(16*r-2)*d<=2*Q*(kap-Q+1)
    for L,T in [(2,1),(3,2),(11,3),(100,99)]:
        f=(L-T)*d+2*T*kap
        assert 4*L*(L+T)*(r*n-(16*r-2)*d)<=(f+2*L)**2
    # Color witnesses: use full neighborhoods of the centers, not just
    # their assigned blocks (later centers may see earlier blocks).
    col=color if color is not None else nx.coloring.greedy_color(g, strategy='largest_first')
    assert all(col[u]!=col[w] for u,w in g.edges)
    k=max(4,max(col.values())+1)
    total=0
    for c in range(k):
        W={x for x in K if col[x]==c}
        U=W|{x for x in S if not (set(g[x])&W)}
        assert all(not g.has_edge(x,y) for x,y in itertools.combinations(U,2))
        removed=U|set().union(*(set(g[x]) for x in U))
        H=g.subgraph(set(g)-removed)
        isol={x for x in H if H.degree(x)==0}
        saving=len(removed)+len(isol)-2*len(U)
        assert saving<=d
        total+=saving
    assert total>=2*m+i+(k-2)*s
    assert n+(k-4)*s<=(k+1)*d
    return r


def clique_pairs(p,R,r,asymmetric=False):
    g=nx.complete_graph(p)
    sets=[]
    loads=[0]*p
    full=[0]*p
    for j in range(R):
        a=p+2*j;b=a+1
        S={(j*r+t)%p for t in range(r)}
        g.add_edge(a,b)
        g.add_edges_from((a,x) for x in S)
        g.add_edges_from((b,x) for x in S)
        for x in S: loads[x]+=1;full[x]+=1
        sets.append(S)
    if asymmetric and sum((-1)**x for x in loads)==1:
        x=min(set(range(p))-sets[0])
        g.add_edge(p,x);loads[x]+=1
        killed=x
    else:killed=None
    assert min(full)>=1
    pminus1=(-1)**R*(1-sum((-1)**full[x] for x in range(p) if x!=killed))
    if asymmetric: assert pminus1!=0
    assert min(dict(g.degree()).values())>=r+1
    A={p+2*j for j in range(R)}
    v=R-max(loads)+1
    alpha=R
    return g,v,alpha,A,pminus1


def main():
    cases={}
    for g in nx.graph_atlas_g():
        if len(g)>=3 and nx.is_connected(g):
            r=test(g,*exact_v_alpha(g));cases[r]=cases.get(r,0)+1
    print('atlas cases by r:',sorted(cases.items()))
    rng=random.Random(8220261208)
    count=0
    for n in range(8,15):
        for _ in range(50):
            g=nx.gnp_random_graph(n,rng.uniform(.15,.95),seed=rng.randrange(2**32))
            if nx.is_connected(g): test(g,*exact_v_alpha(g));count+=1
    print('random exact connected graphs:',count)
    count=0; brute=0; repaired=0
    for r in range(1,7):
        for p in range(r+2,r+8):
            for R in [p,2*p,3*p+1]:
                g,v,a,A,z=clique_pairs(p,R,r,True)
                test(g,v,a,A)
                assert z!=0
                if len(g)<=17:
                    vv,aa,_=exact_v_alpha(g)
                    assert (vv,aa)==(v,a);brute+=1
                if clique_pairs(p,R,r,False)[-1]==0:repaired+=1
                count+=1
    print('balanced pair-core constructions:',count,'brute checked:',brute,'parity repairs:',repaired)
    print('PASS')

if __name__=='__main__': main()
