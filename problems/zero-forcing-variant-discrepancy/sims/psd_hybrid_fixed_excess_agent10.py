"""Exact schedule/entry diagnostics for the hybrid high-overlap PSD bounds.

Python 3; NetworkX.  Analytic proof does not depend on these tests.
"""
from fractions import Fraction as Q
from itertools import combinations
import networkx as nx


def F(m, t):
    if not t:
        return 1
    a, b = divmod(m, t)
    return (a + 1)**(t - b) * (a + 2)**b


def pivots(H, t):
    if not t:
        return []
    a, b = divmod(len(H), t)
    d = a + bool(b)
    tail = pivots(H[d:], t-1)
    return [z for h in H[:d] for z in tail + [h]] + tail


def family(k, e, t):
    assert t >= 2 and k >= e + 5
    s, w = 0, 1
    gs = list(range(2, e+3))
    hs = list(range(e+3, k))
    q = len(hs)
    G = nx.Graph(); G.add_nodes_from(range(k)); G.add_edge(s, w)
    def path(attachments):
        P = list(range(len(G), len(G)+len(attachments)))
        G.add_nodes_from(P); G.add_edges_from(zip(P, P[1:]))
        for z, A in zip(P, attachments):
            G.add_edges_from((z, h) for h in A)
        return P
    for i in range(e+1):
        starter = hs[0] if i == 0 else gs[i-1]
        H = [h for h in hs + gs[i+1:] if h != starter]
        P = path([[starter]] + [[h] for h in pivots(H,t)]
                 + [[gs[i],s], [w,s]])
        if i == 0: x = P[0]
    v = len(G); G.add_edges_from([(v,w),(v,s)])
    P = path([[hs[1],gs[-1]]] + [[h] for h in pivots(hs[2:],t-1)]
             + [[hs[0],s]])
    G.add_edge(v,P[-1])
    for i in range(q-1):
        P = path([[hs[i]]] + [[h] for h in pivots(hs[i+2:],t-1)]
                 + [[hs[i+1],s]])
        G.add_edge(v,P[-1])
    G.add_edge(v,path([[hs[-1]]])[0])
    S = set(range(k)); T = S-{s}|{x}
    ms = [k-4]+[k-i-3 for i in range(1,e+1)]
    expected = (k+q+2+F(q-2,t-1)+sum(F(m,t-1) for m in range(q-1))
                +sum(F(m,t)+2 for m in ms))
    assert len(G)==expected and nx.is_connected(G)
    return G,S,T


def process(G, S):
    A={z:set(G[z]) for z in G}; W=set(G)-S; rounds=[]
    while W:
        todo={}
        unseen=set(W)
        while unseen:
            start=unseen.pop(); C={start}; stack=[start]
            while stack:
                for z in A[stack.pop()] & unseen:
                    unseen.remove(z); C.add(z); stack.append(z)
            sources={}
            for z in C:
                for u in A[z]-W:
                    sources[u]=z if u not in sources else None
            for u,z in sources.items():
                if z is not None: todo[z]=u
        if not todo: return None
        rounds.append(todo); W.difference_update(todo)
    return rounds


def gram_complete(G,S,T):
    """Use exact rational tree elimination to produce actual Schur support."""
    W=set(G)-S; forest=G.subgraph(W)
    assert nx.is_forest(forest)
    lam=1+max(dict(forest.degree()).values()); parent={}; order=[]
    for C in nx.connected_components(forest):
        root=min(C); parent[root]=None; order.append(root)
        for u,v in nx.bfs_edges(forest,root):
            parent[v]=u; order.append(v)
    diag={z:Q(lam) for z in W}
    for z in reversed(order):
        if parent[z] is not None: diag[parent[z]]-=1/diag[z]
    def solve(B):
        b={z:Q(B.get(z,0)) for z in W}; x={}
        for z in reversed(order):
            if parent[z] is not None: b[parent[z]]+=b[z]/diag[z]
        for z in order:
            x[z]=(b[z]+x.get(parent[z],0))/diag[z]
        assert all(lam*x[z]-sum(x[v] for v in forest[z])==B.get(z,0) for z in W)
        return x
    Bs={z:Q(1) for z in G[0] if z in W}; u=solve(Bs)
    assert all(v>0 for v in u.values()); B={0:Bs}
    for h in S-{0}:
        A=sorted(set(G[h])&W); assert A
        B[h]={z:Q(1) for z in A}
        if h!=1:
            assert len(A)>=2
            B[h][A[-1]]=-sum(u[z] for z in A[:-1])/u[A[-1]]
    Y={h:solve(B[h]) for h in S}
    H=G.copy()
    for a,b in combinations(sorted(S),2):
        weight=sum(w*Y[b][z] for z,w in B[a].items())
        assert weight==sum(w*Y[a][z] for z,w in B[b].items())
        if a==0: assert bool(weight)==(b==1)
        if weight: H.add_edge(a,b)
        elif H.has_edge(a,b): H.remove_edge(a,b)
    assert [set(r) for r in process(H,S)]==[set(r) for r in process(G,S)]
    assert [set(r) for r in process(H,T)]==[set(r) for r in process(G,T)]
    return H


def check_entries(G,S,T,fast,slow):
    """Check root replacement and depletion on fast round-one children."""
    X=set().union(*(set(r) for r in slow if len(r)>1))
    R=T|X; W=set(G)-R; birth={}; source={}
    for r in slow:
        if len(r)>1: continue
        z,u=next(iter(r.items()))
        assert z in W and u not in W and set(G[u])&W=={z}
        birth[z]=len(birth); source[z]=u; W.remove(z)
    assert not W
    fset=set(fast[0]); total=0; Ccount=0
    for C in nx.connected_components(G.subgraph(set(G)-S)):
        if not C-T: continue
        Ccount+=1
        F0=C&fset; root={fast[0][z] for z in F0}
        assert len(root)==len(F0) and root<=S
        pool=(S-root)|F0; assert len(pool)==len(S)
        Ds=list(nx.connected_components(G.subgraph(C-F0)))
        earlier=set()
        for D in sorted((D for D in Ds if not D&R),key=lambda D:min(birth[z] for z in D)):
            B=set().union(*(set(G[z]) for z in D))-D
            assert B<=pool and not B&earlier
            z=min(D,key=lambda z:birth[z]); u=source[z]
            assert u in B and u not in earlier
            assert len(B)<=len(S)-len(earlier)
            if len(fast)<=2: assert len(D)<=len(B)
            earlier.add(u); total+=1
    assert Ccount<=sum(len(r)-1 for r in slow)+2
    return total


def main():
    cases=grams=entries=0
    for k in range(5,13):
        for e in range(min(k-5,3)+1):
            for t in (2,3,4):
                G,S,T=family(k,e,t)
                fast,slow=process(G,S),process(G,T)
                assert fast and slow and len(fast)<=t
                assert len(slow)==len(G)-k-e and len(S&T)==k-1
                assert [len(r) for r in slow[:-1]]==[1]*(len(slow)-1)
                assert len(slow[-1])==e+1
                entries+=check_entries(G,S,T,fast,slow); cases+=1
                if k<=7 and t<=3:
                    gram_complete(G,S,T); grams+=1
    atlas_pairs=atlas_entries=0
    for G in nx.graph_atlas_g():
        if not 2<=len(G)<=6 or not nx.is_connected(G): continue
        for k in range(1,len(G)):
            runs={frozenset(S):p for S in combinations(G,k)
                  if (p:=process(G,set(S))) is not None}
            if not runs: continue
            for S,fast in runs.items():
                if not 1<=len(fast)<=3: continue
                for T,slow in runs.items():
                    if len(S&T)!=k-1: continue
                    atlas_entries+=check_entries(G,set(S),set(T),fast,slow)
                    atlas_pairs+=1
            break
    print(f'PASS {cases} hybrid schedules, {grams} exact Gram completions, '
          f'{entries} family first-entry checks; {atlas_pairs} atlas pairs, '
          f'{atlas_entries} atlas first-entry checks')


if __name__=='__main__': main()
