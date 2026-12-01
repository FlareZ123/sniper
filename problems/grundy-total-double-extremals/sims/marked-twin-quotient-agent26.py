#!/usr/bin/env python3
"""Independent exact regression for double-Grundy classification and gap.
Requires Python 3 and NetworkX. Does not serve as proof.
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter
import networkx as nx
import random

def data(g):
    g=nx.convert_node_labels_to_integers(g)
    n=len(g)
    N=[sum(1<<j for j in g[i]) for i in range(n)]
    return g,N

def number(N,closed):
    M=[x|(1<<i if closed else 0) for i,x in enumerate(N)]
    @lru_cache(None)
    def go(s):
        return max([1+go(s|x) for x in M if x&~s]+[0])
    return go(0)

def independent_sets(N):
    for mask in range(1<<len(N)):
        if all(not (N[i]&mask) for i in range(len(N)) if mask>>i&1):
            yield mask

def peel(N,mask):
    while mask:
        for row in N:
            x=row&mask
            if x and x&(x-1)==0:
                mask^=x
                break
        else:
            break
    return mask

def twin_quotient(N):
    classes={}
    for i,x in enumerate(N):classes.setdefault(x|(1<<i),[]).append(i)
    groups=list(classes.values())
    Q=[sum(1<<j for j,B in enumerate(groups) if j!=i and N[A[0]]>>B[0]&1) for i,A in enumerate(groups)]
    M=sum(1<<i for i,A in enumerate(groups) if len(A)>1)
    return Q,M

def weighted(N,mark):
    @lru_cache(None)
    def go(s,used):
        best=0
        for i,x in enumerate(N):
            b=1<<i
            if used&b:continue
            if mark&b and not(s&b):
                best=max(best,2+go(s|x|b,used|b))
            elif x&~s:
                best=max(best,1+go(s|x,used|b))
        return best
    return go(0,0)

def test(g):
    g,N=data(g);n=len(N)
    t,c=number(N,False),number(N,True)
    inds=list(independent_sets(N));a=max(map(int.bit_count,inds))
    mu=max(i.bit_count() for i in inds if not peel(N,i))
    assert 2*mu<=t<=c+mu<=c+a<=2*c,(g,t,c,mu,a)
    assert (t==2*c)==(c==a==mu)
    Q,M=twin_quotient(N)
    assert number(Q,True)==c
    qinds=list(independent_sets(Q));qa=max(map(int.bit_count,qinds));assert qa==a
    cond=c==a and any(i.bit_count()==a and not peel(Q,i&~M) for i in qinds)
    assert cond==(t==2*c),(g,t,c,cond)
    if n and len(Q)==n:assert t<=2*c-2 or n==1,(g,t,c)
    assert weighted(Q,M)==t,(g,t,c,Q,M,weighted(Q,M))
    if c==2 and all(N):
        H=nx.complement(g)
        bc=[]
        for C in nx.connected_components(H):
            h=H.subgraph(C)
            if len(h)>1:
                assert nx.is_bipartite(h)
                X,Y=nx.bipartite.sets(h)
                assert h.number_of_edges()==len(X)*len(Y)
                bc.append(max(len(X),len(Y)))
        assert (t==4)==any(x>=2 for x in bc)
    return (t==2*c,len(Q)==n,2*c-t)

if __name__=='__main__':
    stats=Counter();total=0
    for g in nx.graph_atlas_g():
        if not len(g):continue
        stats[test(g)]+=1;total+=1
    print('atlas',total,'equality',sum(v for k,v in stats.items() if k[0]),'twin-free',sum(v for k,v in stats.items() if k[1]))
    rng=random.Random(26012026)
    for j in range(1000):
        n=rng.randrange(2,9);p=rng.random();g=nx.gnp_random_graph(n,p,seed=rng.randrange(2**32))
        classes=[];h=nx.Graph();offset=0
        for i in g:
            m=rng.randrange(1,3);A=list(range(offset,offset+m));offset+=m;classes.append(A);h.add_nodes_from(A);h.add_edges_from(combinations(A,2))
        for i,k in g.edges():h.add_edges_from((x,y) for x in classes[i] for y in classes[k])
        test(h)
    print('1000 seeded clique blow-ups: PASS')
