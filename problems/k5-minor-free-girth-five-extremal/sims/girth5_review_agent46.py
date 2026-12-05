#!/usr/bin/env python3
"""Independent exact regression for Barát girth-five seed proof.
The analytic proof does not depend on these finite tests.
"""
from collections import deque
from functools import lru_cache


def graph(n, edges):
    g = [set() for _ in range(n)]
    for u,v in edges:
        if u == v or v in g[u]:
            raise ValueError('not simple')
        g[u].add(v); g[v].add(u)
    return g


def edges(g):
    return [(u,v) for u, adj in enumerate(g) for v in adj if u < v]


def connected(g, deleted=None):
    rem = set(range(len(g))) - {deleted}
    if not rem:
        return True
    queue = [rem.pop()]
    for v in queue:
        for w in g[v] & rem:
            rem.remove(w); queue.append(w)
    return not rem


def two_connected(g):
    return len(g) >= 3 and all(connected(g,v) for v in range(len(g)))


def girth(g):
    ans = float('inf')
    for root in range(len(g)):
        d = {root:0}; parent = {root:-1}; q = deque([root])
        while q:
            v = q.popleft()
            for w in g[v]:
                if w not in d:
                    d[w] = d[v]+1; parent[w] = v; q.append(w)
                elif parent[v] != w and parent[w] != v:
                    ans = min(ans,d[v]+d[w]+1)
    return ans


def fill_width(g, order):
    a = [set(row) for row in g]; width = 0
    for v in order:
        s = a[v].copy(); width=max(width,len(s))
        for w in s:
            a[w] = (a[w] | s) - {v,w}
        a[v].clear()
    return width


def complete_terminals(g,S):
    e=set(edges(g))
    for i,u in enumerate(S):
        for v in S[i+1:]:
            e.add(tuple(sorted((u,v))))
    return graph(len(g), sorted(e))


def attach(g,S):
    # Interior u,a,d,v,w, with terminals p,b,c.
    p,b,c=S; u,a,d,v,w=range(len(g),len(g)+5)
    e=edges(g)+[(u,p),(u,a),(u,d),(a,c),(a,v),(v,b),(d,b),(d,w),(w,c)]
    return graph(len(g)+5,e), [v,w,a,d,u]


def subdivide(g,uv):
    u,v=uv; ee=edges(g);ee.remove(tuple(sorted(uv)))
    return graph(len(g)+1,ee+[(u,len(g)),(v,len(g))])


def bound(n):
    if n<=3:return n-1
    if n==5:return 5
    if n==10:return 14
    return (9*n-21)//5


def require(c, label):
    if not c:raise RuntimeError(label)


# Independent labeled seeds and exact width-3 elimination orders in the completion.
seeds=[]
seeds.append((graph(4,[(0,1),(0,2),(0,3)]),(1,2,3),[0,1,2,3]))
# poles 0,1; paths 0-2-1, 0-3-5-1, 0-4-6-1
seeds.append((graph(7,[(0,2),(2,1),(0,3),(3,5),(5,1),(0,4),(4,6),(6,1)]),(2,3,4),[5,6,0,1,2,3,4]))
# K4 vertices 0,1,2,3; 01 and 23 unsubdivided.
seeds.append((graph(8,[(0,1),(2,3),(0,4),(4,2),(0,5),(5,3),(1,6),(6,2),(1,7),(7,3)]),(1,4,5),[6,7,0,4,1,5,2,3]))
# K3,3 with matched edges subdivided, extra path 0-9-10-1.
ee=[]
for i in range(3):
    for j in range(3):
        ee += [(i,6+i),(6+i,3+j)] if i==j else [(i,3+j)]
ee += [(0,9),(9,10),(10,1)]
seeds.append((graph(11,ee),(0,1,2),[9,10,6,7,8,3,4,5,0,1,2]))

count=0
for g,S,order in seeds:
    for k in range(13):
        n=len(g);m=len(edges(g))
        require(girth(g)>=5,'girth')
        require(m==bound(n),'edge count')
        require(all(v not in g[u] for i,u in enumerate(S) for v in S[i+1:]),'terminals')
        require(fill_width(complete_terminals(g,S),order)<=3,'width')
        require(n==4 or two_connected(g),'2-connectivity')
        if n>4:require(girth(g)==5,'exact girth')
        if n%5==4 and n>=9:
            # Subdivide a terminal edge, verify an order +1 width-three extremizer.
            uv=edges(g)[0]; h=subdivide(g,uv)
            require(two_connected(h) and girth(h)>=5,'subdivision')
            require(fill_width(h,[n]+order)<=3,'subdivision width')
            require(len(edges(h)) == (9*(n+1)-21)//5,'subdivision count')
        count+=1
        g,prefix=attach(g,S); order=prefix+order

# Wagner graph: independent complete elimination search for width <=3.
W=graph(8,[(i,(i+1)%8) for i in range(8)]+[(i,i+4) for i in range(4)])
@lru_cache(None)
def width_three(mask, a):
    if not mask:return True
    for i in range(8):
        if mask>>i&1 and a[i].bit_count()<=3:
            h=list(a); s=h[i]
            for j in range(8):
                if s>>j&1:h[j]=(h[j]|s)&~((1<<j)|(1<<i))
            h[i]=0
            if width_three(mask^(1<<i),tuple(h)):return True
    return False
require(not width_three(255,tuple(sum(1<<j for j in row) for row in W)), 'Wagner width lower')
P=graph(10,[(i,(i+1)%5) for i in range(5)]+[(5+i,5+(i+2)%5) for i in range(5)]+[(i,5+i) for i in range(1,5)])
require(len(edges(P))==14 and two_connected(P) and girth(P)==5,'Petersen-e')
# Explicit suppressed core Hamilton cycle, all remaining four edges diameters.
seq=[1,2,7,9,4,3,8,6]
core=set(edges(P))-{(0,1),(0,4),(5,7),(5,8)}|{(1,4),(7,8)}
expected={tuple(sorted((seq[i],seq[(i+1)%8]))) for i in range(8)}|{tuple(sorted((seq[i],seq[i+4]))) for i in range(4)}
require(core==expected,'Petersen-e core')
print(f'PASS: {count} rooted seed generations; all width-three completions, 2-connectivity and girth; residue-zero subdivisions')
print(f'PASS: Wagner width-three exclusion ({width_three.cache_info().currsize} states), exact Petersen-e core')
