#!/usr/bin/env python3
"""Independent exact sanity checks for the analytic Clebsch blow-up proof."""
from collections import Counter
from itertools import combinations
from math import comb

V = [v for v in range(32) if v.bit_count() % 2 == 0]
E = {(u,v) for u,v in combinations(V,2) if (u^v).bit_count() == 4}
N = {u:{v for v in V if (u^v).bit_count()==4} for u in V}
assert all(len(N[u]) == 5 for u in V)
assert all(len(N[u]&N[v]) == (0 if v in N[u] else 2) for u,v in combinations(V,2))
profiles = Counter()
max_independent = []
for mask in range(1,1<<len(V)):
    S = {v for i,v in enumerate(V) if mask>>i&1}
    deg = {v:len(N[v]&S) for v in S}
    edges = sum(deg.values())//2
    if edges==0:
        assert len(S)<=5
        if len(S)==5: max_independent.append(frozenset(S))
    if len(S)<3 or edges != len(S)-1: continue
    reached={next(iter(S))}
    while True:
        new=reached|set().union(*(N[v]&S for v in reached))
        if new==reached: break
        reached=new
    if reached==S:
        l=sum(d==1 for d in deg.values())
        profiles[l,len(S)-l]+=1
assert set(max_independent)=={frozenset(s) for s in N.values()}
assert {p for p in profiles if p[0]==5}=={(5,1)}
assert max(l+i for l,i in profiles)==9
assert profiles[4,5]>0
T={0,3,5,6,9,10,12,15,17}
expected={(0,15),(3,12),(5,10),(6,9),(6,17),(10,17),(12,17),(15,17)}
assert {e for e in E if set(e)<=T}==expected
for m in range(1,101):
    assert max(m*l+i for l,i in profiles)==max(5*m+1,4*m+5)
for r in (1,2,4,8,16,32,64,128):
    n=3*r+1
    assert sum(comb(n,j) for j in range(r+1))%2==1
    J=(1<<n)-1
    a,b,c=((1<<r)-1,((1<<r)-1)<<r,((1<<r)-1)<<(2*r))
    x,y,z=J^a,J^b,J^c
    C=[0,x,x^y,x^y^z,y^z,z]
    assert len(set(C))==6
    for i,j in combinations(range(6),2):
        assert ((C[i]^C[j]).bit_count()>=2*r+1) == ((j-i) in (1,5))
print('PASS: 65,535 subsets; 16 maximum independent neighborhoods; induced-tree profiles:',dict(sorted(profiles.items())))
print('PASS: exact 9-vertex witness, uniform formula m=1..100, odd degree and C6 constructions r=1..128 powers of two')
