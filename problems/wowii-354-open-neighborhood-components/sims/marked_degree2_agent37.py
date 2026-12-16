#!/usr/bin/env python3
"""Direct witness tests and optional small all-tree/all-markings test.
Proof is analytic; NetworkX is only needed for --exhaustive.
"""
from itertools import combinations
import sys

def tree(n,edges):
    g=[set() for _ in range(n)]
    assert len(edges)==n-1
    for u,v in edges:
        assert 0<=u<n and 0<=v<n and u!=v and v not in g[u]
        g[u].add(v);g[v].add(u)
    seen={0}; stack=[0]
    while stack:
        for v in g[stack.pop()]-seen: seen.add(v);stack.append(v)
    assert len(seen)==n
    return g

def dom(g):
    # State: parent selected p, vertex selected s. A selected neighbor
    # must occur at parent or among the children. No numerical solver.
    INF=len(g)+1
    def rec(v,parent):
        kids=[rec(w,v) for w in g[v] if w!=parent]
        R={}
        for p,s in [(p,s) for p in (0,1) for s in (0,1)]:
            c=[s,INF]
            for k in kids:
                c=[c[0]+k[s,0],min(c[1]+min(k[s,0],k[s,1]),c[0]+k[s,1])]
            R[p,s]=min(c) if p else c[1]
        return R
    r=rec(0,-1)
    return min(r[0,0],r[0,1])

def components(g,A):
    assert all(len(g[v])==2 for v in A)
    H=set().union(*(g[v] for v in A))
    return len(H)-sum(v in H for u in H for v in g[u] if u<v)

def bound(d):
    return max(d, (3*d-5)//2)
# For even d, floor((3d-5)/2)=3d/2-3, odd=(3d-5)/2.

def extremal(m,odd):
    assert m>=1
    # Even: selected hub and pendant. Odd: selected hub and
    # length-three path y--b--l, with b marked, y,b selected.
    if odd:
        E=[(0,1),(1,2),(2,3)]; A={2}; D={0,1,2}; n=4
    else:
        E=[(0,1)];A=set();D={0,1};n=2
    for i in range(m):
        h,a,y,b,l=range(n,n+5);n+=5
        E.extend([(0,h),(h,a),(a,y),(y,b),(b,l)])
        A.update((a,b));D.update((y,b))
    g=tree(n,E)
    assert all(g[v]&D for v in range(n))
    return g,A,len(D)

def main():
    count=0
    for d in range(2,121):
        g=tree(2*d-1,[(v,v+1) for v in range(2*d-2)])
        A=set(range(1,2*d-2,2))
        assert dom(g)==d and components(g,A)==d
        count+=1
    for m in range(1,61):
        for odd in (False,True):
            g,A,d=extremal(m,odd)
            h=components(g,A)
            assert dom(g)==d
            assert d==2*m+2+odd and h==3*m+2*odd
            assert h<=bound(d)
            if h>d:
                delta=h-d
                assert d>=2*delta+5 and len(g)>=5*delta+9
                if odd:assert d==2*delta+5 and len(g)==5*delta+9
            count+=1
    print('PASS explicit sharp families:',count)
    if '--exhaustive' not in sys.argv:return
    import networkx as nx
    trees=markings=0; observed={}; maxh={}
    for n in range(3,15):
        for G in nx.nonisomorphic_trees(n):
            g=[set(G[v]) for v in range(n)]; d=dom(g)
            d2=[v for v in range(n) if len(g[v])==2]; trees+=1
            for k in range(len(d2)+1):
                for A in combinations(d2,k):
                    h=components(g,A); markings+=1
                    assert h<=bound(d),(n,d,A,h)
                    maxh[d]=max(h,maxh.get(d,0))
                    if h>d:
                        delta=h-d
                        assert d>=2*delta+5 and n>=5*delta+9,(n,d,A,h)
                        observed[delta]=min(n,observed.get(delta,n))
        print(n,trees,markings,observed,flush=True)
    print('PASS exhaustive:',trees,markings,'minimum orders',observed,'max h',maxh)
if __name__=='__main__':main()
