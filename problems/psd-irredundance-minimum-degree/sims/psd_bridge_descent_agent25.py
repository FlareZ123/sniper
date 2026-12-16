#!/usr/bin/env python3
"""Literal PSD-closure diagnostic for endpoint-circuit descent."""
from collections import Counter
from itertools import combinations
import networkx as nx

def bits(s):
    while s:
        x = s & -s
        yield x.bit_length() - 1
        s ^= x

def data(G):
    n = len(G)
    V = (1 << n) - 1
    nb = [sum(1 << j for j in G[i]) for i in range(n)]
    def H(S):
        x = V ^ S
        for i in bits(S): x &= ~nb[i]
        return x
    def comps(S):
        while S:
            C = S & -S; Q = C
            while Q:
                x = Q & -Q; Q ^= x
                j = x.bit_length() - 1
                t = nb[j] & S & ~C
                C |= t; Q |= t
            S ^= C
            yield C
    cy = [0] * (V + 1)
    for S in range(1, V + 1):
        hit = 0
        for C in comps(S):
            for i in bits(V ^ S):
                t = nb[i] & C
                if t and t & (t - 1) == 0:
                    hit = t; break
            if hit: break
        cy[S] = cy[S ^ hit] if hit else S
    for S in range(1, V + 1):
        if cy[S] != S: continue
        for i in bits(S):
            x = 1 << i
            for j in bits(S & ~cy[S ^ x] & ~x):
                if cy[S ^ (1 << j)] & x: return None
    rk = [0] * (V + 1)
    for S in range(1, V + 1):
        rk[S] = S.bit_count() if cy[S] == 0 else rk[S ^ (cy[S] & -cy[S])]
    return V, nb, H, comps, cy, rk

def check(G):
    a = data(G)
    if a is None: return Counter()
    V, nb, H, comps, cy, r = a
    cnt = Counter(positive_bases=1)
    circuits = [s for s in range(1, V + 1) if cy[s] == s and r[s] == s.bit_count()-1]
    def close(S):
        return S | sum(1 << i for i in bits(V ^ S) if r[S | (1 << i)] == r[S])
    for u,v in G.edges():
        U,VV = 1 << u, 1 << v; X = U | VV
        def detour(S): return any(c & nb[u] and c & nb[v] for c in comps(S & ~X))
        ecs = [C for C in circuits if C & X == X]
        for C in ecs:
            cnt['endpoint_circuits'] += 1
            if detour(C): continue
            cnt['bridge_circuits'] += 1
            nb[u] ^= VV; nb[v] ^= U
            side = list(comps(C)); assert len(side)==2
            L = next(s for s in side if s & U); R = C ^ L
            nb[u] ^= VV; nb[v] ^= U
            I,J = L ^ U, R ^ VV
            O = H(C)
            assert H(L) == close(J | O)
            assert H(R) == close(I | O)
            assert H(I) == close(R | O)
            assert H(J) == close(L | O)
            cnt['bridge_orthogonal_identities'] += 4
            Z=close(I|J)
            for ti in bits(Z & ~(C | close(I) | close(J))):
                t=1<<ti; cnt['mixed_vertices'] += 1
                D=t | sum(1<<b for b in bits(I|J) if r[((I|J)^(1<<b))|t]==r[I|J])
                assert D in circuits and D&I and D&J
                choices = [1<<b for b in bits(D&I) if any(c&U and c&t for c in comps((L|t)^(1<<b)))]
                assert choices
                b=choices[0]
                B=((C^VV)^b)|t
                assert r[B]==B.bit_count()
                C2=VV | sum(1<<j for j in bits(B) if r[(B^(1<<j))|VV]==r[B])
                assert C2 in circuits and C2&X==X
                if C2.bit_count()==C.bit_count():
                    assert C2==(C^b)|t and detour(C2)
                    cnt['equal_size_detours']+=1
                else:
                    assert C2.bit_count()<C.bit_count()
                    cnt['strict_descents']+=1
        for A in range(1,V+1):
            if A&X!=X or cy[A]!=A or r[A]!=r[A^X]+1 or not detour(A):continue
            cnt['singleton_witnesses']+=1
            local=[C for C in ecs if C&A==C]
            assert local
            m=min(C.bit_count() for C in local)
            if not any(detour(C) for C in local):
                cnt['witnesses_without_local_circuit_detour']+=1
                assert r[A]>=m
                for C in local:
                    if C.bit_count()!=m:continue
                    nb[u]^=VV;nb[v]^=U
                    L=next(c for c in comps(C) if c&U);R=C^L
                    nb[u]^=VV;nb[v]^=U
                    assert close(C^X)&A == (close(L^U)|close(R^VV))&A
                    cnt['split_minimum_circuits']+=1
            if m==r[A]+1:
                assert any(detour(C) and C.bit_count()==m for C in local)
                cnt['spanning_minimum_witnesses']+=1
    return cnt

def cycle_branch(lengths):
    G=nx.Graph();o=0;labels=[]
    for m in lengths:
        G.add_edges_from((o+i,o+(i+1)%m) for i in range(m))
        B=[o+m,o+m+1];labels.append(B)
        for b in B:G.add_edges_from((b,o+i) for i in (0,1,m-1))
        o+=m+2
    for a,b in combinations(labels,2):G.add_edges_from((x,y) for x in a for y in b)
    return G

if __name__=='__main__':
    total=Counter()
    for G in nx.graph_atlas_g():
        if len(G)>=2 and nx.is_connected(G): total.update(check(G))
    print('atlas', dict(sorted(total.items())))
    for G in [nx.from_graph6_bytes(b'J@~OHz?Ge@?'),nx.from_graph6_bytes(b'H`^PHyG'),cycle_branch((4,4)),cycle_branch((4,5))]:
        c=check(G);assert c['positive_bases']==1
        print('larger',len(G),dict(sorted(c.items())))
        total.update(c)
    print('TOTAL',dict(sorted(total.items())))
    print('PASS')
