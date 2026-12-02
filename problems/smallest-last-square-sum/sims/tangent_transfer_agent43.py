#!/usr/bin/env python3
"""Exact diagnostics for integer tangent defects and odd-regular K5-free transfer."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import random
import networkx as nx
from clique_run_variance_agent43 import bits, subs


def tangent(x):
    j=(2*x+F(1,2))//1
    return j*x-F(j*j,4)


def psi(y,h):
    return max(2*j*y-j*j for j in range(h+1))


def pay_check(n,d,kind,L,stats,maxdeg):
    for r in range(max(3,maxdeg)|1, max(3,3*d+5)|1, 2):
        if kind=='regular': di=n*d; out=0; delta=d
        elif kind=='excess': di=n*d+1; out=0; delta=d
        elif kind=='bridge': di=n*d-1; out=1; delta=d-1
        else: raise AssertionError(kind)
        incoming=r*n-di-out
        assert incoming>=0
        extra=max(0,(2*delta-r)**2-1) if 2*delta-r>=1 else 0
        assert L+F(out,r-1)<=n+F(incoming,r-1)+extra,(n,d,r,kind,L)
        stats['transfer_checks']+=1


def check(G,stats):
    G=nx.convert_node_labels_to_integers(G)
    n=len(G); full=(1<<n)-1
    nb=[sum(1<<v for v in G[u]) for u in range(n)]
    edges=[0]*(full+1); clique=[True]+[False]*full; k5free=[True]*(full+1)
    for s in range(1,full+1):
        u=(s&-s).bit_length()-1; t=s^(1<<u)
        edges[s]=edges[t]+(nb[u]&t).bit_count()
        clique[s]=clique[t] and nb[u]&t==t
        k5free[s]=not (clique[s] and s.bit_count()==5)
        if k5free[s] and s.bit_count()>5:
            k5free[s]=all(k5free[s^(1<<v)] for v in bits(s))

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
    def potential(s): return sum(tangent(x) for x in loads(s))

    @lru_cache(None)
    def dp(s,greedy):
        if not s: return 0
        ds={u:(nb[u]&s).bit_count() for u in bits(s)}
        d=min(ds.values())
        if greedy: return d*d+max(dp(s^(1<<u),True) for u in ds if ds[u]==d)
        return min(ds[u]**2+dp(s^(1<<u),False) for u in ds)

    if k5free[full] and len(set(dict(G.degree()).values()))==1:
        r=next(iter(dict(G.degree()).values()))
        if r%2:
            assert 3*dp(full,True)<=4*dp(full,False)
            stats['odd_regular_global']+=1
            if max(map(len,nx.find_cliques(G)))==4:
                stats['odd_regular_with_K4']+=1
    for s in range(1,full+1) if n<=8 else [full]:
        if not k5free[s]: continue
        H=G.subgraph(list(bits(s)))
        if not nx.is_connected(H): continue
        deg={u:(nb[u]&s).bit_count() for u in bits(s)}
        d=min(deg.values()); low=sum(1<<u for u in deg if deg[u]==d)
        for K in subs(low):
            if not clique[K]: continue
            k=K.bit_count(); h=k-1; a=d-h; T=s^K
            if a<0 or any((nb[u]&T).bit_count()<a for u in bits(T)): continue
            assert k<=4
            C=sum(j*j for j in range(a,d+1)); q=k*a
            y={u:max(F(0),d-2*loads(T)[u]) for u in bits(T)}
            assert all(0<=v<=h for v in y.values())
            Y=sum(y.values()); gamma=q-Y
            B=sum(h*v-psi(v,h) for v in y.values())
            assert gamma>=0 and gamma.denominator==1 and B.denominator==1
            L0=3*C-4*(potential(s)-potential(T))
            Lbound=k*h//2-h*gamma-B
            assert L0<=Lbound<=F(3*k,2)
            stats['run_checks']+=1
            if Lbound<=0: continue
            assert k>=2
            W=sum(1<<u for u in y if y[u]==h)
            kind='regular'; Z=s; Q=T
            if k==2:
                assert gamma==0 and s.bit_count()==2*d and len(set(deg.values()))==1
                stats['pair_regular']+=1
            elif k==3:
                if len(set(deg.values()))==1 and s.bit_count()<=2*d:
                    stats['triple_regular']+=1
                elif s.bit_count()==(3*d-1)//2 and sorted(deg.values())==[d]*(s.bit_count()-1)+[d+1]:
                    kind='excess'
                    assert d>=5 and d%2
                    stats['triple_excess']+=1
                else:
                    kind='bridge'; Z=K|W; Q=W; R=s^Z
                    assert d>=5 and d%2 and Z.bit_count()==(3*d-1)//2
                    assert W and R and all(not(nb[u]&R) for u in bits(W))
                    assert sum((nb[u]&R).bit_count() for u in bits(Z))==1
                    assert sorted((nb[u]&Z).bit_count() for u in bits(Z))==[d-1]+[d]*(Z.bit_count()-1)
                    stats['triple_bridge']+=1
            else:
                assert gamma==0 and len(set(deg.values()))==1 and s.bit_count()<=2*d
                stats['quad_regular']+=1
            m=Z.bit_count()
            assert m<=2*d
            L=3*(C+dp(Q,True))-4*(potential(s)-potential(s^Z))
            Lcap=F(3*m,2)-(F(3,2) if kind!='regular' else 0)
            assert L<=Lcap
            pay_check(m,d,kind,Lcap,stats,max(deg.values()))
        stats['connected_K5_free_masks']+=1
    stats['graphs']+=1


def main():
    stats=Counter(); rng=random.Random(43491958)
    for G in nx.graph_atlas_g():
        if len(G): check(G,stats)
    for n in (8,9,10):
        for _ in range(10):
            p=rng.choice((0.3,0.6,0.9)); G=nx.Graph(); G.add_nodes_from(range(n)); color=[rng.randrange(4) for _ in range(n)]
            for i in range(n):
                for j in range(i):
                    if color[i]!=color[j] and rng.random()<p: G.add_edge(i,j)
            check(G,stats)
    for n in (8,10,12,14):
        for r in range(3,min(n,8),2):
            for _ in range(5): check(nx.random_regular_graph(r,n,seed=rng.randrange(2**32)),stats)
    for G in [nx.complete_multipartite_graph(3,3,3,3), nx.complete_multipartite_graph(2,2,2,2), nx.complement(nx.disjoint_union_all([nx.cycle_graph(3)]*2+[nx.cycle_graph(5)])), nx.complement(nx.disjoint_union_all([nx.path_graph(2)]*3+[nx.empty_graph(1)]))]: check(G,stats)
    B=nx.complete_graph(7); B.remove_edges_from([(0,3),(0,4),(1,5),(2,6)])
    G=nx.disjoint_union(B,nx.complete_multipartite_graph(3,3,3)); G.add_edge(0,7)
    check(G,stats)
    for d in range(1,501):
        for m in {d+1,2*d}:
            pay_check(m,d,'regular',F(3*m,2),stats,d)
        if d>=5 and d%2:
            m=(3*d-1)//2
            pay_check(m,d,'excess',F(3*m,2)-F(3,2),stats,d+1)
            pay_check(m,d,'bridge',F(3*m,2)-F(3,2),stats,d)
    print('PASS',dict(sorted(stats.items())))

if __name__=='__main__': main()
