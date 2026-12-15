#!/usr/bin/env python3
"""Exact finite checks for Agent12's sparse transition graph expansion.
Only degree <=3 coefficients are needed; enumerate occupied subsets of size <=3.
No random simulation, third-party library, or floating-point threshold.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb

def poly(vertices, edges, loops=()):
    vertices = tuple(vertices)
    loops = set(loops)
    n = len(vertices)
    result = [0] * 4
    for k in range(min(n, 3) + 1):
        count = 0
        for ss in combinations(vertices, k):
            s = set(ss)
            if s & loops or any(a in s and b in s for a, b in edges):
                continue
            count += 1
        for j in range(k, min(n, 3) + 1):
            result[j] += count * (-1)**(j-k) * comb(n-k, j-k)
    return result

def log_coeff(p):
    assert p[0] == 1
    _, a, b, c = map(F, p)
    return (a, b-a*a/2, c-a*b+a*a*a/3)

def degree(vertices, edges):
    d = dict.fromkeys(vertices, 0)
    for a,b in edges:
        d[a] += 1
        d[b] += 1
    return d

def wt(vertices, edges):
    d = degree(vertices, edges)
    w = sum(v*(v-1)//2 for v in d.values())
    t = sum((a,b) in edges and (a,c) in edges and (b,c) in edges
            for a,b,c in combinations(vertices,3))
    return w,t

def check_log(vertices, edges, loops):
    L = set(loops)
    free = tuple(v for v in vertices if v not in L)
    E = {(a,b) for a,b in edges if a not in L and b not in L}
    w,t = wt(free,E)
    observed = log_coeff(poly(vertices,edges,L))
    expected = (-len(L), -len(E)-F(len(L),2), w-t-F(len(L),3))
    assert observed == expected, (vertices, edges, L, observed, expected)

def check_influence(vertices, edges, loops, i):
    L = set(loops)
    rest = tuple(v for v in vertices if v != i)
    E = {(a,b) for a,b in edges if i not in (a,b)}
    nbr = {b if a==i else a for a,b in edges if i in (a,b)}
    q0 = poly(rest,E,L-{i})
    if i in L:
        q1 = [0]*4
        assert q1[0]-q0[0] == -1
    else:
        q1 = poly(rest,E,L|nbr)
        assert q1[0]-q0[0] == 0
        assert q1[1]-q0[1] == -len(nbr-L)

def graphs(N):
    V=tuple(range(N+1))
    out=[]
    for s in range(2*N+1):
        E={(i,s-i) for i in V if i<s-i<=N}
        L={s//2} if s%2==0 else set()
        assert len(E)==(min(s,2*N-s)+1)//2
        out.append(('S',s,E,L))
    for d in range(1,N+1):
        E={(i,i+d) for i in range(N+1-d)}
        assert len(E)==N+1-d
        out.append(('D',d,E,set()))
    return V,out

def main():
    log_count=influence_count=pair_count=0
    for n in range(1,6):
        V=tuple(range(n))
        possible=list(combinations(V,2))
        for mask in range(1<<len(possible)):
            E={e for j,e in enumerate(possible) if mask>>j&1}
            for L in [set()]+[{v} for v in V]:
                check_log(V,E,L)
                log_count += 1
                for i in V:
                    check_influence(V,E,L,i)
                    influence_count += 1
    for N in range(1,17):
        V, labels=graphs(N)
        for i in V:
            for kind in ('S','D'):
                assert sum(degree(V,E)[i] for k,_,E,_ in labels if k==kind)==N
        for (k,s,E,L),(h,d,G,M) in combinations(labels,2):
            overlap=len(E&G)
            assert overlap <= (k!=h)
            assert not L&M
            wu,tu=wt(V,E|G)
            w1,t1=wt(V,E)
            w2,t2=wt(V,G)
            mix=tu-t1-t2
            if k==h=='S':
                assert mix==0
            elif k!=h:
                assert mix<=1
            elif max(s,d)!=2*min(s,d):
                assert mix==0
            cross=sum(degree(V,E)[i]*degree(V,G)[i] for i in V)
            if overlap==0:
                assert wu-w1-w2==cross
            else:
                assert abs(wu-w1-w2-cross)<=8
            # Exact log difference before adding loops, not just wedge arithmetic.
            # n<=8 keeps this exhaustive coefficient extraction inexpensive.
            if N<=7:
                l1=log_coeff(poly(V,E))
                l2=log_coeff(poly(V,G))
                lu=log_coeff(poly(V,E|G))
                assert tuple(a-b-c for a,b,c in zip(lu,l1,l2)) == (0,overlap,wu-w1-w2-mix)
                check_log(V,E|G,L|M)
            pair_count+=1
    print(f"PASS: {log_count} exact log expansions; {influence_count} exact influence checks; {pair_count} literal union pairs")
if __name__=="__main__":
    main()
