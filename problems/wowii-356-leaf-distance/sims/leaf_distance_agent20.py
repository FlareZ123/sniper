"""Corroboration for WOWII 356, not a premise of the analytic proof.
Run Python 3 with NetworkX installed; no input files required.
"""
import networkx as nx
from fractions import Fraction
from collections import Counter, deque
from itertools import combinations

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
def stats(T):
    L=[v for v in T if T.degree(v)==1]
    d={v:0 for v in L};q=deque(L)
    while q:
        v=q.popleft()
        for w in T[v]:
            if w not in d:d[w]=d[v]+1;q.append(w)
    m=len(T)-len(L);return m,Fraction(sum(d.values()),m),len(nx.center(T)),Counter(d.values())
def cap(m):return Fraction((m+1)**2//4,m)
def sc(m,s):return Fraction(m+(m-s+1)**2//4,m)
def shape(T):
    H=T.subgraph([v for v in T if T.degree(v)>1]);m=len(H)
    if m==1:return 'star'
    S={v for v in H if T.degree(v)>H.degree(v)}
    leaves={v for v in H if H.degree(v)==1}
    if S==leaves and len(leaves)==2:return 'broom'
    branch=[v for v in H if H.degree(v)>2]
    if S==leaves and len(leaves)==3 and len(branch)==1 and sum(H.has_edge(branch[0],x) for x in leaves)==2:return 'fork'
    return 'other'
def center_cap(k,c):
    if c==1:return Fraction((k-1)**2,2*k-3)
    if k%2==0:return Fraction(k,2)
    assert k>=5
    return Fraction(k*k-3*k+3,2*k-3)
def check(T):
    k=gamma(T);m,a,c,d=stats(T);M=k+2*(k//2)-2;s=d[1]
    if m>1:assert m<=M
    assert a<=sc(m,s)<=cap(m)<=cap(M)<=Fraction(k,2)
    for j in range(2,max(d)+2):
        assert sum(d[i] for i in d if i>=j)<=max(m-s-2*(j-2),0)
    assert c*a<=k
    typ=shape(T)
    assert (c*a==k)==(k%2==0 and m==2*k-2 and typ=='broom')
    assert (a==cap(M))==(m==M and typ=='broom' or k==2 and m==1)
    bound=center_cap(k,c)
    assert a<=bound
    if c==1:
        eq=(k==2 and typ=='star') or (m==2*k-3 and typ=='broom')
    elif k%2==0:
        eq=(m==2*k-2 and typ=='broom')
    else:
        eq=(m==2*k-3 and typ=='fork')
    assert (a==bound)==eq,(k,m,a,c,typ,bound,list(T.edges))
    return k,c,a==bound,c*a==k

def fork(k):
    T=nx.Graph();T.add_node(0);v=1
    for length in (2,2,2*k-5):
        p=0
        for _ in range(length):T.add_edge(p,v);p=v;v+=1
    return T
if __name__=='__main__':
    counts=Counter();equal=Counter();br=0
    for n in range(3,18):
        for T in nx.nonisomorphic_trees(n):
            k,c,e,o=check(T);counts[n]+=1;equal[c]+=e;equal['original']+=o
            if n<=10:assert gamma(T)==brute(T);br+=1
        print(n,counts[n],flush=True)
    witnesses=0
    for k in range(2,101):
        T=nx.path_graph(2*k-1);assert check(T)==(k,1,True,False);witnesses+=1
        if k%2==0:
            T=nx.path_graph(2*k);assert check(T)==(k,2,True,True);witnesses+=1
        elif k>=5:
            T=fork(k);assert check(T)==(k,2,True,False);witnesses+=1
    print('PASS',sum(counts.values()),'trees;',br,'brute comparisons;',witnesses,'sharp witnesses;',dict(equal))
