"""Supplementary exact tests for the D>=2^20 threshold/log theorem.
Tests scalar constants, laminar bad-side charges, improved chain packing,
and the stationary bridge identity on arbitrary (not only clique) components.
The theorem's infinite ranges are proved analytically, not by these tests.
"""
from fractions import Fraction as Q
from math import isqrt
import random
import networkx as nx
from nb_global_density36 import inv


def constants():
    D=2**20
    g=Q(5,1024)+(3+Q(16,7)*Q(113,10))*(Q(4,1024)+Q(16,D))+Q(218,D)
    h=Q(80,1024)+Q(108,D)
    assert g<Q(3,25) and h<Q(3,25)
    assert Q(21,100)+Q(31,40)<1
    assert Q(2,3)*Q(3,25)+Q(20,3*D)+Q(8,D)<Q(81,1000)
    assert Q(1,4)+Q(2,3)+Q(81,1000)<Q(998,1000)
    assert 1-Q(4,D*D)-Q(3,D)>Q(999,1000)
    assert (1-Q(4,D*D))/3-Q(462,D)-Q(4,3*D)>Q(1,4)
    print('Exact endpoint constants g,h:',g,h)


def check_cuts(H,T,b,D,M):
    q=len(H);k=sum(b);eps=Q(1,10*M)
    assert q>2*M and 4*M<=D and all(H.degree(v)+b[v]>=D for v in H)
    bad={v for v in H if b[v]>eps*D}
    data=[];T=T.copy()
    for i,j in list(T.edges()):
        T.remove_edge(i,j);U=set(nx.node_connected_component(T,i));T.add_edge(i,j)
        if len(U)>q-len(U):U=set(H)-U
        t=len(U);K=nx.cut_size(H,U);B=sum(b[v] for v in U)
        assert K>=2 and K+B>=t*(D+1-t)
        data.append((K,U,B))
    small=[(K,U,B) for K,U,B in data if len(U)<=M]
    for i,(_,U,_) in enumerate(small):
        for _,V,_ in small[i+1:]:assert not U&V or U<=V or V<=U
    light=[(K,U) for K,U,B in small if 4*B<=D*len(U) and bad&U]
    heavy=[U for K,U,B in small if 4*B>D*len(U)]
    hm=sum(Q(1,j) for j in range(1,M+1))
    assert all(2*K>=D*len(U) for K,U in light)
    assert sum(Q(1,K) for K,U in light)<=Q(2,D)*hm*len(bad)
    maximal=[U for U in heavy if not any(U<V for V in heavy)]
    assert sum(map(len,maximal))<=Q(4*k,D)
    assert len(heavy)<=sum(map(len,maximal))
    Q0=Q(2*q,M+1)+Q(16*q,D)
    xs={Q(D,3),Q(D*D,128)}|{K for K,U,B in data if 3*K>=D and 128*K<=D*D}
    pack=0
    for x in xs:
        if not Q(D,3)<=x<=Q(D*D,128):continue
        N=sum(K<=x and len(U)>M for K,U,B in data)
        assert N<=(1+Q(16,7)*x/D)*Q0+Q(2*k,D)
        pack+=1
    return len(light),len(heavy),pack


def all_ports(G,alpha,d):
    V=list(G);q=len(V);c={}
    for u,v in G.edges():c[u,v]=c[v,u]=1/(1-Q(1,d[u])-Q(1,d[v]))
    out={}
    for v in V:
        J=[u for u in V if u!=v]
        for mod in (0,1):
            def w(x,y):
                return 1/(1/c[x,y]+(Q(1,d[v]) if mod and v in (x,y) else 0))
            L=[[sum(w(x,h) for h in G[x]) if x==y else -w(x,y) if G.has_edge(x,y) else Q(0) for y in J] for x in J]
            f=[sum(row[j]*alpha[x] for j,x in enumerate(J)) for row in inv(L)] if J else []
            for i,x in enumerate(J):
                if G.has_edge(v,x):out[v,x,mod]=w(v,x)*f[i]
    return out


def stationary_bridge(G):
    d=dict(G.degree());N=sum(d.values());pi={v:Q(d[v],N) for v in G}
    assert min(d.values())>=3
    p=all_ports(G,pi,d)
    Delta=sum(p[v,u,0]*p[v,u,1] for v in G for u in G[v])-sum((1-pi[v])**2/d[v] for v in G)
    H=G.copy();br=list(nx.bridges(H));H.remove_edges_from(br)
    comps=list(nx.connected_components(H));T=nx.Graph();T.add_nodes_from(range(len(comps)))
    ci={v:i for i,C in enumerate(comps) for v in C};attach={}
    for u,v in br:T.add_edge(ci[u],ci[v]);attach[ci[u],ci[v]]=u;attach[ci[v],ci[u]]=v
    mass=[sum(pi[v] for v in C) for C in comps]
    W=sum(mass[i]*mass[j]*nx.shortest_path_length(T,i,j) for i in T for j in T)
    E=Q(0)
    for i,C in enumerate(comps):
        alpha={v:pi[v] for v in C}
        for j in list(T[i]):
            T.remove_edge(i,j);S=nx.node_connected_component(T,j);T.add_edge(i,j)
            alpha[attach[i,j]]+=sum(mass[h] for h in S)
        assert sum(alpha.values())==1
        h=H.subgraph(C);r=all_ports(h,alpha,d)
        for v in h:
            for u in h[v]:
                for mod in (0,1):assert r[v,u,mod]==p[v,u,mod]
        E+=1+sum(r[v,u,0]*r[v,u,1] for v in h for u in h[v])-sum(Q(1,d[v]) for v in C)
    assert Delta==E-1-W+Q(2*len(G)-1,N)
    return len(comps)


def main():
    constants();rng=random.Random(362020);L=Hn=P=trees=0
    graphs=[]
    for D in (64,96,128,192):
        q=D+1
        for G in (nx.complete_graph(q),nx.cycle_graph(q),nx.watts_strogatz_graph(q,8,Q(1,5),seed=rng.randrange(2**32))):
            graphs.append((D,G))
        G=nx.disjoint_union_all([nx.complete_graph(D//8+2) for _ in range(8)]);s=D//8+2
        for i in range(8):
            G.add_edge(i*s,((i+1)%8)*s);G.add_edge(i*s+1,((i+1)%8)*s+1)
        graphs.append((D,G))
    for D,G in graphs:
        if not nx.is_connected(G) or list(nx.bridges(G)):continue
        for trial in range(4):
            b={v:max(0,D-G.degree(v))+rng.choice((0,0,1,2,D//3,2*D)) for v in G}
            if nx.is_connected(G) and all(G.has_edge(i,i+1) for i in range(len(G)-1)):
                T=nx.path_graph(len(G))
            else:T=nx.bfs_tree(G,rng.choice(list(G))).to_undirected()
            for M in sorted({1,isqrt(D)//2,min(D//4,len(G)//3)}):
                l,h,p=check_cuts(G,T,b,D,M);L+=l;Hn+=h;P+=p;trees+=1
    # General bridge-free components include K4 minus an edge (diamond) and
    # arbitrary nonclique cubic cores. Attach cap trees to meet global degree 3.
    cases=[]
    for G in nx.graph_atlas_g():
        if not 3<=len(G)<=6 or not nx.is_connected(G) or list(nx.bridges(G)):continue
        if min(dict(G.degree()).values())<2:continue
        # Keep small exact solves: sample across different cores deterministically.
        if rng.randrange(7):continue
        G=G.copy();old=list(G)
        for v in old:
            for _ in range(max(0,3-G.degree(v))):
                t=len(G);G.add_edges_from((t+i,t+j) for i in range(4) for j in range(i+1,4));G.add_edge(v,t)
        cases.append(G)
    # One single bridgeless nonclique component, one multi-block core case.
    cases.extend((nx.complete_bipartite_graph(3,3),nx.circular_ladder_graph(4)))
    cc=sum(stationary_bridge(G) for G in cases)
    print('PASS',trees,'tree/budget cases;',L,'light bad sides;',Hn,'heavy sides;',P,'packing thresholds;',len(cases),'exact stationary graphs;',cc,'components')

if __name__=='__main__':main()
