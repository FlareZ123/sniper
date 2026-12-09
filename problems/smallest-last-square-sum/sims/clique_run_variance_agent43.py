#!/usr/bin/env python3
"""Exact diagnostics for the clique-run variance identity (Python + NetworkX)."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import random
import networkx as nx


def subs(s):
    m=s
    while m:
        yield m
        m=(m-1)&s


def bits(s):
    while s:
        b=s&-s
        yield b.bit_length()-1
        s^=b


def check(G,stats):
    G=nx.convert_node_labels_to_integers(G)
    n=len(G); full=(1<<n)-1
    nb=[sum(1<<v for v in G[u]) for u in range(n)]
    edges=[0]*(full+1); clique=[True]+[False]*full
    for s in range(1,full+1):
        u=(s&-s).bit_length()-1; t=s^(1<<u)
        edges[s]=edges[t]+(nb[u]&t).bit_count()
        clique[s]=clique[t] and nb[u]&t==t

    @lru_cache(None)
    def loads(s):
        if not s: return (F(0),)*n
        m=edges[s]; p,q,W=m+1,1,0
        for w in subs(s):
            a,b=m-edges[s^w],w.bit_count()
            if a*q<p*b: p,q,W=a,b,w
            elif a*q==p*b: W|=w
        assert (m-edges[s^W])*q==p*W.bit_count()
        v=list(loads(s^W))
        for u in bits(W): v[u]=F(p,q)
        assert sum(v)==m
        return tuple(v)

    @lru_cache(None)
    def dp(s,greedy):
        if not s: return 0
        ds={u:(nb[u]&s).bit_count() for u in bits(s)}
        d=min(ds.values())
        if greedy: return d*d+max(dp(s^(1<<u),True) for u in ds if ds[u]==d)
        return min(ds[u]**2+dp(s^(1<<u),False) for u in ds)

    fourfree=not any(clique[s] and s.bit_count()==4 for s in subs(full))
    if n and fourfree and len(set(dict(G.degree()).values()))==1 and next(iter(dict(G.degree()).values()))%2:
        assert 3*dp(full,True)<=4*dp(full,False)
        stats['odd_regular_K4_free']+=1
    if n and not any(nx.triangles(G).values()):
        assert 3*dp(full,True)<=4*dp(full,False)
        stats['trianglefree']+=1
    if fourfree:
        stats['K4_free_global']+=1
        stats['K4_free_counterexamples']+=int(3*dp(full,True)>4*dp(full,False))
    # All connected induced masks through order 8; larger fixtures at full order.
    for s in range(1,full+1) if n<=8 else [full]:
        H=G.subgraph(list(bits(s)))
        if not nx.is_connected(H): continue
        deg={u:(nb[u]&s).bit_count() for u in bits(s)}
        d=min(deg.values()); x=F(d,2)
        low=sum(1<<u for u in deg if deg[u]==d)
        lam=loads(s); P=sum(z*z for z in lam)
        assert all(lam[u]>=x for u in deg)
        k4=not any(clique[w] and w.bit_count()==4 for w in subs(s))
        k5=not any(clique[w] and w.bit_count()==5 for w in subs(s))
        for K in subs(low):
            if not clique[K]: continue
            k=K.bit_count(); h=k-1; a=d-h; T=s^K
            if a<0 or any((nb[u]&T).bit_count()<a for u in bits(T)): continue
            q=k*a; C=sum(j*j for j in range(a,d+1)); mu=loads(T)
            assert all(lam[u]>=mu[u]>=F(a,2) for u in bits(T))
            y={u:max(F(0),d-2*mu[u]) for u in bits(T)}
            assert all(0<=z<=h for z in y.values())
            Y=sum(y.values()); gamma=q-Y
            assert gamma.denominator==1 and gamma>=0
            U=sum(1<<u for u in y if y[u])
            t={u:(nb[u]&K).bit_count() for u in bits(T)}
            e=sum((nb[u]&(T^U)).bit_count() for u in bits(U))
            assert gamma==sum(t[u] for u in bits(T^U))+sum(deg[u]-d for u in bits(U))+e
            theta=sum(z*(h-z) for z in y.values())
            E=sum((lam[u]-x)**2 for u in bits(K))+sum((lam[u]-x)**2-max(F(0),mu[u]-x)**2 for u in bits(T))
            delta=P-sum(z*z for z in mu)
            assert E>=0 and 4*delta==3*C-k*h//2+h*gamma+theta+4*E
            r={u:max(0,d-(nb[u]&T).bit_count()) for u in bits(T)}
            var=sum(abs(y[u]-y[v]) for u in bits(T) for v in bits(nb[u]&T) if u<v)
            assert sum(r.values())>=Y
            assert sum(z*z for z in r.values())-sum(z*z for z in y.values())>=2*var
            stats['runs']+=1
            if k<=3: assert 3*C-4*delta<=k
            if h*gamma+theta>=k*h//2: continue
            if k==2 and d>=3:
                assert gamma==0 and len(set(deg.values()))==1 and U==T
                if s.bit_count() in (2*d,2*d+1): stats['pair_dense']+=1
                else:
                    W=sum(1<<u for u in bits(T) if y[u]==1); rest=T^W
                    assert W.bit_count()==2*d-3 and d%2
                    assert sum(t[u] for u in bits(rest))==1 and all(not(nb[u]&rest) for u in bits(W))
                    stats['pair_bridge']+=1
            if k==3 and k4:
                assert gamma==0 and len(set(deg.values()))==1 and U==T
                B=nx.complement(H); parts=list(nx.connected_components(B))
                if len(parts)==3 and len(set(map(len,parts)))==1 and all(B.subgraph(w).number_of_edges()==len(w)*(len(w)-1)//2 for w in parts):
                    stats['triple_balanced_tripartite']+=1
                else:
                    assert d==5 and sorted(map(len,parts))==[3,5] and all(v==2 for _,v in B.degree())
                    stats['triple_C3_C5_complement']+=1
            if k==4 and k5 and 3*C-4*delta>k:
                assert gamma==0 and len(set(deg.values()))==1 and U==T and all(z==3 for z in y.values())
                B=nx.complement(H); parts=list(nx.connected_components(B))
                assert len(parts)==4 and len(set(map(len,parts)))==1
                assert all(B.subgraph(w).number_of_edges()==len(w)*(len(w)-1)//2 for w in parts)
                stats['quad_balanced_4partite']+=1
        stats['connected_masks']+=1
    stats['graphs']+=1


def regular_terminal_checks(stats):
    def crown(a,t):
        if t==0: return a*(2*a*a+1)//3
        if t==1: return 2*(a-1)**2+crown(a-1,0)
        return (a-1)**2+(a-2)**2+crown(a-1,t-2)
    for d in range(3,401):
        k=d//2
        assert 2*(d+1)*d*d-3*crown(d+1,d+1)==(2*k*(k-1) if d%2==0 else 2*(k*k-1))
        stats['crown']+=1
    @lru_cache(None)
    def V(a):
        if not any(a): return 0
        deg=[a[(i-1)%5]+a[(i+1)%5] for i in range(5)]
        m=min(deg[i] for i in range(5) if a[i])
        return m*m+max(V(tuple(a[j]-(i==j) for j in range(5))) for i in range(5) if a[i] and deg[i]==m)
    assert V((3,)*5)==173
    stats['C5_states']=V.cache_info().currsize
    for r in range(4,401):
        p=r+r%2
        while sum((F(3,8*(j+1)) for j in range(r+1,p)),F(0))<F(1,8):
            k=p//2; p+=2
        assert 7*k<=6*r and ((r-k)**2>=F(r,4) or r==5)
        stats['price_thresholds']+=1


def main():
    stats=Counter(); rng=random.Random(431958)
    for G in nx.graph_atlas_g():
        if len(G): check(G,stats)
    for n in (8,9,10):
        for _ in range(12):
            p=rng.choice((0.2,0.5,0.8)); G=nx.Graph(); G.add_nodes_from(range(n)); color=[rng.randrange(3) for _ in range(n)]
            for i in range(n):
                for j in range(i):
                    if color[i]!=color[j] and rng.random()<p: G.add_edge(i,j)
            check(G,stats)
        for _ in range(8): check(nx.gnp_random_graph(n,rng.choice((0.3,0.6)),seed=rng.randrange(2**32)),stats)
    for G in [nx.complement(nx.disjoint_union(nx.cycle_graph(3),nx.cycle_graph(5))),nx.complement(nx.disjoint_union_all([nx.cycle_graph(3)]*2+[nx.cycle_graph(5)])),nx.complete_multipartite_graph(3,3,3),nx.complete_multipartite_graph(2,2,2,2),nx.complete_multipartite_graph(3,3,3,3),nx.complete_bipartite_graph(4,4)]: check(G,stats)
    A=nx.complete_graph(4); A.remove_edge(0,1); A.add_edges_from([(0,4),(1,4)])
    G=nx.disjoint_union(A,A); G.add_edge(4,9); check(G,stats)
    regular_terminal_checks(stats)
    print('PASS',dict(sorted(stats.items())))

if __name__=='__main__': main()
