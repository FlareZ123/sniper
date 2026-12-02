#!/usr/bin/env python3
"""Finite diagnostics for the exact local-marker reduction (not its proof)."""
import random
import networkx as nx
from odd_transversal_agent16 import bits, masks, state_ir, state_maximal, alpha_table, actual_maximal


def construct(h):
    n=len(h); t=10; m=4; b=t+m
    codes=[1<<j for j in range(m)]+[(1<<j)|(1<<k) for j in range(m) for k in range(j+1,m)]
    g=nx.Graph(); g.add_nodes_from(range(n*b))
    C=[set(range(i*b,i*b+t)) for i in range(n)]
    M=[set(range(i*b+t,(i+1)*b)) for i in range(n)]
    for i in range(n):
        for k,code in enumerate(codes):
            g.add_edges_from((i*b+k,i*b+t+j) for j in bits(code))
    for i,j in h.edges: g.add_edges_from((v,w) for v in C[i] for w in C[j])
    assert nx.is_connected(g) and max(dict(g.degree()).values())<=32
    assert len({frozenset(g[v]) for v in g})==len(g)
    if not any(nx.triangles(h).values()): assert not any(nx.triangles(g).values())
    return g,C,M


def greedy(adj,rng,E=None,D=0):
    if E is None:E=(1<<len(adj))-1
    order=list(range(len(adj)))*2; rng.shuffle(order)
    for i in order:
        v=1<<i
        if E&v:
            if state_ir(adj,E^v,D|v): E^=v; D|=v
        elif D&v and state_ir(adj,E,D^v): D^=v
    # A vertex initially empty might have both its attempts fail/occur before selection.
    # Complete greedily; heredity makes unsuccessful additions permanently impossible.
    for i in range(len(adj)):
        v=1<<i
        if E&v and state_ir(adj,E^v,D|v): E^=v; D|=v
        if D&v and state_ir(adj,E,D^v): D^=v
    assert state_maximal(adj,E,D)
    return E,D


def check(h,g,C,M,Eb,Db,alpha):
    E=set(bits(Eb)); D=set(bits(Db)); R=set(g)-E
    for e in E:R.difference_update(g[e])
    J={e for e in E if E.intersection(g[e])}
    for e in J: assert sum(set(g[r])&E=={e} for r in g[e] if r not in E)>=2
    bip=nx.Graph(); L=[('d',v) for v in D]; bip.add_nodes_from(L)
    bip.add_nodes_from(('r',v) for v in R)
    bip.add_edges_from((('d',v),('r',w)) for v in D for w in g[v] if w in R)
    matching=nx.bipartite.maximum_matching(bip,top_nodes=L)
    assert all(v in matching for v in L)
    phi={v:matching['d',v][1] for v in D}
    n=len(h); e=[len(E&c) for c in C]; d=[len(D&c) for c in C]
    sm=[2*len(m-E)-len(m&D) for m in M]
    s=[20-2*e[i]-d[i]+sm[i] for i in range(n)]
    q=[sum(w in C[i] and v not in M[i] for v,w in phi.items()) for i in range(n)]
    I0={i for i in h if e[i] and not any(e[j] for j in h[i])}
    K={i for i in h if e[i] and i not in I0}
    Z={i for i in h if not e[i] and not any(e[j] for j in h[i])}
    B=K|Z; Q=B|{j for i in B for j in h[i]}; T=set(h)-I0-Q
    assert not I0&Q
    assert all(d[i]<=len(R&M[i])+2 for i in h)
    assert all(s[i]>=8+q[i] for i in h)
    assert all(s[i]>=18 for i in set(h)-I0)
    assert all(not(R&C[i]) or i in I0|Z for i in h)
    for i in T:
        f=sum(v in C[i] and w not in M[i] for v,w in phi.items())
        assert s[i]>=20-f
        assert all(w in M[i] or any(w in C[j] for j in I0) for v,w in phi.items() if v in C[i])
    hb=sum(1<<i for i in B); ab=alpha_table(masks(h))[hb]
    assert len(Q)<=6*ab
    assert sum(s)>=8*alpha+20*(n-alpha)
    return len(K),len(Z),len(T)


def main():
    rng=random.Random(161206)
    hs=[h for h in nx.graph_atlas_g() if 2<=len(h)<=5 and nx.is_connected(h) and max(dict(h.degree()).values())<=3]
    hs += [nx.cycle_graph(n) for n in range(6,9)]
    hs += [nx.path_graph(n) for n in range(6,9)]
    for n in (6,8):
        for k in range(2):
            h=nx.random_regular_graph(3,n,seed=rng.randrange(2**30))
            if nx.is_connected(h):hs.append(h)
    states=direct=0; shapes=set()
    for h in hs:
        h=nx.convert_node_labels_to_integers(h); g,C,M=construct(h); adj=masks(g); ah=alpha_table(masks(h)); a=ah[-1]
        im=next(k for k in range(1<<len(h)) if k.bit_count()==a and ah[k]==a)
        E=sum(1<<v for i in h for v in (C[i] if im>>i&1 else M[i])); D=0
        assert state_maximal(adj,E,D)
        assert 2*(len(g)-E.bit_count())==8*len(h)+12*(len(h)-a)
        check(h,g,C,M,E,D,a); states+=1
        if len(h)<=3:
            assert actual_maximal(g,set(bits(E)),set(),set(g)-set(bits(E))); direct+=1
        for k in range(2):
            E,D=greedy(adj,rng)
            shapes.add(check(h,g,C,M,E,D,a)); states+=1
    print(f'{len(hs)} input graphs; {states} maximal states; {direct} actual-vertex checks; {len(shapes)} risk profiles PASS')

if __name__=='__main__':main()
