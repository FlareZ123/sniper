#!/usr/bin/env python3
"""Independent exact replay of Agent 2's six block and five cyclic-base certificates."""
from itertools import combinations

def check(n, edges, V, M, S, D, distinct=False):
    E={tuple(sorted(e)) for e in edges}
    assert set(D)==set(combinations(range(n),2))-E
    assert set(S)=={(u,v) for a,b in E for u,v in [(a,b),(b,a)]}
    for u in range(n):
        row=[V[u],M[u]]+[S[u,v] if tuple(sorted((u,v))) in E else D[tuple(sorted((u,v)))] for v in range(n) if v!=u]
        assert len(row)==n+1 and set(row)==set(range(n+1)), (n,u,row)
    for u,v in E:
        assert S[u,v]!=S[v,u]
    for u,v in D:
        assert V[u]!=V[v] and M[u]!=M[v]
    if distinct:
        assert len(set(S.values()))==len(S)

blocks=[
(4,1,[3,3,0,2],[2,2,3,0],[1,0],[5,4,4,5,1]),
(4,2,[2,2,0,0],[3,3,1,1],[1,0,3,2],[5,4,4,5]),
(6,1,[2,2,0,1,5,4],[5,5,4,2,3,1],[1,4],[7,4,6,3,3,6,7,0,5,1,6,0,7,2]),
(6,2,[2,2,4,4,1,3],[3,3,5,5,2,1],[5,4,0,1],[1,7,6,4,7,6,5,0,3,6,0,2,7]),
(6,3,[4,4,1,1,2,2],[5,5,0,0,3,3],[2,3,4,5,0,1],[3,6,1,7,7,2,6,0,5,6,7,4]),
(2,1,[3,0],[1,2],[2,3],[])]
for g,m,V,M,S,D in blocks:
    E=[(a,a+1) for a in range(1,2*m+1,2)]
    S=dict(zip([(u,v) for a,b in E for u,v in [(a,b),(b,a)]],S))
    D={**dict(zip([e for e in combinations(range(1,g+1),2) if e not in E],D)),**{(0,i):i-1 for i in range(1,g+1)}}
    check(g+1,E,[g]+V,[g+1]+M,S,D,True)
print("six local blocks PASS")
tuples={9:[(0,1,8,5),(2,6,7,4)],11:[(0,1,10,3,4,9),(2,8,7,5)],13:[(0,1,12,3,4,11),(5,2,8,6,7,10)],15:[(0,1,14,3,4,13),(6,5,7,2),(10,12,8,9)],17:[(0,1,16,3,4,15),(2,7,14,9,6,8),(11,12,10,5)]}
roles={
9:([0,0,4,6,8,1,4,5,7],[1,1,8,9,6,5,8,4,0]),
11:([1,1,4,6,2,10,11,3,4,7,0],[0,0,10,3,8,7,1,4,10,2,9]),
13:([1,1,10,6,8,10,11,4,3,13,7,2,0],[0,0,7,3,2,7,12,1,10,5,4,9,11]),
15:([0,0,4,6,8,11,11,12,1,3,5,7,5,2,13],[1,1,8,3,2,12,12,14,5,4,7,15,7,11,0]),
17:([0,0,4,3,8,10,14,4,16,1,5,6,6,9,11,2,15],[1,1,9,6,2,16,12,9,14,11,3,5,5,17,4,13,0])}
moves={9:[(3,4,"M"),(5,7,"V")],11:[(3,5,"V"),(4,6,"V"),(7,9,"V")],13:[(3,6,"V"),(4,7,"V"),(8,9,"V"),(10,11,"M")],15:[(2,4,"M"),(3,7,"V"),(8,9,"M"),(11,13,"V")],17:[(3,4,"V"),(5,8,"V"),(6,9,"M"),(10,14,"M"),(13,15,"M")]}
count=0
for n,T in tuples.items():
    E=set();P=set();S={}
    V,M=map(list,roles[n])
    for a,b,v,u,*tail in T:
        E.add(tuple(sorted((a,b))))
        P.update(tuple(sorted(e)) for e in [(b,v),(a,u)])
        if tail:P.add(tuple(sorted(tail)))
        S[a,b]=(a+u)%n;S[b,a]=2*b%n
    D={(a,b):n if (a,b) in P else (a+b)%n for a,b in combinations(range(n),2) if (a,b) not in E}
    check(n,E,V,M,S,D,True)
    for a,b,R in moves[n]:
        assert not any(a in e or b in e for e in E)
        c=D.pop((a,b)); role=V if R=="V" else M
        assert c not in role
        S[a,b]=c; S[b,a]=role[b]; role[b]=c; E.add((a,b))
        check(n,E,V,M,S,D, n==11 and len(E)==3)
        count+=1
print(f"five cyclic bases and {count} move prefixes PASS")
