"""Finite diagnostics for WOWII 381. Requires Python 3 and NetworkX."""
import networkx as nx
from itertools import combinations
from collections import Counter

def gamma(T):
    root=next(iter(T)); par={root:None}; order=[root]
    for v in order:
        for w in T[v]:
            if w not in par: par[w]=v;order.append(w)
    dp={}; inf=len(T)+1
    for v in reversed(order):
        children=[w for w in T[v] if par[w]==v]
        for a in range(2):
            no,yes=0,inf
            for w in children:
                x,y=dp[w,0,a],dp[w,1,a]
                no,yes=no+x,min(yes+min(x,y),no+y)
            dp[v,a,0]=a+yes
            dp[v,a,1]=a+min(no,yes)
    return min(dp[root,a,0] for a in (0,1))
def brute(T):
    V=set(T)
    for k in range(2,len(T)+1):
        if any(set().union(*(set(T[v]) for v in D))==V for D in combinations(V,k)):return k
    raise AssertionError('no TDS')
def check(T):
    L={v for v in T if T.degree(v)==1}; S=set().union(*(set(T[v]) for v in L))
    N=set().union(*(set(T[v]) for v in S)); I={v for v in N if not (set(T[v])&N)}
    A={v for v in S if not (set(T[v])&S)}
    k=gamma(T);d=max(T.degree(v) for v in S);s=len(S);a=len(A);i=len(I)
    assert I<=set().union(*(set(T[v]) for v in A))
    assert i<=min(sum(T.degree(v) for v in A),sum(T.degree(v)-1 for v in A)+k-s)
    assert i<=(d-1)*a+k-s
    upper=(d-1)*(k-1)+1
    assert i<=upper
    star=len(L)==len(T)-1
    if d>=3:
        if star: eq=True
        else:
            core=T.subgraph(set(T)-L)
            eq= len(core)==s+1 and all(T.degree(v)==d and core.degree(v)==1 for v in S) and all(v in S or core.degree(v)==s for v in core)
    else:
        P=N-L
        eq=star or (A==S and not any(T.has_edge(v,w) for v,w in combinations(P,2)) and all((set(T[v])&P) for v in set(T)-L-S-P))
    assert (i==upper)==eq, (list(T.edges),k,d,i,upper,eq)
    assert (i==(d-1)*k)==(d==2 and eq)
    return d,k,i==upper

def witness(k,d):
    T=nx.Graph();T.add_node(0)
    for s in range(1,k):
        T.add_edge(0,s)
        for j in range(d-1): T.add_edge(s,(s,j))
    return T

if __name__=='__main__':
    counts=Counter(); equal=Counter();br=0
    for n in range(3,18):
        for T in nx.nonisomorphic_trees(n):
            d,k,eq=check(T);counts[n]+=1;equal[d]+=eq
            if n<=10:assert gamma(T)==brute(T);br+=1
        print(n,counts[n],flush=True)
    w=0
    for k in range(2,31):
        for d in range(2,16):
            T=witness(k,d); assert check(T)==(d,k,True);w+=1
    print('PASS',sum(counts.values()),'trees;',br,'brute comparisons;',w,'witnesses;',sum(equal.values()),'equality instances')
