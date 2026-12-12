#!/usr/bin/env python3
"""Independent exact reachable-product review of Agent 80 gap-3 candidate.
Uses A102's parity-based gap construction, not A80's run generator or
transition logic. The parity construction and locality are Lean-proved.
"""
from gap_odd102 import gap_odd, local, build
from fractions import Fraction as Q
from itertools import combinations
s=3; states,edges,outputs,k=build(s,True); R=4*s+12
assert len(states)==176 and k==13
A=gap_odd(s,4*R+20,True)
assert A[:16]==[0,1,3,3,4,4,5,5,6,7,8,8,9,10,11,11]
ourco=[]
for j,q in enumerate(states):
    if isinstance(q,int):
        n=q
        if n>=6:
            assert A[n+1]-A[n]+A[n-2]-A[n-3]!=2 or (A[n]+A[n-3])%2==0
        ourco.append(None if n<7 else tuple(A[2*n+i]-A[n+1]-A[n-2] for i in [0,1]))
    else:
        ds=lambda u:q[R+u]
        # Every two-step interval has even left endpoint: parity branch
        # chooses the smaller value first, hence is the least branch.
        assert ds(0)+ds(-3)!=2 or (ds(-3)+ds(-2)+ds(-1))%2==0
        E=local(s,q[R-(2*s+4):R+s+4])
        ourco.append(tuple(E[i]-ds(0)-ds(-3) for i in [0,1]))
    assert ourco[-1] is None or all(x in [0,1] for x in ourco[-1])
print('all 176 states pass lexicographic branch and binary correction tests')
# A80's two published automata, exact manuscript blob 7677fb6e...
at=[(0,1),(2,3),(4,5),(6,7),(8,9),(10,11),(5,11),(12,8),(4,7),(8,9),(10,11),(5,11),(12,8)]
ado=[1,2,0,1,0,1,0,1,1,1,0,1,0]
ct=[(0,1),(2,3),(4,5),(6,7),(8,9),(10,11),(12,11),(7,8),(9,7),(8,9),(10,11),(12,11),(10,11)]
co=[None]*7+[(1,1),(0,0),(0,1),(1,1),(0,1),(0,0)]
for tab,ao,ours in [(at,ado,outputs),(ct,co,ourco)]:
    pairs=[(0,0)];seen=set(pairs)
    for i,j in pairs:
        assert ours[i]==ao[j],(i,j,ours[i],ao[j])
        for b in [0,1]:
            p=edges[i][b],tab[j][b]
            if p not in seen:seen.add(p);pairs.append(p)
    assert len(pairs)==176 and {j for _,j in pairs}==set(range(13))
    part=ao[:]
    while True:
        cls={};new=[]
        for j,(u,v) in enumerate(tab):
            t=(ao[j],part[u],part[v]);new.append(cls.setdefault(t,len(cls)))
        if len(set(new))==len(set(part)):
            assert len(set(new))==13;break
        part=new
    print('reachable product 176, all 13 states reachable and distinguishable')
# Independent rational check of the slope certificate and uniqueness of harmonic
# extension; two closed irreducible classes have positive stationary weights.
v=[Q(x,24) for x in [17,17,17,17,16,18,18,16,16,16,18,18,16]]
for i in range(13): assert 2*v[i]==v[at[i][0]]+v[at[i][1]]
for C,ws,target in [([4,7,8,9,12],[1,1,2,1,1],Q(2,3)),([5,10,11],[1,1,2],Q(3,4))]:
    w={c:Q(x,sum(ws)) for c,x in zip(C,ws)}
    assert all(set(at[i])<=set(C) for i in C)
    assert all(w[j]==sum(w[i]*Q(at[i].count(j),2) for i in C) for j in C)
    assert sum(w[i]*ado[i] for i in C)==target
    assert all(v[i]==target for i in C)
    for i in C:
        todo=[i];seen={i}
        for q in todo:
            for z in at[q]:
                if z not in seen:seen.add(z);todo.append(z)
        assert seen==set(C)
C=set([4,7,8,9,12,5,10,11]); reach=C.copy()
while True:
    nxt=reach|{i for i in range(13) if set(at[i])&reach}
    if nxt==reach:break
    reach=nxt
assert reach==set(range(13))
for slope,den,nums,ext in [(Q(5,7),168,[0,1,0,3,0,6,6,0,0,0,6,6,0],max),(Q(7,10),120,[0,-1,-2,0,-4,0,0,-4,-4,-4,0,0,-4],min)]:
    V=[Q(x,den) for x in nums]
    assert all(2*V[i]==ext(V[j],v[j]-slope+V[k]) for i,(j,k) in enumerate(at))
    assert v[0]-slope+V[1]==0
print('exact rational stationary and Bellman certificates PASS')
