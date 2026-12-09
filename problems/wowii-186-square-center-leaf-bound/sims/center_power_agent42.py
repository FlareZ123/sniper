#!/usr/bin/env python3
"""Independent exact diagnostic for WOWII 186 and the all-power sharp bound."""
from collections import deque
from itertools import combinations
import random


def adjacency(n, edges):
    g=[0]*n
    for u,v in edges:
        g[u]|=1<<v; g[v]|=1<<u
    return g


def vertices(s):
    while s:
        b=s&-s; s-=b; yield b.bit_length()-1


def metric(g):
    n=len(g); ds=[]
    for i in range(n):
        d=[-1]*n; d[i]=0; q=deque([i])
        while q:
            u=q.popleft()
            for v in vertices(g[u]):
                if d[v]<0: d[v]=d[u]+1; q.append(v)
        assert min(d)>=0
        ds.append(d)
    ecc=list(map(max,ds)); return ds,ecc


def shell(g,p):
    ds,ecc=metric(g); n=len(g); R=p*((min(ecc)+p-1)//p)
    S=[i for i in range(n) if ecc[i]<=R]
    h=[min(d[i] for i in S) for d in ds]; e=max(h)
    absent=sum(x>p for x in h)+sum(all(j==i or ds[i][j]>p for j in S) for i in S)
    return R,S,h,e,absent


def exact_invariants(g):
    n=len(g); allv=(1<<n)-1
    def connected(s):
        if not s:return False
        seen=s&-s; todo=seen
        while todo:
            b=todo&-todo;todo-=b
            nxt=g[b.bit_length()-1]&s&~seen
            seen|=nxt;todo|=nxt
        return seen==s
    def dominates(s):
        cover=s
        for i in vertices(s):cover|=g[i]
        return cover==allv
    def bipartite(s):
        unseen=s
        while unseen:
            a=unseen&-unseen;unseen-=a
            parts=[a,0];todo=[(a.bit_length()-1,0)]
            while todo:
                i,c=todo.pop()
                if g[i]&parts[c]:return False
                new=g[i]&unseen; unseen^=new;parts[1-c]|=new
                todo.extend((j,1-c) for j in vertices(new))
        return True
    for k in range(1,n+1):
        if any(connected(s) and dominates(s) for s in (sum(1<<i for i in c) for c in combinations(range(n),k))):
            gamma=k;break
    for k in range(n,0,-1):
        if any(bipartite(s) for s in (sum(1<<i for i in c) for c in combinations(range(n),k))):
            b=k;break
    return b,gamma


def cycle_ears(m, specs):
    edges=[(i,(i+1)%m) for i in range(m)];n=m
    used=set()
    for j,length in specs:
        u,v=j%m,(j+1)%m; assert not (used&{u,v});used|={u,v}
        w=n;n+=1;edges.extend([(u,w),(v,w)])
        for _ in range(length):
            edges.append((w,n));w=n;n+=1
    return adjacency(n,edges)


def construction(p, kind):
    assert p>=2
    if kind=='linear':
        a=(p+1)//2; R=3*p; t=2*a
        g=cycle_ears(2*R,[(-a,a),(a,a),(R,p-1)])
        return g, t+p, 2*t-p, 2*R+2*a+p-1, 2*R-2+2*a+p-1
    a=p//2;b=p-a;R=2*p
    specs=[(-b,a),(a,b)]
    if kind=='jump':specs.append((R,0))
    g=cycle_ears(2*R,specs)
    return g,p+(kind=='jump'),int(kind=='jump'),2*R+p,2*R-2+p


def optimum(p,q):
    if q==1:return 3*p-2
    return 2*(p//q)-int(p%q==0)


def main():
    small=adjacency(8,[(0,1),(0,2),(1,6),(2,5),(2,7),(3,4),(3,5),(4,5),(4,6),(4,7),(6,7)])
    both=adjacency(13,[(0,1),(0,4),(0,6),(1,2),(1,3),(2,3),(2,10),(3,7),(4,6),(4,12),(5,7),(5,8),(5,11),(6,9),(8,11),(11,12)])
    for g,b,gamma,p in [(small,6,4,2),(both,10,8,2)]:
        assert exact_invariants(g)==(b,gamma)
        print('independent original',len(g),b,gamma,shell(g,p))
    checks=0
    for p in range(2,31):
        for kind in ('linear','jump','flat'):
            g,e,absent,b,gamma=construction(p,kind)
            R,S,h,E,A=shell(g,p)
            assert (E,A)==(e,absent),(p,kind,R,S,h,E,A,e,absent)
            assert b-gamma==2
            if len(g)<=20: assert exact_invariants(g)==(b,gamma)
            if kind=='linear': assert 2*e-absent-2==optimum(p,1)
            for q in range(2,41):
                if kind==('jump' if p%q==0 else 'flat'):
                    assert 2*((e+q-1)//q)-absent-2==optimum(p,q)
            checks+=1
    print('sharp constructions:',checks,'PASS')
    for p in range(1,151):
        for q in range(1,151):
            # After e=2p the geometric envelope is nonincreasing.
            actual=max(2*((e+q-1)//q)-max(0,e-p,2*e-3*p)-2 for e in range(1,2*p+2))
            assert actual==optimum(p,q),(p,q,actual,optimum(p,q))
    print('arithmetic envelopes: 22500 PASS')
    import networkx as nx
    graphs=[adjacency(len(G),list(G.edges())) for G in nx.graph_atlas_g() if len(G)>0 and nx.is_connected(G)]
    rng=random.Random(42186)
    for n in range(8,35):
        for t in range(40):
            edges=[(i,rng.randrange(i)) for i in range(1,n)]
            extra=[(i,j) for i in range(n) for j in range(i) if rng.random()<t/(40*n)]
            graphs.append(adjacency(n,edges+extra))
    checks=0
    for g in graphs:
        ds,ecc=metric(g)
        for R in range(min(ecc),max(ecc)+1):
            S=[i for i in range(len(g)) if ecc[i]<=R]
            h=[min(d[i] for i in S) for d in ds]; e=max(h)
            for k in range(2,e+2):
                assert sum(x>=k for x in h)>=max(0,e-k+1,2*e-3*k+3),(g,R,h,k)
                checks+=1
    print('shell checks:',len(graphs),'graphs,',checks,'thresholds PASS')


if __name__=='__main__':main()
