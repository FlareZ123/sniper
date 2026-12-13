"""Literal checks of conditional root-block ranks and bipartition moment bounds."""
from fractions import Fraction as F
from itertools import product
from collections import Counter, defaultdict
import random
import networkx as nx


def rank_count(G, A, B, h):
    p = {b:b for b in B}
    def find(v):
        while p[v] != v:
            p[v] = p[p[v]]
            v = p[v]
        return v
    for a in A:
        group = {}
        for b in G[a]:
            key = h[b] % 4
            if key in group:
                p[find(b)] = find(group[key])
            else:
                group[key] = b
    return len({find(b) for b in B}) - 1


def bernoulli_profile(degrees):
    counts = [1]
    for d in degrees:
        q = 2**(d-1)
        nxt = [0]*(len(counts)+1)
        for i,v in enumerate(counts):
            nxt[i] += v
            nxt[i+1] += (q-1)*v
        counts = nxt
    return counts


def check_rank(counts, rhs, shift=0):
    N, D = sum(counts.values()), sum(rhs)
    for r in range(len(rhs)+2):
        assert sum(v for i,v in counts.items() if i-shift>=r)*D <= sum(rhs[r:])*N


def polys(x,n):
    p=[F(1)]
    if n>1:p.append(2*x-1)
    while len(p)<n:p.append(2*x*p[-1]-p[-2])
    return p


def check_graph(G, root, cs):
    n=len(G)
    if n==1:return (0,0,0)
    col=nx.bipartite.color(G)
    A=[v for v in G if col[v]==col[root]]
    B=[v for v in G if col[v]!=col[root]]
    E=list(nx.bfs_tree(G,root).edges())
    T=nx.Graph(E)
    assert T.degree(root)==G.degree(root)
    nb=sorted(G[root]);d=len(nb)
    counts=defaultdict(Counter); maxima=Counter();ranksA=Counter(); total=mono=0
    for signs in product((-1,1),repeat=n-1):
        h={root:0}
        for (u,v),sg in zip(E,signs):h[v]=h[u]+sg
        if not all(abs(h[u]-h[v])==1 for u,v in G.edges):continue
        tau=tuple(int(h[b]!=h[nb[0]]) for b in nb[1:])
        counts[tau][rank_count(G,A,B,h)] += 1
        ranksA[rank_count(G,B,A,h)] += 1
        maxima[max(h.values())]+=1
        total+=1;mono+=not any(tau)
    assert mono*2**(d-1)>=total
    rhs=bernoulli_profile([T.degree(a) for a in A if a!=root])
    for tau,cnt in counts.items():check_rank(cnt,rhs,int(any(tau)))
    check_rank(ranksA,bernoulli_profile([T.degree(b) for b in B]))
    nonpath = not(nx.is_tree(G) and max(dict(G.degree()).values())<=2 and d==1)
    for c in cs:
        C=(1+c*c)/(1-c*c);k=c*c;M0=1+k
        Gp,Hp=polys(C,n),polys(-C,n)
        a=sum(m*Gp[i] for i,m in maxima.items())/(total*C**(n-1))
        h=sum(m*Hp[i] for i,m in maxima.items())/(total*C**(n-1))
        def g(j):return (1+(1-F(1,2**(j-1)))*(2*C*C-2))/C**j
        pA=pB=F(1)
        for b in B:pB*=g(T.degree(b))
        for v in A:
            if v!=root:pA*=g(T.degree(v))
        assert a+k*h<=M0*pB,(G.edges,root,c,'plus')
        assert a-k*h<=M0*g(d+1)*pA,(G.edges,root,c,'minus')
        if nonpath:
            gam=(3*C-1)/(2*C*C);delta=(3*C+1)/(2*C*C)
            assert a<=gam and a+k*abs(h)<=gam+k*delta
    return len(counts),len(cs),total


def main():
    cs=[F(1,100),F(1,20),F(1,10),F(1,5),F(1,3),F(2,5),F(1,2),F(2,3),F(3,4),F(9,10),F(99,100)]
    sums=[0,0,0];roots=0
    for G in nx.graph_atlas_g():
        if len(G)>1 and nx.is_connected(G) and nx.is_bipartite(G):
            for root in G:
                vals=check_graph(G,root,cs)
                sums=[a+b for a,b in zip(sums,vals)];roots+=1
    print('PASS atlas roots',roots,'conditional fibers',sums[0],'profile parameters',sums[1],'literal maps',sums[2],flush=True)
    rng=random.Random(421213);sums=[0,0,0];roots=0
    for _ in range(250):
        n=rng.randrange(8,13);p=rng.randrange(2,n-1);q=n-p
        G=nx.Graph();G.add_nodes_from(range(n));prob=rng.uniform(.25,.9)
        G.add_edges_from((i,j) for i in range(p) for j in range(p,n) if rng.random()<prob)
        if not nx.is_connected(G):continue
        root=rng.randrange(n)
        vals=check_graph(G,root,cs);sums=[a+b for a,b in zip(sums,vals)];roots+=1
    print('PASS seeded random roots',roots,'conditional fibers',sums[0],'profile parameters',sums[1],'literal maps',sums[2],flush=True)

if __name__=='__main__':main()
