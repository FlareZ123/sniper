#!/usr/bin/env python3
"""Independent exact diagnostic for weighted-core cyclotomic face-hull bound."""
from fractions import Fraction
from itertools import product
import math
import random
import networkx as nx


def components(vertices, edges):
    p = {v: v for v in vertices}
    def root(v):
        while p[v] != v:
            p[v] = p[p[v]]
            v = p[v]
        return v
    for a,b in edges:
        p[root(a)] = root(b)
    groups = {}
    for v in vertices:
        groups.setdefault(root(v), []).append(v)
    return list(groups.values())


def val(n, l):
    a=0
    while n % l == 0:
        n//=l; a+=1
    return a


def phi_pow(l, b):
    return 1 if b==0 else (l-1)*l**(b-1)


def verify_core(edges,w,n):
    V = tuple(range(len(w)))
    m=sum(w); r=n-1
    deg=[0]*len(w); out=[0]*len(w)
    for a,b in edges:
        deg[a]+=1; deg[b]+=1; out[a]+=1
    I=sum(d>=2 for d in deg); C=max(0,I-1)
    ex=[w[v]+m*r*(1-out[v]) for v in V]
    assert sum(ex)==m*n
    G=nx.Graph(); G.add_nodes_from(V); G.add_edges_from(edges)
    cuts=[]
    for a,b in edges:
        G.remove_edge(a,b)
        X=nx.node_connected_component(G,a)
        s=sum(w[v] for v in X)
        assert s==sum(ex[v] for v in X)
        cuts.append(s)
        G.add_edge(a,b)
    levels=[]
    for l in (2,3,5,7,11,13,17,19):
        if m%l: continue
        u=val(m,l); m0=m//l**u
        for k in range(1,n+1):
            if n%k: continue
            v=val(k,l); k0=k//l**v
            for b in range(u):
                R=m0*k0*l**b; L=l**(u-b)
                e=sum(s%R==0 for s in cuts)
                levels.append((R,L,e))
    if not levels: return 0,0,0,0
    eligible=faces=zero_hulls=0
    worst=0
    for mask in range(1<<len(V)):
        Z={v for v in V if (mask>>v)&1}
        S=set(V)-Z
        if not S or any(a in Z and b in S for a,b in edges): continue
        B0=components(Z,[(a,b) for a,b in edges if a in Z and b in Z])
        E=[(a,b) for a,b in edges if a in S and b in S]
        for choose in range(1<<len(E)):
            B1=components(S,[e for j,e in enumerate(E) if (choose>>j)&1])
            g=len(B1); z=len(B0); faces+=1
            D=math.gcd(*(sum(ex[v] for v in B) for B in B1))
            B=B1+B0
            idx={v:j for j,block in enumerate(B) for v in block}
            T=nx.Graph(); T.add_nodes_from(range(len(B)))
            T.add_edges_from((idx[a],idx[b]) for a,b in edges if idx[a]!=idx[b])
            assert nx.is_tree(T)
            if z>=2:
                H=set().union(*(nx.shortest_path(T,g,j) for j in range(g+1,g+z)))
                h=sum(i<g for i in H)
                assert h<=I
                assert sum(1 for a,b in T.edges if not(a in H and b in H))==g-h
                zero_hulls+=1
            else:
                h=0
            for R,L,e in levels:
                if D%R: continue
                eligible+=1
                assert g-1-e <= min(C,L-2),(edges,w,n,R,L,e,B1,B0)
                if z<=1: assert e>=g-1
                else:
                    assert e>=g-h and g<=L-1 and h<=I
                worst=max(worst,g-1-e)
    return faces,eligible,zero_hulls,worst


def main():
    rng=random.Random(531981)
    total=[0,0,0,0]; cores=instances=0
    for t in range(3,8):
        for G in nx.nonisomorphic_trees(t):
            E=list(G.edges())
            for choice in product((False,True),repeat=len(E)):
                edges=[(a,b) if c else (b,a) for (a,b),c in zip(E,choice)]
                if any(G.degree(a)==1 for a,b in edges):continue
                cores+=1
                for w in [[1]*t,[rng.randint(1,6) for _ in range(t)]]:
                    for n in (2,3,4,6):
                        instances+=1
                        a=verify_core(edges,w,n)
                        for i in range(3):total[i]+=a[i]
                        total[3]=max(total[3],a[3])
    count=0
    for l in (2,3,5,7,11,13):
        for u,v,C in product(range(1,11),range(4),range(101)):
            finite=sum(Fraction(min(C,l**(u-b)-2)*phi_pow(l,b),phi_pow(l,u+v)) for b in range(u))
            coarse=Fraction(1,l**v)*(Fraction(l-2,l)+Fraction(C,l*(l-1)))
            assert finite<=coarse
            if v==0 and finite>=1:assert C>=2*(l-1)
            count+=1
    print(f'PASS {cores} oriented core types, {instances} weighted/rank instances, {total[0]} faces, {total[1]} eligible face-level pairs, {total[2]} multiple-zero hulls, max excess {total[3]}, {count} exact valuation bounds')


if __name__=='__main__':main()
