#!/usr/bin/env python3
"""Exact tests of Italian equality, graph atlas and arbitrary partitions."""
import itertools as it
import random
from functools import lru_cache
import networkx as nx

@lru_cache(maxsize=None)
def italian_masks(adj):
    n=len(adj); best=n; allmask=(1<<n)-1
    for D in range(1<<n):
        cost=2*D.bit_count()
        if cost>=best: continue
        rem=allmask^D; S=rem
        while True:
            if cost+S.bit_count()<best:
                Z=rem^S
                if all(adj[v]&D or (adj[v]&S).bit_count()>=2
                       for v in range(n) if (Z>>v)&1):
                    best=cost+S.bit_count()
            if S==0:break
            S=(S-1)&rem
    return best

def italian(G):
    ns=list(G)
    return italian_masks(tuple(sum(1<<i for i,w in enumerate(ns)
                               if G.has_edge(v,w)) for v in ns))

def partition_complement(G,P):
    H=G.copy()
    for C in P:
        for u,v in it.combinations(C,2):
            if H.has_edge(u,v):H.remove_edge(u,v)
            else:H.add_edge(u,v)
    return H

def partitions(ns):
    if not ns:
        yield ();return
    u,*tail=ns
    for P in partitions(tail):
        yield ((u,),)+P
        for i,C in enumerate(P):
            yield P[:i]+((u,)+C,)+P[i+1:]

def local_type(H):
    n=len(H)
    if n==1:return (True,None)
    for side,X in enumerate((H,nx.complement(H))):
        if max(dict(X.degree()).values())<=1:
            iso=list(nx.isolates(X))
            return (True,(iso[0],side) if len(iso)==1 else None)
    return (n==4 and sorted(dict(H.degree()).values())==[1,1,2,2]
            and nx.is_connected(H),None)

def criterion(G,P):
    ty={}
    for i,C in enumerate(P):
        good,exc=local_type(G.subgraph(C))
        if not good:return False
        for v in C:
            ty[v]=(i,('singleton',) if len(C)==1 else
                   ('exceptional',exc[1]) if exc and v==exc[0] else None)
    cross_count={v:0 for v in G}
    for u,v in G.edges():
        a,ka=ty[u];b,kb=ty[v]
        if a==b:continue
        if ka is None or ka!=kb:return False
        cross_count[u]+=1;cross_count[v]+=1
        if max(cross_count[u],cross_count[v])>1:return False
    return True

def degree_classes(G):
    D={}
    for v,d in G.degree():D.setdefault(d,[]).append(v)
    return list(D.values())

def degree_criterion(G):
    for u,v in G.edges():
        if G.degree(u)!=G.degree(v):return False
    for C in degree_classes(G):
        m=len(C);d=G.degree(C[0])
        if d in (0,1,m-1):continue
        if m%2==0 and d==m-2:continue
        return False
    return True

def check(G,P):
    actual=italian(G)+italian(partition_complement(G,P))
    bound=len(G)+2*len(P)-sum(len(C)==1 for C in P)
    assert actual<=bound
    assert (actual==bound)==criterion(G,P), (G.edges(),P,actual,bound)
    return actual==bound

def main():
    loc=degree=partition=0;loc_eq=deg_eq=par_eq=0
    for G in nx.graph_atlas_g():
        if not G:continue
        G=nx.convert_node_labels_to_integers(G);n=len(G)
        loc_eq+=check(G,[tuple(G)]);loc+=1
        eq=check(G,degree_classes(G));assert eq==degree_criterion(G)
        deg_eq+=eq;degree+=1
        if n<=5:
            for P in partitions(list(G)):
                par_eq+=check(G,P);partition+=1
    print('atlas local',loc,'equalities',loc_eq)
    print('atlas degree',degree,'equalities',deg_eq)
    print('all small partitions',partition,'equalities',par_eq)
    rng=random.Random(550004);random_checks=0
    for n in range(6,10):
        for _ in range(50):
            G=nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(2**32))
            k=rng.randrange(1,n+1);P={}
            for v in G:P.setdefault(rng.randrange(k),[]).append(v)
            check(G,list(P.values()));random_checks+=1
            eq=check(G,degree_classes(G));assert eq==degree_criterion(G)
            random_checks+=1
    print('random checks',random_checks);print('PASS')
if __name__=='__main__':main()
