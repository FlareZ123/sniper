import itertools as it
import math
import random
from fractions import Fraction
import networkx as nx


def null_basis(rows, n):
    rows = list(rows)
    pivots = []
    for c in range(n):
        idx = next((i for i in range(len(pivots), len(rows)) if rows[i] >> c & 1), None)
        if idx is None:
            continue
        j = len(pivots)
        rows[j], rows[idx] = rows[idx], rows[j]
        for i in range(len(rows)):
            if i != j and rows[i] >> c & 1:
                rows[i] ^= rows[j]
        pivots.append(c)
    return [(1 << c) | sum(((rows[j] >> c) & 1) << p for j, p in enumerate(pivots))
            for c in range(n) if c not in pivots]


def cut_data(G, S, p):
    S = set(S)
    comps = list(nx.connected_components(G.subgraph(S))) + list(nx.connected_components(G.subgraph(set(G)-S)))
    mp = {v: i for i, C in enumerate(comps) for v in C}
    cut = [(u, v) for u, v in G.edges if (u in S) != (v in S)]
    n, m = len(comps), len(cut)
    D = [0]*n
    for e, (u, v) in enumerate(cut):
        D[mp[u]] ^= 1 << e
        D[mp[v]] ^= 1 << e
    L = [sum(((x & y).bit_count() & 1) << j for j, y in enumerate(D)) for x in D]
    ker = null_basis(L, n)
    rank = m-2*n+2+n-len(ker)
    assert rank >= 0 and rank % 2 == 0
    if not nx.is_bipartite(G.subgraph(S)):
        return rank, True, None
    col = nx.bipartite.color(G.subgraph(S))
    A = {v for v in S if col[v] == 1}
    flag = sum(1 << e for e, (u, v) in enumerate(cut) if u in A or v in A)
    bpar = sum((sum(p[v] for v in C)%2) << i for i,C in enumerate(comps))
    P = sum(p[v] for v in S)%2
    C = (sum(G.degree(v)-(G.degree(v)+2*p[v])%4 for v in S)+2*P)//4
    const = (C+sum(p[v] for v in A))%2
    zero = False
    for a in ker:
        b = 0
        for i,d in enumerate(D):
            if a >> i & 1:
                b ^= d
        assert b.bit_count()%2 == 0
        delta = (b.bit_count()//2+(a&bpar).bit_count()+(b&flag).bit_count())%2
        zero |= bool(delta)
    return rank, zero, (D, bpar, flag, P, const, m, n)


def cut_sum(data):
    D, bpar, flag, P, const, m, n = data
    result = 0
    for x in range(1<<m):
        if any(((d&x).bit_count()%2) != ((bpar>>i)&1) for i,d in enumerate(D)):
            continue
        exponent = const+(x.bit_count()-P)//2+(x&flag).bit_count()
        result += (-1)**(exponent%2)
    return Fraction(result, 1<<(m-n+1))


def literal(G,p,S):
    E=list(G.edges)
    result=0
    for x in range(1<<len(E)):
        r=dict.fromkeys(G,0)
        for i,(u,v) in enumerate(E):
            if x>>i&1:
                r[u]+=1; r[v]+=1
        if any(r[v]%2!=p[v] for v in G):
            continue
        result+=(-1)**(sum((G.degree(v)+2*r[v])//4 for v in S)%2)
    return Fraction(result,1<<(len(E)-len(G)+1))


def check():
    rng=random.Random(851207)
    checked=odd=zero=0
    for G in nx.graph_atlas_g():
        if not 2<=len(G)<=6 or not nx.is_connected(G) or G.number_of_edges()>11:
            continue
        for _ in range(4):
            p={v:rng.randrange(2) for v in G}; p[0]^=sum(p.values())%2
            S={v for v in G if rng.randrange(2)}
            R,z,data=cut_data(G,S,p)
            actual=literal(G,p,S)
            assert (actual==0)==z, (G.edges,S,p,R,z,actual)
            if data is not None:
                assert actual==cut_sum(data)
            else:
                odd+=1
            assert not actual or abs(actual)==Fraction(1,1<<(R//2))
            checked+=1; zero+=z
    print('PASS literal cut characters',checked,'zero',zero,'odd internal',odd)


def star_candidates(G):
    H=nx.Graph(); H.add_nodes_from(G); H.add_edges_from((u,v) for u,v in G.edges if (G.degree(u)-G.degree(v))%2==0)
    if not nx.is_bipartite(H) or any(len(C)%2 for C in nx.connected_components(H)):
        return
    c=nx.bipartite.color(H)
    if sum(c.values())%2 or sum(d//2 for _,d in G.degree)%2==0:
        return
    for v in G:
        N=list(H[v]); k=len(N)
        if not 2<=k<=9 or G.degree(v)%2:
            continue
        col=c.copy()
        if col[v]:
            for u in nx.node_connected_component(H,v): col[u]^=1
        p={u:(col[u]+G.degree(u)//2+(u==v))%2 for u in G}
        old=new=Fraction(0); killed=[]
        for t in range(1,k+1):
            for T in it.combinations(N,t):
                S=set(T)|({v} if t%2 else set())
                R,z,_=cut_data(G,S,p)
                w=Fraction(1,1<<(R//2)); old+=w
                if not z: new+=w
                else: killed.append((T,R))
        if old>=1 and new<1:
            yield v,N,old,new,killed


def rank2(rows, n):
    return n-len(null_basis(rows,n))


def bordered_rank(G,S,orientation):
    S=set(S)
    comps=list(nx.connected_components(G.subgraph(S)))+list(nx.connected_components(G.subgraph(set(G)-S)))
    mp={v:i for i,C in enumerate(comps) for v in C}
    cut=[(u,v) for u,v in G.edges if (u in S)!=(v in S)]
    n,m,c=len(comps),len(cut),len(orientation)
    D=[0]*n
    for e,(u,v) in enumerate(cut):
        D[mp[u]]^=1<<e;D[mp[v]]^=1<<e
    M=[sum((len(C&J)%2)<<j for j,J in enumerate(orientation)) for C in comps]
    L=[sum(((x&y).bit_count()%2)<<j for j,y in enumerate(D)) for x in D]
    B=[l|(r<<n) for l,r in zip(L,M)]+[sum(((r>>j)&1)<<i for i,r in enumerate(M)) for j in range(c)]
    R=m-2*n+2+rank2(B,n+c)
    assert R>=0 and R%2==0
    return R



def actual_mixed_rank(G, S, O):
    E=list(G.edges); m=len(E); c=len(O)
    D=[sum(1<<i for i,e in enumerate(E) if u in e) for u in G]
    equations=[d|sum((u in J)<<(m+j) for j,J in enumerate(O)) for u,d in zip(G,D)]
    basis=[v&((1<<m)-1) for v in null_basis(equations,m+c)]
    assert rank2(basis,m)==len(basis) # component indicators independent
    cut=sum(1<<i for i,(u,v) in enumerate(E) if (u in S)!=(v in S))
    def polar(x,y):
        return ((x&y&cut).bit_count()+sum(((x&d).bit_count()%2)*((y&d).bit_count()%2) for u,d in zip(G,D) if u in S))%2
    rows=[sum(polar(x,y)<<j for j,y in enumerate(basis)) for x in basis]
    return rank2(rows,len(basis))


def mixed_check():
    rng=random.Random(851208); count=gain=0
    for G in nx.graph_atlas_g():
        if not 2<=len(G)<=7 or not nx.is_connected(G):continue
        H=nx.Graph();H.add_nodes_from(G);H.add_edges_from((u,v) for u,v in G.edges if G.degree(u)%2==G.degree(v)%2)
        O=[C for C in nx.connected_components(H) if len(C)%2==0]
        if not O:continue
        for _ in range(3):
            S=set()
            for u,v in H.edges:
                if rng.randrange(2): S.symmetric_difference_update([u,v])
            R=bordered_rank(G,S,O)
            assert actual_mixed_rank(G,S,O)==R
            old=cut_data(G,S,dict.fromkeys(G,0))[0]
            assert R>=old
            count+=1;gain+=R>old
    print('PASS bordered polar ranks',count,'strict gains',gain)


def examples():
    G=nx.Graph([(0,1),(0,6),(1,3),(1,6),(1,9),(2,5),(2,6),(2,8),(3,4),(3,9),(4,5),(4,9),(5,7),(7,9)])
    v,N,old,new,killed=next(r for r in star_candidates(G) if r[0]==1)
    assert old==Fraction(5,4) and new==Fraction(3,4) and killed==[((0,9),2)]
    G2=nx.Graph([(0,1),(0,2),(1,3),(2,3),(1,4),(2,5),(1,6),(2,7),(0,4),(0,5),(3,6),(3,7),(4,5),(6,7),(4,8),(4,9)])
    O=[{0,1,2,3},{4,5,8,9},{6,7}]
    assert sum(d//2 for _,d in G2.degree)==13
    assert [bordered_rank(G2,S,O) for S in [{0,1},{0,2},{1,2}]]==[4,4,4]
    assert [cut_data(G2,S,dict.fromkeys(G2,0))[0] for S in [{0,1},{0,2},{1,2}]]==[4,4,2]
    # A direct label witness in each nominated one-defect architecture.
    for graph,center in [(G,1),(G2,0)]:
        H=nx.Graph();H.add_nodes_from(graph);H.add_edges_from((u,v) for u,v in graph.edges if graph.degree(u)%2==graph.degree(v)%2)
        assert nx.is_bipartite(H) and all(len(C)%2==0 for C in nx.connected_components(H))
        assert sum(nx.bipartite.color(H).values())%2==0 and sum(d//2 for _,d in graph.degree)%2==1
        E=list(graph.edges)
        for x in range(1<<len(E)):
            r=dict.fromkeys(graph,0)
            for i,(u,v) in enumerate(E):
                if x>>i&1:r[u]+=1;r[v]+=1
            w={v:(graph.degree(v)+2*r[v])%8 for v in graph}
            if any(w[u]==w[v] for u,v in E):continue
            defects={frozenset((u,v)) for u,v in H.edges if w[u]%4==w[v]%4}
            if defects=={frozenset((center,v)) for v in H[center]}:
                print('literal star witness',len(graph),len(E),center,hex(x));break
        else:raise AssertionError('no nominated witness')
    print('PASS strict bounds: signed 5/4 -> 3/4; bordered 1 -> 3/4')

if __name__=='__main__':
    check();mixed_check();examples()
