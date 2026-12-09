#!/usr/bin/env python3
"""Exact bearing-tree counterexample; optional Lean data tables (stdlib only)."""
from collections import Counter, defaultdict, deque
import sys

N=34
VERT=tuple(range(N))
CORE=tuple((1,i//5,i%5) for i in range(25))+tuple((0,1,i) for i in range(5))+((0,0,1),)

def graph(k):
    g=[set() for _ in VERT]
    for i,x in enumerate(CORE):
        for j,y in enumerate(CORE[:i]):
            if sum(a*b for a,b in zip(x,y))%5==0:
                g[i].add(j);g[j].add(i)
    for u,v in [(31,0),(32,1),(33,k)]:
        g[u].add(v);g[v].add(u)
    return g

def bfs(g,r):
    d={r:0};q=deque([r])
    while q:
        u=q.popleft()
        for v in g[u]:
            if v not in d:d[v]=d[u]+1;q.append(v)
    assert len(d)==N
    p=[r]*N
    for v in VERT:
        if v==r:continue
        pp=[u for u in g[v] if d[u]+1==d[v]]
        assert len(pp)==1,(r,v,pp)
        p[v]=pp[0]
    for u in VERT:
        for v in g[u]:assert abs(d[u]-d[v])<=1
    return p,d

def tables(g):
    parents=[];sigs=[];sub=[];ch=[]
    for r in VERT:
        p,d=bfs(g,r);parents.append(p)
        children=[[] for _ in VERT]
        for v in VERT:
            if v!=r:children[p[v]].append(v)
        signature=[None]*N
        def rec(v):
            signature[v]=tuple(sorted(rec(u) for u in children[v]));return signature[v]
        sigs.append(rec(r));sub.append(signature);ch.append(children)
    return parents,sigs,sub,ch

def colors(g):
    d=list(map(len,g))
    return [(d[v],)+tuple(sum(d[u]==i for u in g[v]) for i in (1,5,6,7)) for v in VERT]

def run():
    A,B=graph(2),graph(3)
    p,s,sub,ch=tables(A);q,t,su,c=tables(B)
    assert Counter(s)==Counter(t)
    groups=defaultdict(list)
    for v in VERT:groups[t[v]].append(v)
    roots=[groups[s[u]].pop(0) for u in VERT]
    maps=[]
    for r,w in enumerate(roots):
        perm=[-1]*N
        def rec(u,v):
            assert sub[r][u]==su[w][v]
            perm[u]=v
            a=sorted(ch[r][u],key=lambda z:(sub[r][z],z))
            b=sorted(c[w][v],key=lambda z:(su[w][z],z))
            for i,j in zip(a,b):rec(i,j)
        rec(r,w)
        assert sorted(perm)==list(VERT)
        assert perm[r]==w
        assert all(perm[p[r][v]]==q[w][perm[v]] for v in VERT)
        maps.append(perm)
    C,D=colors(A),colors(B)
    a=(6,0,1,5,0);b=(6,0,0,5,1)
    av=[(v,sum(C[u]==b for u in A[v])) for v in VERT if C[v]==a]
    bv=[(v,sum(D[u]==b for u in B[v])) for v in VERT if D[v]==a]
    assert av==[(7,1),(12,1),(17,1),(22,1)]
    assert bv==[(8,0),(13,2),(18,2),(23,0)]
    assert sorted(roots)==list(VERT)
    print('PASS: 68 BFS trees; 34 root matches and 1156 vertex matches; nonisomorphism color witness',file=sys.stderr)
    print('A:',av,'B:',bv,file=sys.stderr)
    if '--lean' in sys.argv:
        def arr(xs):return '#['+', '.join(map(str,xs))+']'
        def matrix(name,m):print('def '+name+' : Array (Array Nat) := #[\n  '+',\n  '.join(map(arr,m))+'\n]')
        matrix('pA',p);matrix('pB',q);matrix('treeMaps',maps);print('def roots : Array Nat := '+arr(roots))
    return A,B

if __name__=='__main__':run()
