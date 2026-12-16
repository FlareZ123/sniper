"""Exact regression of two-proxy transport and symmetric ear stretching.
Python 3 + NetworkX; no floating-point or optimization oracle.
"""
from collections import Counter
from itertools import combinations
import argparse
import random
import networkx as nx


def distances(g):
    return dict(nx.all_pairs_shortest_path_length(g))


def drs(d, marks):
    s = tuple(marks)
    if not s:
        return len(d) <= 1
    return len({tuple(d[x][r]-d[x][s[0]] for r in s[1:]) for x in d}) == len(d)


def ear(g, u, v, length):
    G = g.copy()
    p = [u] + list(range(len(g),len(g)+length-1)) + [v]
    nx.add_path(G,p)
    return G,p


def subsets(v):
    v = tuple(v)
    for i in range(len(v)+1):
        yield from map(set,combinations(v,i))


def check_proxies(nmax):
    out = Counter()
    for H in nx.graph_atlas_g():
        if not 3 <= len(H) <= nmax or not nx.is_biconnected(H):
            continue
        d = distances(H)
        for u,v in combinations(H,2):
            D = d[u][v]
            old = [s|{u,v} for s in subsets(set(H)-{u,v}) if s and drs(d,s|{u,v})]
            for L in range(D+2,D+7):
                G,P = ear(H,u,v,L)
                dd = distances(G)
                A = (L-D)//2
                for a in range(1,A+1):
                    for b in range(1,A+1):
                        if 2*(a+b)<=L-D:
                            continue
                        for s in old:
                            assert drs(dd,(s-{u,v})|{P[a],P[L-b]}),(list(H.edges),u,v,L,a,b,s)
                            out['proxy'] += 1
        out['graphs'] += 1
    return out


def check_stretch(nmax):
    out = Counter()
    for H in nx.graph_atlas_g():
        if not 2 <= len(H) <= nmax or not nx.is_connected(H):
            continue
        d = distances(H)
        for u,v in combinations(H,2):
            D = d[u][v]
            for L in range(max(2,D),D+5):
                G,P = ear(H,u,v,L)
                dd = distances(G)
                larger = [(t, *ear(H,u,v,L+2*t)) for t in (1,2,3)]
                larger = [(t, PP,distances(GG)) for t,GG,PP in larger]
                for K in subsets(range(L+1)):
                    if not K:
                        continue
                    moved = {P[k] for k in K}
                    for R in subsets(set(H)-moved):
                        if not R or not drs(dd,R|moved):
                            continue
                        for t,PP,ddd in larger:
                            assert drs(ddd,R|{PP[k+t] for k in K}),(list(H.edges),u,v,L,t,R,K)
                            out['stretch'] += 1
                            out['one_moved'] += len(K)==1
                            out['endpoint_moved'] += 0 in K or L in K
                            out['noncentral_moved'] += any(2*k<L-D or 2*k>L+D for k in K)
        out['graphs'] += 1
    return out


def check_random(samples, seed):
    rng=random.Random(seed)
    out=Counter()
    for _ in range(samples):
        n=rng.randrange(2,16)
        H=nx.random_labeled_tree(n,seed=rng.randrange(1<<32))
        H.add_edges_from((u,v) for u,v in combinations(H,2) if rng.random()<0.18)
        u,v=rng.sample(list(H),2)
        D=nx.shortest_path_length(H,u,v)
        L=max(2,D)+rng.randrange(12)
        t=rng.randrange(1,10)
        G,P=ear(H,u,v,L)
        GG,PP=ear(H,u,v,L+2*t)
        dd,ddd=distances(G),distances(GG)
        S=set(G)
        order=list(S);rng.shuffle(order)
        for v in order:
            if drs(dd,S-{v}):S.remove(v)
        K={i for i in range(1,L) if P[i] in S}
        for k in (0,L):
            if P[k] in S and rng.random()<0.5:K.add(k)
        R=S-{P[k] for k in K}
        if R and K:
            assert R<=set(H)
            assert drs(ddd,R|{PP[k+t] for k in K}),(list(H.edges),u,v,L,t,R,K)
            out['random_stretch']+=1
            out['random_one_moved']+=len(K)==1
    return out


def obstruction():
    H=nx.Graph([(0,1),(0,5),(1,2),(1,6),(2,3),(2,4),(3,4),(4,5),(5,6)])
    G,P=ear(H,1,4,3)
    d=distances(G)
    assert drs(distances(H),{0,1,4})
    assert all(not drs(d,{0,7,8,r}) for r in G)
    print('central exchange obstruction verified on 9 vertices')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--proxy-max',type=int,default=6)
    p.add_argument('--stretch-max',type=int,default=5)
    p.add_argument('--random',type=int,default=2000)
    p.add_argument('--seed',type=int,default=221214)
    a=p.parse_args()
    print('proxy:',dict(check_proxies(a.proxy_max)),flush=True)
    print('stretch:',dict(check_stretch(a.stretch_max)),flush=True)
    print('random:',dict(check_random(a.random,a.seed)),flush=True)
    obstruction()
