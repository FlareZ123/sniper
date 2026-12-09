#!/usr/bin/env python3
"""Exact enumeration of disconnected cyclic unit cores of total rank >=3."""
from itertools import combinations, permutations
from collections import Counter

def e(a,b):return tuple(sorted((a,b)))
def degree(n,H):return [sum(a==i or b==i for a,b in H) for i in range(n)]
def connected(n,H):
    seen={0}
    while True:
        new=seen|{b for a,b in H if a in seen}|{a for a,b in H if b in seen}
        if new==seen:return len(seen)==n
        seen=new

def canon(n,H):return min(tuple(sorted(e(p[a],p[b]) for a,b in H)) for p in permutations(range(n)))
def ps(H,n):return [p for p in permutations(range(n)) if tuple(sorted(e(p[a],p[b]) for a,b in H))==H]

def attach(H,deficits):
    """H expands one vertex of K4. Attach second vertex as triangle and leave 2 singleton vertices."""
    n=len(deficits);T=((n,n+1),(n,n+2),(n+1,n+2));B=tuple(sorted(H+T));C=(n+3,n+4)
    ports=tuple(i for i,d in enumerate(deficits) for _ in range(d));assert len(ports)==3
    # quotient neighbors are triangle, singleton A, singleton B. Triangle permutations independent.
    P=[p for p in ps(H,n) if all(deficits[i]==deficits[p[i]] for i in range(n))]
    A=set(permutations(ports))
    keys={min(tuple(p[i] for i in q[:1]+tail) for p in P for tail in (q[1:],q[1:][::-1])) for q in A}
    covered=set()
    for a,b,c in sorted(keys):
        O={tuple(p[i] for i in (a,b,c)) for p in P}|{tuple(p[i] for i in (a,c,b)) for p in P}
        assert not covered&O;covered.update(O)
        E=tuple(sorted((e(a,n),e(b,C[0]),e(c,C[1]),e(n+1,C[0]),e(n+2,C[1]),C)))
        yield B,E,len(O)
    assert covered==A

rows=[]
D=((0,1),(0,2),(0,3),(1,2),(1,3))
# Rank2 core on 4 vertices with all excess 1 in that core, canonical excess vertex.
P=ps(D,4); reps={min(p[i] for p in P) for i in range(4)}; assert reps=={0,2}
for i in sorted(reps):
    ds=degree(4,D);deficits=[3+(j==i)-d for j,d in enumerate(ds)]
    for H,E,size in attach(D,deficits):rows.append((9,H,E,'diamond',size))
# Rank2 core on 5 vertices with six edges and max degree 3; all labelled graphs.
E5=list(combinations(range(5),2));labelled={H for H in combinations(E5,6) if max(degree(5,H))<=3 and connected(5,H)}
keys={canon(5,H) for H in labelled};covered=set()
for D in sorted(keys):
    O={tuple(sorted(e(p[a],p[b]) for a,b in D)) for p in permutations(range(5))}
    assert not covered&O;covered.update(O)
    for H,E,size in attach(D,[3-d for d in degree(5,D)]):rows.append((10,H,E,'rank2-on5',size))
assert covered==labelled
print('rank2-on5 labelled cores',len(labelled),'unlabelled',len(keys),'port-expanded templates',sum(x[3]=='rank2-on5' for x in rows))
# Three rank1 components, all triangles. Expand three vertices of K4.
T=tuple((a,b) for i in range(3) for a,b in combinations(range(3*i,3*i+3),2))
E=((0,3),(1,6),(2,9),(4,7),(5,9),(8,9));rows.append((10,T,E,'3triangles',1))
rows.sort(key=lambda t:(t[0],t[1],t[2]))
with open('templates-unitrank3.txt','w') as f:
    for i,(v,H,E,name,size) in enumerate(rows):
        assert len(E)==6 and len(H)+6==v+5
        tau=sum(all(x in H for x in combinations(t,2)) for t in combinations(range(v),3))
        print(i,v,len(H),tau,6,*(x for ed in H+E for x in ed),file=f)
print('TOTAL',len(rows),Counter(t[3] for t in rows))
for i,(v,H,E,name,size) in enumerate(rows):print(i,name,H,E,'port orbit',size)
