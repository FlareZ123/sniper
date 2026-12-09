#!/usr/bin/env python3
"""Independent graph certificates for WOWII 76,108,169 and odd packing bound.
Uses stdlib for witnesses; optional NetworkX for graph-atlas diagnostics.
"""
from itertools import combinations
from collections import deque
from functools import lru_cache


def graph(n, edges):
    g=[set() for _ in range(n)]
    for u,v in edges:
        assert 0<=u<n and 0<=v<n and u!=v
        g[u].add(v);g[v].add(u)
    return g


def distances(g,x):
    d=[-1]*len(g);d[x]=0;q=deque([x])
    while q:
        u=q.popleft()
        for v in g[u]:
            if d[v]<0:d[v]=d[u]+1;q.append(v)
    assert min(d)>=0
    return d


def tree(g,S):
    S=set(S)
    if not S:return False
    if sum(len(g[v]&S) for v in S)!=2*(len(S)-1):return False
    q=[next(iter(S))];seen=set(q)
    for v in q:
        for w in g[v]&S-seen:seen.add(w);q.append(w)
    return seen==S


def largest_induced_tree(g):
    for k in range(len(g),0,-1):
        for S in combinations(range(len(g)),k):
            if tree(g,S):return k,S
    raise AssertionError


def exact_alpha_core(g):
    n=len(g);adj=[sum(1<<j for j in g[i]) for i in range(n)]
    @lru_cache(None)
    def solve(S):
        if S==0:return 0,0
        i=max((j for j in range(n) if S>>j&1),key=lambda j:(S&adj[j]).bit_count())
        rest=S^(1<<i)
        a,ca=solve(rest);b,cb=solve(rest&~adj[i]);b+=1;cb|=1<<i
        if a>b:return a,ca
        if b>a:return b,cb
        return a,ca&cb
    a,core=solve((1<<n)-1);return a,core.bit_count()


def wow76():
    Q=[(0,1),(0,2),(0,3),(1,4),(1,5)]
    E=[(3*i+a,3*i+(a+1)%3) for i in range(6) for a in range(3)]
    ports=[0]*6
    for i,j in Q:
        E.append((3*i+ports[i],3*j+ports[j]));ports[i]+=1;ports[j]+=1
    g=graph(18,E)
    assert len(E)==23
    assert [sum(v in g[u] for u,v in combinations(g[x],2)) for x in range(18)]==[1]*18
    t,w=largest_induced_tree(g)
    assert t==8 and 2*t<18
    print('76: n=18 e=23 F=18 t=8 witness',w,flush=True)


def port_groups(k,s,isolates=None):
    """s per-group independence target; isolates[i] of s components are singleton."""
    if isinstance(s,int):s=[s]*k
    if isolates is None:isolates=[0]*k
    ports={(i,j):p for p,(i,j) in enumerate((i,j) for i in range(k) for j in range(k) if i!=j)}
    E=[];blocks=[];n=k*(k-1)
    for i in range(k):
        P=[ports[i,j] for j in range(k) if j!=i]
        E+=list(combinations(P,2));A=[]
        for j in range(s[i]):
            A.append(n);n+=1
            if j>=isolates[i]:E.append((n-1,n));A.append(n);n+=1
        E.extend((u,v) for u in P for v in A);blocks.append(A)
    E.extend((ports[i,j],ports[j,i]) for i,j in combinations(range(k),2))
    return graph(n,E),blocks,ports


def test_108():
    for s,isolates,target in [(4,[0,0,0],(30,66,12,0,11)),(4,[1,1,0],(28,60,12,2,11))]:
        g,A,P=port_groups(3,s,isolates)
        d=[distances(g,x) for x in range(len(g))];M=max(sum(v%2==0 for v in row) for row in d)
        a,c=exact_alpha_core(g)
        stats=(len(g),sum(map(len,g))//2,a,c,M)
        assert stats==target,(stats,target)
        assert a>M+2*(c//3) and max(map(max,d))==3
        print('108:',stats,flush=True)
    # Singleton terminal groups, unrestricted core; sharp leading lower 1/8.
    for k in range(2,20):
        s=2*k-3
        g,A,P=port_groups(k,s,[s]*k)
        M=max(sum(v%2==0 for v in distances(g,x)) for x in range(len(g)))
        assert M==s+2*k-3
        assert k*s<=((M+1)**2)//4
    print('108: 18 independent-terminal witnesses checked',flush=True)


def atlas():
    import networkx as nx
    count=0;best={}
    for G in nx.graph_atlas_g():
        if not len(G) or not nx.is_connected(G):continue
        g=[set(G[x]) for x in range(len(G))];n=len(g)
        d=[distances(g,x) for x in range(n)];ev=[sum(v%2==0 for v in row) for row in d];M=max(ev)
        a,c=exact_alpha_core(g)
        assert a<=((M+1)**2)//4
        if M>=5:assert a<((M+1)**2)//4
        if n>=2:
            # Independently build a BFS spanning tree for every root; verify leaf bound.
            for x,row in enumerate(d):
                degree=[0]*n
                for y in range(n):
                    if y==x:continue
                    z=min(v for v in g[y] if row[v]==row[y]-1)
                    degree[y]+=1;degree[z]+=1
                assert degree.count(1)>=max(2,1+abs(2*ev[x]-n))
            assert max(2,1+max(abs(2*z-n) for z in ev))>=1+M-min(ev)
        best[M]=max(a,best.get(M,0));count+=1
    print('atlas:',count,'connected graphs; max alpha by M',sorted(best.items()),flush=True)


if __name__=='__main__':
    wow76();test_108();atlas()
