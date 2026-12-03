"""Exact connected-partition truncation thresholds and direct witness checks.
Python 3 + NetworkX 3.6.1. Run: python exact_truncations.py --max-n 17
The root-component recurrence is proved in the accompanying manuscript.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations
from hashlib import sha256
import argparse
import math
import networkx as nx

EXPECTED_TREE_COUNTS = {4:2,5:3,6:6,7:11,8:23,9:47,10:106,11:235,
    12:551,13:1301,14:3159,15:7741,16:19320,17:48629}
EXPECTED = {
    4:(1,{2:1}),5:(1,{2:3}),6:(5,{3:1}),7:(7,{3:5}),
    8:(21,{4:2}),9:(38,{4:10}),10:(103,{5:2,6:1}),
    11:(218,{5:15,6:2}),12:(542,{6:9}),13:(1274,{6:27,7:2}),
    14:(3154,{7:5}),15:(7717,{7:24}),16:(19312,{8:8}),
    17:(48604,{8:25})}

def shape(g,v=0,p=-1):
    return tuple(sorted(shape(g,u,v) for u in g[v] if u!=p))

def combine(sh):
    dp={(1,()):1}
    for child in sh:
        nxt=defaultdict(int)
        for (r,P),a in dp.items():
            for (s,Q),b in shape_dp(child).items():
                pq=P+Q
                nxt[r+s,tuple(sorted(pq))]+=a*b
                nxt[r,tuple(sorted(pq+(s,)))]+=a*b
        dp=nxt
    return dp

@lru_cache(maxsize=20000)
def shape_dp(sh):
    return combine(sh)

def counts(g):
    out=defaultdict(int)
    for (r,P),a in combine(shape(g)).items():
        out[tuple(sorted(P+(r,)))]+=a
    assert sum(out.values())==1<<(len(g)-1)
    return out

def signature(U,n,t):
    return tuple(sorted((p,c) for p,c in U.items() if n-len(p)<=t))

def first_difference(U,V,n):
    return min((n-len(p) for p in set(U)|set(V)
                if U.get(p,0)!=V.get(p,0)),default=math.inf)

def census(n):
    t0=n//2-1
    buckets=defaultdict(list)
    total=0
    for g in nx.nonisomorphic_trees(n):
        U=counts(g)
        key=sha256(repr(signature(U,n,t0)).encode()).digest()
        buckets[key].append(nx.to_graph6_bytes(g,header=False).strip())
        total+=1
    hist=Counter()
    distinct=0
    for group in buckets.values():
        if len(group)==1:
            distinct+=1
            continue
        exact=defaultdict(list)
        for code in group:
            U=counts(nx.from_graph6_bytes(code))
            exact[signature(U,n,t0)].append(U)
        distinct+=len(exact)
        for group2 in exact.values():
            for U,V in combinations(group2,2):
                hist[first_difference(U,V,n)]+=1
    if n in EXPECTED:
        assert total==EXPECTED_TREE_COUNTS[n]
        assert (distinct,dict(hist))==EXPECTED[n],(n,distinct,hist)
    print(n,total,distinct,sum(hist.values()),dict(sorted(hist.items())),
          "tau",max(hist,default=t0),flush=True)

def double_spider(a,b,c,d):
    g=nx.Graph([(0,1)])
    k=2
    for v,lens in [(0,(a,b)),(1,(c,d))]:
        for l in lens:
            p=v
            for _ in range(l):
                g.add_edge(p,k)
                p=k
                k+=1
    return g

def direct_counts(g):
    """Independent exhaustive edge-mask enumeration using union-find."""
    n=len(g)
    edges=list(g.edges())
    out=Counter()
    for mask in range(1<<len(edges)):
        parent=list(range(n))
        def find(v):
            while parent[v]!=v:
                v=parent[v]
            return v
        for i,(v,w) in enumerate(edges):
            if (mask>>i)&1:
                parent[find(v)]=find(w)
        sizes=Counter(find(v) for v in range(n))
        out[tuple(sorted(sizes.values()))]+=1
    return out

def witnesses():
    for a,b in [(1,1),(1,2)]:
        s=a+b
        g=double_spider(a,b,s,s+2)
        h=double_spider(a,s+1,b,s+1)
        assert not nx.is_isomorphic(g,h)
        U,V=direct_counts(g),direct_counts(h)
        assert U==counts(g) and V==counts(h)
        assert first_difference(U,V,len(g))==s+4
        p=(1,)*(2*s-2)+(2,s+4)
        assert U[p]-V[p]==1
    g=nx.from_graph6_bytes(b"JpICA?@?GA?")
    h=nx.from_graph6_bytes(b"JpH?GCC@A??")
    assert not nx.is_isomorphic(g,h)
    U,V=direct_counts(g),direct_counts(h)
    assert U==counts(g) and V==counts(h)
    assert first_difference(U,V,11)==6
    assert (U[(1,1,1,3,5)],V[(1,1,1,3,5)])==(41,45)
    print("Three independent direct edge-mask witnesses PASS",flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--max-n",type=int,default=17)
    p.add_argument("--min-n",type=int,default=4)
    args=p.parse_args()
    witnesses()
    for n in range(args.min_n,args.max_n+1):
        census(n)
