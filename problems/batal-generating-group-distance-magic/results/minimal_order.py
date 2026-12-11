#!/usr/bin/env python3
"""Exact enumeration for minimum order of Batal C4.4 counterexample."""
from itertools import product

def rank_mod(rows,p):
    a=[list(r) for r in rows]
    r=0
    for j in range(len(a[0])):
        k=next((k for k in range(r,len(a)) if a[k][j]%p),None)
        if k is None:continue
        a[r],a[k]=a[k],a[r]
        u=pow(a[r][j]%p,-1,p)
        a[r]=[(v*u)%p for v in a[r]]
        for k in range(r+1,len(a)):
            c=a[k][j]%p
            a[k]=[(x-c*y)%p for x,y in zip(a[k],a[r])]
        r+=1
    return r

def enumerate_magic(n,k):
    # Vertex labels 1..n; only simple undirected graphs.
    candidates=[m for m in range(1<<n) if sum(j+1 for j in range(n) if m>>j&1)==k]
    domains={i:tuple(m for m in candidates if not m>>i&1) for i in range(n)}
    rows=[None]*n
    def recurse(d):
        if not d:
            yield tuple(rows)
            return
        i=min(d,key=lambda i:len(d[i]))
        for m in d[i]:
            q={j:tuple(r for r in ds if (r>>i&1)==(m>>j&1)) for j,ds in d.items() if j!=i}
            if all(q.values()):
                rows[i]=m
                yield from recurse(q)
                rows[i]=None
    yield from recurse(domains)

def check_graph(a,k):
    n=len(a)
    assert all(0<=m<1<<n and not m>>i&1 for i,m in enumerate(a))
    assert all(a[i]>>j&1==a[j]>>i&1 for i,j in product(range(n),repeat=2))
    assert all(sum(j+1 for j in range(n) if m>>j&1)==k for m in a)

def magic_dim(a,p):
    n=len(a)
    D=[[(m>>j&1)-(a[0]>>j&1) for j in range(n)] for m in a[1:]]
    return n-rank_mod(D,p)

def main():
    for n,p,expected in [(4,2,(2,3)),(8,2,(15,5)),(9,3,(23,5))]:
        count=0;least=n;counts={}
        for k in range(n*(n-1)//2+1):
            graphs=list(enumerate_magic(n,k))
            if graphs:counts[k]=len(graphs)
            assert len(set(graphs))==len(graphs)
            for a in graphs:
                check_graph(a,k);least=min(least,magic_dim(a,p));count+=1
        print(n,p,counts,count,least)
        assert (count,least)==expected
    a=tuple(int(s,16) for s in '136 509 491 292 42d 851 4a0 44c a03 908 d6 320'.split())
    check_graph(a,25)
    assert magic_dim(a,2)==1
    inv=tuple(int(s,16) for s in '30e cdd 53b b57 cce f84 c1a d32 aad d29 2f6 3fa'.split())
    for i,c in enumerate(inv):
        v=0
        for j,m in enumerate(a):
            if c>>j&1:v^=m
        assert v==1<<i
    print('order 12: exact inverse certificate passes')
    a16=tuple(int(s,16) for s in 'ca8c c664 58eb 27d5 b608 d486 5c8e 2e6d 7a08 559b 2afa 95c5 8b74 c598 a367 7833'.split())
    check_graph(a16,68)
    assert magic_dim(a16,2)==3
    print('order 16: dimension 3 certificate passes')

if __name__=='__main__':main()
