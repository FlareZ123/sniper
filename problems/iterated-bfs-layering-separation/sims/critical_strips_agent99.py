"""Finite diagnostics for the critical strip and nonbacktracking transfer theorem."""
from collections import Counter
from math import exp, log, sqrt
import itertools
import random
import networkx as nx
import numpy as np
import scipy.sparse as sp
from scipy.sparse.linalg import eigs
from forest_span_agent99 import tree_from_degrees, assert_forest, random_lift


def choose_component(G, layer):
    assert min(dict(G.degree()).values()) >= 2
    def score(V):
        d = [G.degree(v) for v in V]
        return sum(x*log(x-1) for x in d)/sum(d)
    C = max(nx.connected_components(G), key=score)
    return G.subgraph(C).copy(), {v: layer[v] for v in C}


def square_strip(n, h):
    """h+1 layers, adjacent-pair alternating paths. Almost 4-regular."""
    assert n >= 2 and h >= 3
    G=nx.Graph(); layer={i*n+j:i for i in range(h+1) for j in range(n)}
    G.add_nodes_from(layer)
    for i in range(h):
        path=list(itertools.chain.from_iterable((i*n+j,(i+1)*n+j) for j in range(n)))
        nx.add_path(G,path)
    G.remove_nodes_from([v for v in G if G.degree(v)==1])
    layer={v:layer[v] for v in G}
    assert min(dict(G.degree()).values())>=2 and max(dict(G.degree()).values())<=4
    assert nx.is_connected(G)
    assert_forest(G,layer,2)
    return G,layer


def three_six_strip(t,h):
    """h+1 alternating layers, B endpoints. h even, B size t, A 2t."""
    assert t>=2 and h>=2 and h%2==0
    G=nx.Graph(); layer={}; levels=[]; k=0
    for i in range(h+1):
        m=t if i%2==0 else 2*t
        V=list(range(k,k+m)); levels.append(V); k+=m
        layer.update(dict.fromkeys(V,i))
    left=[]; right=[]
    for i,V in enumerate(levels):
        if i%2==0:
            ds={v:3-int(j==0) for j,v in enumerate(V)}
            left.append(ds); right.append(ds.copy())
        else:
            left.append({v:1+int(j<t-1) for j,v in enumerate(V)})
            right.append({v:1+int(t-1<=j<2*t-2) for j,v in enumerate(V)})
    for i in range(h): G.add_edges_from(tree_from_degrees(right[i],left[i+1]))
    assert set(G)==set(layer) and nx.is_connected(G)
    assert all(2<=G.degree(v)<=(6 if layer[v]%2==0 else 3) for v in G)
    assert_forest(G,layer,2)
    return G,layer


def cubic_strip(t,h):
    """Adjacent pairs consist of t P4s; remove a central edge in interior pairs."""
    assert t>=2 and h>=3
    n=2*t; G=nx.Graph(); layer={i*n+j:i for i in range(h+1) for j in range(n)}
    G.add_nodes_from(layer)
    for i in range(h):
        for j in range(t):
            a=i*n+(2*j+1); b=i*n+(2*j+2)%n
            c=(i+1)*n+2*j; d=c+1
            # b,d central degree-2 vertices; a,c leaves in this pair.
            G.add_edges_from([(a,d),(b,c),(b,d)])
        if 1<=i<h-1:
            G.remove_edge(i*n+2,(i+1)*n+1)
    leaves=[v for v in G if G.degree(v)==1]
    assert all(layer[v] in (0,h) for v in leaves)
    G.remove_nodes_from(leaves); layer={v:layer[v] for v in G}
    assert all(2<=G.degree(v)<=3 for v in G)
    assert_forest(G,layer,3)
    return choose_component(G,layer)


def five_two_strip(n,h):
    """Projection: long-pair paths at separation 2 and adjacent perfect matchings."""
    assert n>=2 and h>=3 and h%2==1
    P=nx.Graph(); levels={i*n+j:i for i in range(h+1) for j in range(n)}
    P.add_nodes_from(levels)
    for i in range(h-1):
        path=list(itertools.chain.from_iterable((i*n+j,(i+2)*n+j) for j in range(n)))
        nx.add_path(P,path)
    for i in range(0,h,2):
        P.add_edges_from((i*n+j,(i+1)*n+j) for j in range(n))
    G=nx.Graph(); layer=dict(levels); k=len(P)
    for u,v in P.edges:
        G.add_edges_from([(u,k),(k,v)])
        layer[k]=(levels[u]+levels[v])//2
        k+=1
    assert nx.is_connected(G)
    assert all(2<=G.degree(v)<=(5 if v in P else 2) for v in G)
    assert_forest(G,layer,3)
    return G,layer


def entropy_bound(G):
    d=list(dict(G.degree()).values())
    return exp(sum(x*log(x-1) for x in d)/sum(d))


def nb_matrix(G):
    A=[(u,v) for u,v in G.edges]+[(v,u) for u,v in G.edges]
    pos={e:i for i,e in enumerate(A)}
    rows=[]; cols=[]
    for i,(u,v) in enumerate(A):
        for w in G[v]:
            if w!=u: rows.append(i); cols.append(pos[v,w])
    M=sp.csr_matrix((np.ones(len(rows)),(rows,cols)),shape=(len(A),len(A)))
    return A,M


def positive_weights(G):
    A,M=nb_matrix(G)
    # The matrix is irreducible but may be periodic, so request largest real part.
    val,vec=eigs(M,k=1,which='LR',tol=1e-10,maxiter=30000)
    lam=val[0].real; assert abs(val[0].imag)<1e-8
    w=np.abs(vec[:,0].real); w/=w.min()
    assert np.max(np.abs(M@w-lam*w))<1e-5*max(w)
    assert lam+1e-7>=entropy_bound(G)
    return lam,dict(zip(A,w))


def weighted_density(G,layer,m,rng):
    """Integer coarea inequalities (arbitrary, including flat, layer edges)."""
    color=nx.bipartite.color(G)
    z={v:rng.randrange(0,20) for v in G}
    A=sum(z[v] for v in G if color[v]==0); B=sum(z[v] for v in G if color[v]==1)
    E=sum(min(z[u],z[v]) for u,v in G.edges)
    F=sum(min(z[u],z[v]) for u,v in G.edges if layer[u]==layer[v])
    assert (m-1)*E+F<=m*(A+B)
    if m%2:
        r=(m-1)//2
        assert r*(E-F)<=(r+1)*A+r*B and r*(E-F)<=r*A+(r+1)*B
    if m==3:
        assert 3*E<=5*A+4*B and 3*E<=4*A+5*B
    return 1


def entropy_diagnostics(G,lam,w):
    arcs=list(w); Z=sum(w[u,v]*w[v,u] for u,v in arcs)
    pi={(u,v):w[u,v]*w[v,u]/Z for u,v in arcs}
    mass={v:sum(pi[v,u] for u in G[v]) for v in G}
    z={v:mass[v]/G.degree(v) for v in G}
    H=K=TV=0.0
    for u,v in arcs:
        ps=[w[v,t]/(lam*w[u,v]) for t in G[v] if t!=u]
        assert abs(sum(ps)-1)<1e-5
        H-=pi[u,v]*sum(p*log(p) for p in ps)
        K+=pi[u,v]*sum(p*log(p*len(ps)) for p in ps)
        TV+=pi[u,v]*sum(abs(p-1/len(ps)) for p in ps)
    L1=sum(abs(pi[u,v]-z[u]) for u,v in arcs)
    assert abs(H-log(lam))<1e-5
    assert abs(K+H-sum(mass[v]*log(G.degree(v)-1) for v in G))<1e-5
    assert L1<=TV+1e-5 and TV<=sqrt(max(0,2*K))+1e-5
    Ez=sum(min(z[u],z[v]) for u,v in G.edges)
    assert Ez>=0.5-0.5*L1-1e-5
    return 1


def weighted_growth(G,base,n,root,lam,w):
    """Check exact weighted BFS tree inequality on a lift with chosen PF weights."""
    D=nx.single_source_shortest_path_length(G,root)
    P={v:u for u,v in nx.bfs_edges(G,root)}
    checks=0
    for r in range(1,max(D.values())+1):
        B={v for v in D if D[v]<=r}; prev={v for v in B if D[v]<r}
        S=sum(w[P[v]//n,v//n] for v in B if v!=root)
        T=sum(w[P[v]//n,v//n] for v in prev if v!=root)
        # Each non-tree edge can contribute two successor weights.
        surplus=G.subgraph(B).number_of_edges()-len(B)+1
        assert lam*T <= S+2*max(w.values())*surplus+1e-6*max(1,S)
        checks+=1
    return checks


def main():
    rng=random.Random(9920261208); strips=0; lifts=0; inequalities=0; coarea=0; entropy=0
    for fun,m,limit in [(square_strip,2,3),(three_six_strip,2,sqrt(10)),(cubic_strip,3,2),(five_two_strip,3,2)]:
        for t,h in [(2,4),(3,6),(6,12),(12,24),(24,48),(48,96)]:
            G,l=fun(t,h+1 if fun is five_two_strip else h); strips+=1
            # Relabel contiguously for lift projection.
            mp={v:i for i,v in enumerate(G)}; G=nx.relabel_nodes(G,mp); l={mp[v]:x for v,x in l.items()}
            bound=entropy_bound(G)
            for _ in range(10): coarea+=weighted_density(G,l,m,rng)
            if t<=12 and not (fun is five_two_strip and t==12):
                lam,w=positive_weights(G)
                entropy+=entropy_diagnostics(G,lam,w)
                for n in (1,2,5):
                    J,layer=random_lift(G,l,n,rng); assert_forest(J,layer,m); lifts+=1
                    for _ in range(3): coarea+=weighted_density(J,layer,m,rng)
                    for x in rng.sample(list(J),min(4,len(J))):
                        inequalities+=weighted_growth(J,G,n,x,lam,w)
            else: lam=float('nan')
            print(fun.__name__,t,h,len(G),'entropy',round(bound,6),'lambda',round(lam,6),'target',round(limit,6),flush=True)
    print('PASS',strips,'critical strips,',lifts,'lifts,',inequalities,'weighted BFS inequalities,',coarea,'integer coarea checks,',entropy,'PF entropy checks')

if __name__=='__main__': main()
