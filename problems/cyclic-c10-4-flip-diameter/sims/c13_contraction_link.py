"""C(13,4) fixed witness certificate; Python 3.10+, stdlib only.
C12 distance-42 premise: ../im-results/c12-certificate-agent50.cpp.
"""
from itertools import combinations
from collections import deque

A = [(0,2,10),(0,2,11),(0,3,9),(0,3,10),(0,3,11),(0,4,9),(0,4,10),(0,4,11),(0,5,7),(0,5,8),(0,5,9),(0,6,8),(0,6,9),(1,3,9),(1,3,10),(1,4,9),(1,5,7),(1,5,8),(1,5,9),(2,4,6),(2,4,7),(2,4,8),(2,4,9),(2,5,7),(2,5,8),(2,5,9),(4,9,12),(4,10,12),(5,9,11),(5,9,12),(5,10,12),(6,8,10),(6,8,11),(6,8,12),(6,9,11),(6,9,12)]
B = [(0,2,4),(0,7,11),(0,8,10),(0,8,11),(1,4,12),(1,5,12),(1,6,12),(1,7,11),(1,7,12),(1,8,10),(1,8,11),(2,4,12),(2,5,12),(2,6,12),(2,7,11),(2,7,12),(2,8,10),(2,8,11),(3,5,11),(3,5,12),(3,6,10),(3,6,11),(3,6,12),(3,7,9),(3,7,10),(3,7,11),(3,7,12),(3,8,10),(3,8,11),(4,6,10),(4,6,11),(4,7,9),(4,7,10),(5,7,9),(5,7,10),(8,10,12)]
A12 = [(0,2,8),(0,2,9),(0,2,10),(0,3,8),(0,3,9),(0,3,10),(0,4,6),(0,4,7),(0,4,8),(0,5,7),(0,5,8),(1,3,5),(1,3,6),(1,3,7),(1,3,8),(1,4,6),(1,4,7),(1,4,8),(3,8,11),(3,9,11),(4,8,10),(4,8,11),(4,9,11),(5,7,9),(5,7,10),(5,7,11),(5,8,10),(5,8,11)]
B12 = [(0,6,10),(0,7,9),(0,7,10),(1,3,11),(1,4,11),(1,5,11),(1,6,10),(1,6,11),(1,7,9),(1,7,10),(2,4,10),(2,4,11),(2,5,9),(2,5,10),(2,5,11),(2,6,8),(2,6,9),(2,6,10),(2,6,11),(2,7,9),(2,7,10),(3,5,9),(3,5,10),(3,6,8),(3,6,9),(4,6,8),(4,6,9),(7,9,11)]

def separated(t,n):
    return all(b-a>=2 for a,b in zip(t,t[1:])) and n+t[0]-t[-1]>=2

def crosses(a,b):
    def alt(a,b):
        return all(x<y for x,y in zip(a,b)) and all(b[i]<a[i+1] for i in range(len(a)-1))
    return alt(a,b) or alt(b,a)

def verify(T,n,k):
    assert len(T)==len(set(T))==k
    assert all(tuple(sorted(t))==t and all(0<=i<n for i in t) and separated(t,n) for t in T)
    assert not any(crosses(a,b) for a,b in combinations(T,2))

def contraction(T):
    images={tuple(max(0,i-1) for i in t) for t in T}
    return {t for t in images if separated(t,12)}

def link(T):
    T=set(T)
    triangles=[tri for tri in combinations(range(2,13),3)
               if all(t in T for t in combinations((0,1)+tri,3) if separated(t,13))]
    assert len(triangles)==9
    edges={e for tri in triangles for e in combinations(tri,2) if separated(e,11)}
    assert len(edges)==8 and not any(crosses(a,b) for a,b in combinations(edges,2))
    return frozenset(edges)

def polygon_distance(X,Y):
    all_edges=[e for e in combinations(range(2,13),2) if separated(e,11)]
    dist={X:0};queue=deque([X])
    while queue:
        s=queue.popleft()
        for e in all_edges:
            if e in s: continue
            bad=[f for f in s if crosses(e,f)]
            if len(bad)!=1: continue
            t=(s-{bad[0]})|{e}
            if t not in dist:
                dist[t]=dist[s]+1;queue.append(t)
    assert len(dist)==4862
    return dist[Y]

if __name__=='__main__':
    verify(A,13,36);verify(B,13,36);verify(A12,12,28);verify(B12,12,28)
    assert contraction(A)==set(A12) and contraction(B)==set(B12)
    x,y=link(A),link(B)
    print('links:',sorted(x),sorted(y))
    d=polygon_distance(x,y)
    assert d==12
    p=[sum(v in t for t in A+B) for v in range(13)]
    print('polygon link distance:',d,'combined incidences:',p)
    print('C13 pair lower bound:',42+d,'fan upper bound:',72-max(p))
    assert 42+d==72-max(p)==54
