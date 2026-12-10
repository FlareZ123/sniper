#!/usr/bin/env python3
"""Independent rooted-tree recurrence for maximal matching counts and sums.
Checks the 18,918 two-leaf finite cases, all 441 four-leaf cases, and all
unlabelled trees of order <=16 with n+d odd, d>=5. No author code imported.
The census is corroborative, not the proof of the unbounded theorem.
"""
from fractions import Fraction
from itertools import product, combinations
from functools import lru_cache
import networkx as nx

ONE = (1, 0)
ZERO = (0, 0)

def add(a,b):
    return a[0]+b[0], a[1]+b[1]

def mul(a,b):
    return a[0]*b[0], a[0]*b[1]+a[1]*b[0]

def shift(a):
    return a[0],a[1]+a[0]

def prod(items):
    ans=ONE
    for a in items:
        ans=mul(ans,a)
    return ans

@lru_cache(maxsize=None)
def states(children):
    """For a canonical rooted tree, return G (all), B (root matched),
    C (root deleted). Root unmatched requires every child root matched.
    If root matched to child i, delete child i's root from its subtree.
    """
    s=[states(c) for c in children]
    G=[x[0] for x in s]
    B=[x[1] for x in s]
    C=[x[2] for x in s]
    prefix=[ONE]
    for g in G:
        prefix.append(mul(prefix[-1],g))
    suffix=[ONE]*(len(G)+1)
    for i in reversed(range(len(G))):
        suffix[i]=mul(G[i],suffix[i+1])
    matched=ZERO
    for i,c in enumerate(C):
        matched=add(matched,shift(mul(c,mul(prefix[i],suffix[i+1]))))
    return add(prod(B),matched),matched,prefix[-1]

def treecode(G,v,p=None):
    return tuple(sorted(treecode(G,u,v) for u in G[v] if u!=p))

def mean(code):
    n,s=states(code)[0]
    assert n>0
    return Fraction(s,n)

@lru_cache(maxsize=None)
def catcode(leaves):
    if len(leaves)==1:
        return ((),)*leaves[0]
    return tuple(sorted(((),)*leaves[0]+(catcode(leaves[1:]),)))

@lru_cache(maxsize=None)
def alpha(m):
    return Fraction(0) if m==0 else mean(catcode((0,)*m))

def check_finite():
    count=0; gap=None
    def check(v):
        nonlocal count,gap
        if len(v)<6:return
        diff=2+alpha(len(v)-3)-mean(catcode(v))
        assert diff>=0,(v,diff)
        gap=diff if gap is None else min(gap,diff)
        count+=1
    for L,R in product(range(1,27),repeat=2):
        check((0,)*L+(2,)+(0,)*R)
    for L,M,R in product(range(1,27),range(27),range(1,27)):
        check((0,)*L+(1,)+(0,)*M+(1,)+(0,)*R)
    assert count==18918 and gap==0
    print('independent tree DP: two-leaf checks',count,'minimum gap',gap,flush=True)
    count=0;gap=None
    for m in range(6,10):
        for p in __import__('itertools').combinations_with_replacement(range(1,m-1),4):
            v=[0]*m
            for i in p:v[i]+=1
            diff=3+alpha(m-3)-mean(catcode(tuple(v)))
            assert diff>=0,(v,diff)
            count+=1;gap=diff if gap is None else min(gap,diff)
    assert count==441 and gap==Fraction(37,84)
    print('independent tree DP: four-leaf checks',count,'minimum gap',gap,flush=True)

def brute(G):
    E=list(G.edges());N=D=0
    for mask in range(1<<len(E)):
        used=set();k=0
        for i,(u,v) in enumerate(E):
            if mask>>i&1:
                if u in used or v in used:break
                used|={u,v};k+=1
        else:
            if all(u in used or v in used for u,v in E):
                N+=1;D+=k
    return N,D

@lru_cache(maxsize=None)
def candidate(d,k):
    G=nx.path_graph(d+1)
    for j in range(k):
        G.add_edges_from([(2,d+1+2*j),(d+1+2*j,d+2+2*j)])
    return G,mean(treecode(G,0))

def census(max_order=16):
    checked=ties=brute_count=0
    for n in range(2,max_order+1):
        here=0
        for G in nx.nonisomorphic_trees(n):
            code=treecode(G,0)
            if n<=10:
                assert states(code)[0]==brute(G)
                brute_count+=1
            # For a tree, twice farthest vertex search gives diameter.
            u=max(nx.single_source_shortest_path_length(G,0).items(),key=lambda x:x[1])[0]
            d=max(nx.single_source_shortest_path_length(G,u).values())
            if d<5 or (n+d)%2!=1:continue
            k=(n-d-1)//2
            C,target=candidate(d,k)
            x=mean(code)
            assert x<=target,(n,d,x,target,nx.to_graph6_bytes(G,header=False))
            if x==target:
                assert nx.is_isomorphic(G,C),(n,d,nx.to_graph6_bytes(G,header=False))
                ties+=1
            checked+=1;here+=1
        print('tree order',n,'eligible',here,flush=True)
    print('brute-validated rooted DP on',brute_count,'trees; opposite parity census',checked,'trees,',ties,'unique maximizers',flush=True)

if __name__=='__main__':
    check_finite()
    census()
