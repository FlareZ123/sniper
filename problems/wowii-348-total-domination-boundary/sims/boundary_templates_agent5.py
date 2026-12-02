"""Independent exact diagnostics for the WOWII 348 constructive equality grammar.

Requires networkx. Exhausts all connected atlas graphs, all nonisomorphic
n<=14 trees, and generates the minimum-order zero-residue constructions.
This is corroboration, not a premise of the analytic theorem.
"""
from itertools import combinations
from collections import Counter
import networkx as nx


def gamma_brute(G):
    V = tuple(G)
    N = {v: set(G[v]) for v in G}
    for k in range(2, len(V)+1):
        ds = [set(D) for D in combinations(V,k)
              if all(N[v].intersection(D) for v in V)]
        if ds:
            return k, ds
    raise AssertionError('no total dominating set')


def gamma_tree(G):
    """Four-state rooted DP retaining one minimizing set, not just value."""
    root = next(iter(G))
    parent = {root: None}
    order = [root]
    for v in order:
        for w in G[v]:
            if w != parent[v]:
                parent[w] = v
                order.append(w)
    tab = {}
    for v in reversed(order):
        children = [w for w in G[v] if parent.get(w) == v]
        for p in (0,1):
            for z in (0,1):
                state = {False: (z, {v} if z else set())}
                for w in children:
                    nxt = {}
                    for seen,(cost,S) in state.items():
                        for y in (0,1):
                            sub = tab.get((w,z,y))
                            if sub is None:
                                continue
                            key = seen or bool(y)
                            cand = (cost+sub[0], S|sub[1])
                            if key not in nxt or cand[0] < nxt[key][0]:
                                nxt[key] = cand
                    state = nxt
                ok = [val for seen,val in state.items() if p or seen]
                tab[v,p,z] = min(ok,key=lambda x:x[0]) if ok else None
    ans = min((tab[root,0,z] for z in (0,1) if tab[root,0,z]),key=lambda x:x[0])
    assert len(ans[1]) == ans[0]
    assert all(set(G[v]) & ans[1] for v in G)
    return ans


def envelope(s,mu):
    return s + 2*(s//2-1+mu)//3


def inspect_grammar(G,D):
    s = len(D)
    U = set(G)-D
    deg = dict(G.degree())
    d2 = {v for v in G if deg[v] == 2}
    X = {v for v in G if v not in d2 and set(G[v]) & d2}
    mu = G.number_of_edges()-len(G)+1
    assert len(X) == envelope(s,mu)
    C = G.subgraph(D)
    c = nx.number_connected_components(C)
    rho = C.number_of_edges()-s+c
    j = s//2-c
    h = s//2-1+mu
    b, eta = divmod(2*h,3)
    A = D & d2
    B = D-A
    H = {v for v in X & U if not (set(G[v]) & A)}
    assert len(H) == b and B <= X
    assert all(len(set(G[v])&D)==1 for v in A)
    an = [next(iter(set(G[v])&U)) for v in A]
    assert len(set(an)) == len(an)
    assert all(deg[v] != 2 for v in an)
    Z = {x: min(set(G[x]) & U & d2) for x in H}
    assert len(set(Z.values())) == b
    assert all(set(G[z]) & D <= B and len(set(G[z]) & D)==1 for z in Z.values())
    J = G.subgraph(U).copy()
    J.remove_edges_from(Z.items())
    assert all(J.degree(z) == 0 for z in Z.values())
    E = U-H-set(Z.values())
    ta = [(len(set(G[x]) & D)-1, deg[x]-3) for x in H]
    ej = [(len(set(G[y]) & D)-1,J.degree(y)) for y in E]
    assert all(t>=0 and a>=0 for t,a in ta)
    assert all(u>=0 and (u,v) in {(0,0),(0,1),(0,2),(1,0)} for u,v in ej)
    for x in H:
        t = len(set(G[x])&D)-1
        a = deg[x]-3
        assert J.degree(x) == 1+a-t
        assert set(G[x]) & D <= B
    assert 2*j+2*rho+sum(t+a for t,a in ta)+sum(2*u+v for u,v in ej)==eta
    # The grammar is constructive: reconstruct from C, marked H--Z edges,
    # socket pairings and prescribed ports. No minimum-set oracle in reconstruction.
    G2 = nx.Graph()
    G2.add_nodes_from(G)
    G2.add_edges_from(C.edges())
    G2.add_edges_from(Z.items())
    G2.add_edges_from(J.edges())
    G2.add_edges_from((v,w) for v in U for w in G[v] if w in D)
    assert set(map(frozenset,G2.edges())) == set(map(frozenset,G.edges()))
    # A sole degree-three exceptional non-H vertex has its two socket neighbors in H.
    for y in E:
        if deg[y]==3:
            assert set(J[y]) <= H and J.degree(y)==2
    # Zero-residue tree minimum-order and rigidity, q>=1.
    if mu==0 and eta==0 and h>0:
        q=h//3
        expected=15*q+5+(s%2)
        assert len(G)>=expected
        if len(G)==expected:
            for C0 in nx.connected_components(C):
                d=sum(1 for v in C0 for w in G[v] if w in U and deg[w]>1)
                l=sum(1 for v in C0 for w in G[v] if w in U and deg[w]==1)
                assert l==3-d
                if len(C0)==2:
                    assert len(C0&A)==1 and d in (1,2)
                else:
                    assert len(C0)==3 and len(C0&A)==2 and d==1
    return eta, (j,rho,tuple(sorted(x for x in ta if x!=(0,0))),tuple(sorted(x for x in ej if x!=(0,0))))


def min_zero_tree(q,odd):
    assert q>=1
    # 4-uniform incidence tree, connector nodes form a chain via shared core pairs.
    ports=[]
    next_core=0
    for i in range(q):
        p=[] if i==0 else [ports[-1][-1]]
        while len(p)<4:
            p.append(next_core)
            next_core+=1
        ports.append(p)
    assert next_core==3*q+1
    incidence=Counter(i for p in ports for i in p)
    triple=next(i for i,d in incidence.items() if d==1) if odd else None
    G=nx.Graph(); D=set()
    for i in incidence:
        b=('b',i); a=('a',i); l=('l',i)
        D.update((a,b));G.add_edges_from([(a,b),(a,l)])
        if i==triple:
            aa=('aa',i);ll=('ll',i);D.add(aa);G.add_edges_from([(aa,b),(aa,ll)])
        elif incidence[i]==1:
            G.add_edge(b,('leafb',i))
    for i,p in enumerate(ports):
        x,y,z,w=(('x',i),('y',i),('z',i),('w',i))
        G.add_edges_from([(x,z),(x,y),(y,w),
                          (x,('b',p[0])),(z,('b',p[1])),
                          (y,('b',p[2])),(w,('b',p[3]))])
    G=nx.convert_node_labels_to_integers(G)
    # DP reconstructs D independently of the intended labels.
    s,D=gamma_tree(G)
    assert s==6*q+2+odd and len(G)==15*q+5+odd and nx.is_tree(G)
    inspect_grammar(G,D)
    return G


def main():
    counts=Counter(); patterns=set(); ntrees=0; natlas=0; brute_cross=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G):
            continue
        natlas+=1
        s,ds=gamma_brute(G)
        d2={v for v,d in G.degree() if d==2}
        x=sum(v not in d2 and bool(set(G[v])&d2) for v in G)
        mu=G.number_of_edges()-len(G)+1
        assert x<=envelope(s,mu)
        if x==envelope(s,mu):
            for D in ds:
                eta,p=inspect_grammar(G,D);counts['atlas',eta]+=1;patterns.add((eta,p))
    for n in range(3,15):
        for G in nx.nonisomorphic_trees(n):
            ntrees+=1
            s,D=gamma_tree(G)
            if n<=8:
                assert s==gamma_brute(G)[0];brute_cross+=1
            d2={v for v,d in G.degree() if d==2}
            x=sum(v not in d2 and bool(set(G[v])&d2) for v in G)
            assert x<=envelope(s,0)
            if x==envelope(s,0):
                eta,p=inspect_grammar(G,D);counts['trees',eta]+=1;patterns.add((eta,p))
    for q in range(1,51):
        for odd in (0,1):
            min_zero_tree(q,odd)
    print('atlas graphs',natlas,'trees',ntrees,'DP/brute comparisons',brute_cross)
    print('equality certificates',dict(sorted(counts.items())))
    print('distinct observed defect signatures',len(patterns))
    print('zero-residue minimum-order constructions 100 PASS')

if __name__=='__main__':
    main()
