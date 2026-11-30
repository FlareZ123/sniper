"""Independent graph-metric subtour audit; Python 3, networkx, scipy.

Run: python review20_verify.py enumerate
     python review20_verify.py 0 3000
     python review20_verify.py 3000 6500
     python review20_verify.py 6500 11117
Use Python without -O. The locally generated pickle is an intermediate file.
"""
from collections import defaultdict, Counter
from fractions import Fraction
from itertools import combinations
import sys, pickle
from pathlib import Path
import networkx as nx
import numpy as np
from scipy.optimize import linprog

CACHE = Path("gap20_graphs.pkl")

def enumerate_graphs(graphs,k):
    buckets = defaultdict(list)
    for g in graphs:
        # An automorphism orbit of the neighbor mask gives the same extension.
        masks=set(range(1,1<<k))
        perms=list(nx.algorithms.isomorphism.GraphMatcher(g,g).isomorphisms_iter())
        while masks:
            m=masks.pop()
            indices=[i for i in range(k) if m>>i&1]
            for p in perms:
                masks.discard(sum(1<<p[i] for i in indices))
            h=g.copy(); h.add_node(k)
            h.add_edges_from((i,k) for i in indices)
            key=(tuple(sorted(dict(h.degree()).values())), nx.weisfeiler_lehman_graph_hash(h, iterations=3))
            if not any(nx.vf2pp_is_isomorphic(h, j) for j in buckets[key]):
                buckets[key].append(h)
    return [g for bucket in buckets.values() for g in bucket]

def tour(c):
    n=len(c); full=(1<<(n-1))-1
    dp=[[1000]*n for _ in range(full+1)]
    dp[0][0]=0
    for mask in range(full):
        for j in range(n):
            v=dp[mask][j]
            if v==1000: continue
            m=full^mask
            while m:
                bit=m&-m; k=bit.bit_length()
                u=v+c[j][k]
                if u<dp[mask|bit][k]: dp[mask|bit][k]=u
                m^=bit
    return min(dp[full][j]+c[j][0] for j in range(1,n))

def verify(graphs):
    n=8; edges=list(combinations(range(n),2))
    D=np.array([[int(i in e) for e in edges] for i in range(n)],dtype=int)
    cuts=[m for m in range(1,1<<(n-1)) if 2<=m.bit_count()<=n-2]
    C=np.array([[((m>>i)^(m>>j))&1 for i,j in edges] for m in cuts],dtype=int)
    maxima=[]; ratios=Counter(); lp=0
    theta=nx.Graph([(0,2),(2,3),(3,1),(0,4),(4,5),(5,1),(0,6),(6,7),(7,1)])
    augmented=theta.copy(); augmented.add_edge(0,1)
    for idx,g in enumerate(graphs):
        dist=dict(nx.all_pairs_shortest_path_length(g)); c=[[dist[i][j] for j in range(n)] for i in range(n)]
        T=tour(c)
        if T==n: ratios[Fraction(1)]+=1; continue
        cost=[c[i][j] for i,j in edges]
        res=linprog(cost,A_eq=D,b_eq=np.full(n,2),A_ub=-C,b_ub=np.full(len(cuts),-2),bounds=(0,None),method='highs')
        assert res.success, (idx,res.message)
        y=[Fraction(float(x)).limit_denominator(10000) for x in res.eqlin.marginals]
        z=[Fraction(float(-x)).limit_denominator(10000) for x in res.ineqlin.marginals]
        assert all(a>=0 for a in z)
        nz=[(i,a) for i,a in enumerate(z) if a]
        for k,(i,j) in enumerate(edges):
            assert y[i]+y[j]+sum(a for t,a in nz if C[t,k])<=cost[k], (idx,k)
        L=2*(sum(y)+sum(z)); assert L>0 and 10*L>=9*T,(idx,L,T)
        x=[Fraction(float(a)).limit_denominator(10000) for a in res.x]
        assert all(a>=0 for a in x)
        assert all(sum(a for a,inc in zip(x,row) if inc)==2 for row in D)
        assert all(sum(a for a,inc in zip(x,row) if inc)>=2 for row in C)
        assert sum(a*b for a,b in zip(x,cost))==L
        ratios[Fraction(T,L)]+=1; lp+=1
        if 10*L==9*T:
            assert nx.is_isomorphic(g,theta) or nx.is_isomorphic(g,augmented)
            maxima.append((sorted(g.edges()),T,L))
    return lp,ratios,maxima

if __name__=='__main__':
    if sys.argv[1]=='enumerate':
        graphs=[nx.empty_graph(1)]
        for k in range(1,8):
            graphs=enumerate_graphs(graphs,k)
            print('census',k+1,len(graphs),flush=True)
        assert len(graphs)==11117
        with CACHE.open('wb') as f: pickle.dump(graphs,f)
    else:
        with CACHE.open('rb') as f: graphs=pickle.load(f)
        start,end=map(int,sys.argv[1:3]); assert 0<=start<=end<=len(graphs)
        print(start,end,verify(graphs[start:end]),flush=True)
