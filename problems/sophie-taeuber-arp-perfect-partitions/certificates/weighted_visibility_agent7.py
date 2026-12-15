"""Finite diagnostics for the abstract obstruction in weighted visibility.
The manuscript proves the family for every k >= 4; this checks its formulas.
Axial unit directions: (1,0), (0,1), (1,1).
"""
from collections import defaultdict
from math import sqrt

def patch(k):
    V=set(); E=set(); triangles=set()
    def edge(a,b): E.add(tuple(sorted((a,b))))
    for i in range(k):
        x=i*(k+2)
        V.update((x+a,b) for a in range(k+1) for b in range(k+1))
        for a in range(k+1):
            for b in range(k+1):
                u=(x+a,b)
                if a<k: edge(u,(x+a+1,b))
                if b<k: edge(u,(x+a,b+1))
                if a<k and b<k:
                    w=(x+a+1,b+1); edge(u,w)
                    triangles.add(tuple(sorted((u,(x+a+1,b),w))))
                    triangles.add(tuple(sorted((u,(x+a,b+1),w))))
        if i+1<k:
            u=(x+k,0); v=(x+k+1,0); w=(x+k+2,0)
            V.add(v); edge(u,v); edge(v,w)
    return V,E,triangles

def check(k):
    V,E,F=patch(k)
    assert len(V)==k*(k+1)**2+k-1
    assert len(F)==2*k**3
    assert len(V)-len(E)+len(F)==1
    for a,b,c in F:
        assert all(tuple(sorted(t)) in E for t in ((a,b),(a,c),(b,c)))
        assert abs((b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]))==1
    on_triangle={tuple(sorted(t)) for a,b,c in F for t in ((a,b),(a,c),(b,c))}
    bridges=E-on_triangle
    assert len(bridges)==2*(k-1)
    adj=defaultdict(list)
    for u,v in on_triangle: adj[u].append(v);adj[v].append(u)
    sizes=[]; seen=set()
    for v in V:
        if v in seen: continue
        q=[v];seen.add(v); s=0
        for w in q:
            s+=1
            for u in adj[w]:
                if u not in seen:seen.add(u);q.append(u)
        sizes.append(s)
    assert sorted(sizes)==[1]*(k-1)+[(k+1)**2]*k
    P=2*len(E)-3*len(F)
    assert P==4*k*k+4*(k-1)
    assert 4*k*sqrt(k)+2*(k-1)*sqrt(2)+6*sqrt(k)<25*sqrt(len(V))
    return len(V),P,len(F)

if __name__=='__main__':
    for k in range(4,17):print(k,*check(k))
    print('PASS abstract cubic patch diagnostics')
