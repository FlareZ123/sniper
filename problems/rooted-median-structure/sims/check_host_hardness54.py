#!/usr/bin/env python3
"""Finite diagnostics for the seven-internal-vertex hardness gadget and rounding.
The reduction itself is proved analytically. No third-party packages.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
import random
from check_coarse_clamp54 import actual_medicos, isometric_cube
from check_connected_cover54 import exact_cover, star_locus

GADGET_TRIANGLES=((0,1,2),(3,4,5),(3,6,7),(1,4,6),(2,5,7))
GADGET_EDGES={tuple(sorted(e)) for T in GADGET_TRIANGLES for e in combinations(T,2)}


def triangles(n,E):
    return [T for T in combinations(range(n),3) if all(e in E for e in combinations(T,2))]


def exact_tri_cover(n,E,demand):
    T=triangles(n,E)
    at=[[U for U in T if j in U] for j in range(n)]
    @lru_cache(None)
    def go(v):
        if not any(v):return True
        avail=lambda j:[U for U in at[j] if all(v[k] for k in U)]
        choices=min((avail(j) for j in range(n) if v[j]),key=len)
        for U in choices:
            a=list(v)
            for k in U:a[k]-=1
            if go(tuple(a)):return True
        return False
    return go(tuple(demand))


def add_gadgets(n,E):
    F=set(E)
    for i in range(n):
        p=[i]+list(range(n+7*i,n+7*i+7))
        F.update(tuple(sorted((p[a],p[b]))) for a,b in GADGET_EDGES)
    return 8*n,F


def test_gadget():
    assert all(not all(e in GADGET_EDGES for e in combinations(K,2)) for K in combinations(range(8),4))
    assert [sum(j in T for T in GADGET_TRIANGLES) for j in range(8)]==[1]+[2]*7
    assert [sum(j in e for e in GADGET_EDGES) for j in range(8)]==[2]+[4]*7
    assert [exact_tri_cover(8,GADGET_EDGES,[k]+[2]*7) for k in range(3)]==[False,True,False]
    rng=random.Random(541210);count=0;yes=0
    for n in (3,6,9):
        # Random tripartite original graphs, plus complete tripartite graph.
        P=[(i,j) for i,j in combinations(range(n),2) if i%3!=j%3]
        Es=[set(P)] + [{e for e in P if rng.random()<p} for p in (0.25,0.5,0.75,0.9) for _ in range(8)]
        for E in Es:
            expected=exact_tri_cover(n,E,[1]*n)
            N,F=add_gadgets(n,E)
            actual=exact_tri_cover(N,F,[2]*N)
            assert actual==expected
            if all(any(j in T for T in triangles(n,E)) for j in range(n)):
                for j in range(N):
                    assert 1+sum(j in e for e in F)+sum(j in T for T in triangles(N,F))>=7
            count+=1;yes+=expected
    print('gadget: K4-free, exact port multiplicity,',count,'independent triangle-cover reductions,',yes,'YES PASS')


def test_bad_square_charge():
    # S is the path 00--10--11 with each heavy block of rank two.
    # Hull is the full product of two squares, not the mandatory square tree.
    # Four obstruction tags are intentionally placed outside the mandatory
    # square tree, two per axis. A fifth canonical tag rules out root 01.
    base=set(range(16));S={0,3,15}
    tags=[{12,13,15},{12,14,15},{0,4,12},{0,8,12},{0,1,3,7,15}]
    F=base|{x|(1<<(4+q)) for q,T in enumerate(tags) for x in T}
    assert isometric_cube(F,9) and set(actual_medicos(F))==S
    B={0,1,2,3,7,11,15}
    bad=[set(range(12,16)),{0,4,8,12}]
    union=set.union(*bad)
    assert len(union)==7 and len(union&B)==2 and len(union-B)==5
    assert len(union-B)>4 # four selected bad incidences
    assert len(F)>=len(B)+4*2+2
    print('mixed hull:',len(F),'actual vertices; 4 bad incidences charged by 5 distinct base vertices PASS')

if __name__=='__main__':
    test_gadget()
    test_bad_square_charge()
