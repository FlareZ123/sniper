#!/usr/bin/env python3
"""Independent exact invariant checks and all-power sharp-family diagnostics.
No external packages. The all-parameter theorem is analytic; finite runs test formulas.
"""
from collections import deque


def graph(n, edges):
    g = [0]*n
    for u,v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        g[u] |= 1<<v
        g[v] |= 1<<u
    return g


def bits(x):
    while x:
        bit = x & -x
        yield bit.bit_length()-1
        x ^= bit


def distances(g):
    n = len(g); rows=[]
    for u in range(n):
        d=[n]*n; d[u]=0; q=deque([u])
        while q:
            v=q.popleft()
            for w in bits(g[v]):
                if d[w]==n:
                    d[w]=d[v]+1; q.append(w)
        assert max(d)<n
        rows.append(d)
    return rows


def profile(g,p,r,s):
    D=distances(g); n=len(g); ecc=list(map(max,D))
    R=p*((min(ecc)+p-1)//p)
    S=[v for v in range(n) if ecc[v]<=R]
    h=[min(D[v][u] for u in S) for v in range(n)]
    e=max(h)
    N=[v for v in range(n) if any(u!=v and D[v][u]<=r for u in S)]
    q=sum(x>r for x in h)
    assert q >= max(0,e-r,2*e-3*r)
    F=len(N)+2*((e+s-1)//s)
    return F,e,q,S,h,ecc


def exact(g):
    """Exhaustive b and connected domination, for small graphs only."""
    n=len(g); full=(1<<n)-1
    assert n<=20
    def connected(s):
        reach=s&-s
        while True:
            t=reach
            for u in bits(reach): t|=g[u]&s
            if t==reach:return t==s
            reach=t
    def bipartite(s):
        unseen=s
        while unseen:
            root=unseen&-unseen; A=root; B=0; frontier=root
            while frontier:
                C=0
                for u in bits(frontier): C|=g[u]&s
                if C&A:return False
                C &= ~(A|B)
                B |= C
                A,B=B,A
                frontier=C
            unseen &= ~(A|B)
        return True
    from itertools import combinations
    def masks(k):
        for vs in combinations(range(n),k):
            yield sum(1<<v for v in vs)
    b=next(k for k in range(n,0,-1) if any(bipartite(m) for m in masks(k)))
    for k in range(1,n+1):
        for m in masks(k):
            closed=m
            for u in bits(m):closed |=g[u]
            if closed==full and connected(m):return b,k
    raise AssertionError('not connected')


def family(m,t,ell):
    """Cycle 2m; t matched edges at 0,2,...,2t-2 with apex+leaf;
    remote edge (m+t-1,m+t) with apex and a path of ell extra vertices."""
    assert m>=2*t and t>=1 and ell>=0
    L=2*m; edges=[(i,(i+1)%L) for i in range(L)]
    for i in range(t):
        a=L+2*i; edges += [(2*i,a),(2*i+1,a),(a,a+1)]
    z=L+2*t; j=m+t-1
    edges += [(j,z),(j+1,z)] + [(z+i,z+i+1) for i in range(ell)]
    return graph(z+ell+1,edges)


def sharp(p,r,s):
    if s==1:
        t=r+(r%2); ell=r-1
        M=3*r
    elif r%s==0:
        t=r; ell=0; M=2*(r//s)+1
    elif r>=2:
        t=r-1; ell=0; M=2*((r+s-1)//s)
    else:
        n=4 if p==1 else p+2
        return graph(n,[(i,i+1) for i in range(n-1)]),2,n-2,n,1,0
    m=p*((2*t+1+p-1)//p)
    g=family(m,t,ell); n=len(g); e=t+1+ell
    q=2*max(0,t-r)+max(0,e-max(t,r))
    return g,M,2*m-2+t+ell,2*m+t+ell,e,q


def main():
    G8=graph(8,[(0,1),(0,2),(1,6),(2,5),(2,7),(3,4),(3,5),(4,5),(4,6),(4,7),(6,7)])
    G13=graph(13,[(0,1),(0,4),(0,6),(1,2),(1,3),(2,3),(2,10),(3,7),(4,6),(4,12),(5,7),(5,8),(5,11),(6,9),(8,11),(11,12)])
    for g,b,c,F in [(G8,6,4,11),(G13,10,8,16)]:
        assert exact(g)==(b,c)
        assert profile(g,2,1,1)[0]==F
        if len(g)==13:
            assert profile(g,2,2,2)[:4]==(16,3,1,[0,1,2,3,4,6])
    # The published 13-vertex graph is family(4,2,0), up to relabeling.
    assert exact(family(4,2,0))==(10,8)
    checked=small=0
    for p in range(1,9):
        for r in range(1,9):
            for s in range(1,9):
                g,M,c,b,e,q=sharp(p,r,s)
                actual=profile(g,p,r,s)
                assert actual[:3]==(len(g)+M,e,q),(p,r,s,actual[:3],len(g)+M,e,q)
                assert b-c==2
                if len(g)<=17:
                    assert exact(g)==(b,c),(p,r,s,b,c)
                    small+=1
                checked+=1
    print('original witnesses and canonical C8 family: PASS')
    print(f'{checked} sharp triple-power profiles, {small} exact small b/gamma checks: PASS')


if __name__=='__main__':main()
