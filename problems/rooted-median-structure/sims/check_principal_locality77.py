#!/usr/bin/env python3
"""Exact finite diagnostics for the principal-interval family (not the general proof)."""
from itertools import combinations
from collections import defaultdict,deque

def family(k):
    E=[]
    axes={(i,0) for i in range(k+1)}|{(0,j) for j in range(k+1)}
    for i,j in sorted(axes):
        E += [(('O',i,j),('A',i,j)),(('O',i,j),('B',i,j))]
        for u,v in [(i+1,j),(i,j+1)]:
            if (u,v) in axes:
                for c in ('O','B'):
                    E.append(((c,i,j),(c,u,v)))
    for i in range(k+1):
        for j in range(k+1):
            if i<k:E.append((('A',i,j),('A',i+1,j)))
            if j<k:E.append((('A',i,j),('A',i,j+1)))
    for j in range(k+1):
        E += [(('P',j),('A',k,j)),(('Q',j),('A',j,k))]
        if j<k:E += [(('P',j),('P',j+1)),(('Q',j),('Q',j+1))]
    E += [(('P',0),('B',k,0)),(('Q',0),('B',0,k)),('T',('P',k)),('T',('Q',k))]
    return E,('O',0,0),'T'

def exact(E,o,T):
    adj=defaultdict(set)
    for u,v in E:
        assert u!=v
        adj[u].add(v);adj[v].add(u)
    V=list(adj);D={}
    for u in V:
        d={u:0};q=deque([u])
        while q:
            w=q.popleft()
            for v in adj[w]:
                if v not in d:d[v]=d[w]+1;q.append(v)
        assert len(d)==len(V)
        D[u]=d
    h=D[o]
    assert all(h[v]+D[v][T]==h[T] for v in V)
    assert max(sum(h[w]<h[v] for w in adj[v]) for v in V)==2
    assert all(abs(h[u]-h[v])==1 for u,v in E)
    assert all(len(adj[u]&adj[v])<=2 for u,v in combinations(V,2))
    bad={}
    for u,v in combinations(V,2):
        M=[w for w in V if h[w]+D[w][u]==h[u] and h[w]+D[w][v]==h[v]
           and D[u][w]+D[w][v]==D[u][v]]
        if len(M)!=1:
            assert len(M)==2,(u,v,M)
            bad[frozenset((u,v))]=D[u][v]
    return V,h,bad

def main():
    for k in range(1,9):
        V,h,bad=exact(*family(k))
        expected={frozenset((('P',0),('Q',0))):2*k+2}
        for j in range(1,k+1):
            for v in range(1,k+1):
                if min(j,v)==1:
                    expected[frozenset((('P',j),('B',0,v)))]=k+j+v+1
                    expected[frozenset((('Q',j),('B',v,0)))]=k+j+v+1
        assert bad==expected
        assert len(V)==k*k+8*k+6 and h['T']==2*k+3
        assert min(bad.values())==k+3 and len(bad)==4*k-1
        print(k,len(V),h['T'],min(bad.values()),len(bad))
    E=[('o',a) for a in ('a','b','d')]+[('x','a'),('x','b'),('A','a'),('A','d'),
       ('B','b'),('B','d'),('y','A'),('y','B'),('u','x'),('u','A'),('v','y'),('v','u')]
    V,h,bad=exact(E,'o','v')
    assert len(V)==10 and min(bad.values())==3 and bad[frozenset(('x','y'))]==3
    print('PASS: principal interval family k=1..8, and sharp 10-vertex t=3 witness')
if __name__=='__main__':main()
