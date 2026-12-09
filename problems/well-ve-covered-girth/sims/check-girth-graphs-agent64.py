#!/usr/bin/env python3
"""Independent exact enumeration: direct vertex neighborhoods and single deletions.
No reliance on either author's edge masks or precomputed subset counts.
"""
from collections import Counter, deque
from itertools import combinations
W = [(0,1),(0,2),(3,4),(3,5),(6,7),(6,8),(6,9),(10,11),
     (10,12),(10,13),(1,4),(2,7),(2,11),(5,8),(5,12),(9,13)]
H = [(0,4),(4,1),(0,5),(5,6),(6,7),(7,8),(8,1),(0,2),
     (1,3),(2,9),(9,3),(2,10),(10,11),(11,12),(12,13),(13,3)]

def graph(n, edges):
    a = [set() for _ in range(n)]
    for u,v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v and v not in a[u]
        a[u].add(v); a[v].add(u)
    return a

def covered(a, s):
    return s.union(*(a[v] for v in s))

def isolating(a, s):
    c = covered(a, s)
    return all(a[v] <= c for v in range(len(a)) if v not in c)

def independent(a, s):
    return all(not (a[v] & s) for v in s)

def minimum_by_deletion(a, s):
    return isolating(a,s) and all(not isolating(a,s-{v}) for v in s)

def bfs(a, start, banned=None):
    dist = {start:0}; q = deque([start])
    while q:
        v = q.popleft()
        for w in a[v]:
            if banned and frozenset((v,w)) == banned: continue
            if w not in dist:
                dist[w] = dist[v]+1; q.append(w)
    return dist

def girth(a):
    # Removing a cycle edge and measuring a shortest alternative path is exact.
    return min((d[v]+1 for u in range(len(a)) for v in a[u] if u<v
                if v in (d:=bfs(a,u,frozenset((u,v))))), default=float('inf'))

def enumerate_all(n, edges):
    a = graph(n, edges)
    sizes, isizes, examples = Counter(), Counter(), {}
    for k in range(n+1):
        for tup in combinations(range(n),k):
            s = set(tup)
            if not minimum_by_deletion(a,s): continue
            sizes[k]+=1
            if independent(a,s): isizes[k]+=1
            examples.setdefault((k,independent(a,s)),tup)
    return len(bfs(a,0)), tuple(map(len,a)),girth(a),sizes,isizes,examples

if __name__ == '__main__':
    for name,n,E,expected in [('W',14,W,({4:109},{4:73},7)),('H',14,H,({4:89,5:8},{4:67},6)),
                              ('C7',7,[(i,(i+1)%7) for i in range(7)],({2:7},{2:7},7)),
                              ('C9',9,[(i,(i+1)%9) for i in range(9)],({3:30},{3:21},9))]:
        c,d,g,m,im,ex = enumerate_all(n,E)
        print(name, 'connected', c, 'degrees',d,'girth',g,'minimal',dict(m),'independent-minimal',dict(im),'examples',ex)
        assert c == n and min(d)>=2 and (dict(m),dict(im),g)==expected
    # Exhaust every cross-block contact, allowing 1 or 2 contacts to h; h has
    # 2 through 5 leaves to test the irrelevant-extra-leaf extension.
    # Show each legal configuration has a 4-set independent isolator by direct search.
    for r in range(2,6):
        E0=W+[(14,15+i) for i in range(r)]
        singles=[[(v,15+i)] for v in [7,8,9,11,12,13] for i in range(r)]
        doubles=[[(v,15+i),(w,15+j)] for v in [7,8,9] for w in [11,12,13] for i in range(r) for j in range(r)]
        legal=0
        for extra in singles+doubles:
            a=graph(15+r,E0+extra)
            if girth(a)<7: continue
            legal+=1
            assert any(independent(a,s:=set(t)) and isolating(a,s) for t in combinations(range(15+r),4)), (r,extra)
        print('attachment r=',r,'girth>=7 configurations:',legal)
    print('PASS')
