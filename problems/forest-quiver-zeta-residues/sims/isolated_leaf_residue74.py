#!/usr/bin/env python3
"""Exact diagnostics for unique maximal-component connected-ideal residues.

Requires networkx and sympy. These finite tests are not proof premises.
"""
from collections import Counter
from functools import lru_cache
from math import gcd
from random import Random
import networkx as nx
from sympy import isprime, primitive_root, factorint


def cases(T, arcs, weights, rank):
    n = len(weights)
    allmask = (1 << n) - 1
    r, M = rank-1, sum(weights)
    s = sum(T.degree(v) == 1 for v in T)
    es = [weights[v] + M*r*(1-sum(a==v for a,b in arcs)) for v in range(n)]
    def bits(S): return [v for v in T if S >> v & 1]
    def mass(S): return sum(weights[v] for v in bits(S))
    def exp(S): return sum(es[v] for v in bits(S))
    def components(S):
        return tuple(sum(1<<v for v in C) for C in nx.connected_components(T.subgraph(bits(S))))
    ideals = [S for S in range(1, allmask+1) if all(not(S>>b&1) or S>>a&1 for a,b in arcs)]
    conn = [S for S in ideals if len(components(S)) == 1]
    comp = {S:components(S) for S in ideals}
    maximal = [S for S in conn if S != allmask and len(components(allmask^S)) == s]
    freq = Counter(mass(S) for S in maximal)
    nonsinks = sum(1<<v for v in T if T.degree(v)>1)
    assert nonsinks in maximal and freq[mass(nonsinks)] == 1
    common = maximal[0]
    for S in maximal: common &= S
    assert common in maximal and freq[mass(common)] == 1
    for S in maximal:
        C = components(allmask^S)
        assert len(C)==s and all(sum(T.degree(v)==1 for v in bits(B))==1 for B in C)
        for B in C:
            assert all(T.degree(v)<=2 for v in bits(B))
            assert sum(1 for a,b in arcs if S>>a&1 and B>>b&1)==1
        assert -exp(S) == r*(s-1)*M-mass(S)
    # Each unique high denominator: independently evaluate its exact residue
    # by recursive support decomposition, not compatible-family factorization.
    checked = 0
    for I in maximal:
        if freq[mass(I)] != 1: continue
        K = -exp(I)
        assert (r*(s-1)-1)*M < K < r*(s-1)*M
        assert all(exp(S)%K != 0 for S in conn if S!=I)
        ell=K+1
        while not isprime(ell): ell+=K
        z=pow(int(primitive_root(ell)),(ell-1)//K,ell)
        assert pow(z,K,ell)==1 and all(pow(z,K//p,ell)!=1 for p in factorint(K))
        Z={S:pow(z,-exp(S),ell) for S in conn}
        def inv(a): return pow(a%ell,-1,ell)
        @lru_cache(None)
        def support(C):
            """Return formal (regular placeholder, scaled pole coefficient)."""
            u,v=1,0
            for D in ideals:
                if D==C or D&C!=D: continue
                a,b=1,0
                for B in comp[D]:
                    e,f=support(B)
                    assert not (b and f)
                    a,b=a*e*Z[B]%ell,(a*f+b*e)*Z[B]%ell
                u,v=(u+a)%ell,(v+b)%ell
            if C==I:
                assert v==0
                return 0,u
            return u*inv(1-Z[C])%ell,v*inv(1-Z[C])%ell
        actual=(1-Z[allmask])*support(allmask)[1]%ell
        # Edge variables on I: the z_I=1 identity.
        expected=(1-Z[allmask])%ell
        H=T.subgraph(bits(I)).copy()
        for a,b in arcs:
            if not (I>>a&1 and I>>b&1): continue
            H.remove_edge(a,b)
            tail=sum(1<<v for v in nx.node_connected_component(H,a))
            H.add_edge(a,b)
            expected=expected*inv(1-Z[tail])%ell
        # Outward path components: all attached prefixes, including full path.
        for C in components(allmask^I):
            a,b=next((a,b) for a,b in arcs if I>>a&1 and C>>b&1)
            P=0
            while True:
                P|=1<<b
                expected=expected*inv(1-pow(z,-exp(P),ell))%ell
                nxt=[v for u,v in arcs if u==b and C>>v&1]
                if not nxt: break
                assert len(nxt)==1
                b=nxt[0]
        assert actual==expected and actual!=0,(T.edges(),arcs,weights,rank,I,K,ell,actual,expected)
        checked+=1
    return checked


def arithmetic():
    # Necessary finite-field isolation alternatives, conditional on a zero.
    # Enumerate primitive-order possibilities at small M,f. The Zsigmondy
    # exception at order 6 is possible only for the listed three profiles.
    tests=0; exc=set()
    for M in range(4,151):
        for f in range(1,17):
            g=gcd(M,f); d=M//g; a=f//g
            for B in range(1,9):
                for W in range(1,M):
                    K=B*M+W; h=gcd(K,d); t=K//h; v=d//h; order=a*t
                    assert gcd(t,v)==1 and order*M==f*v*K
                    assert f*v>=2 and order>2*B
                    if order==6:
                        assert B==1 and (f, W*5==M, W*2==M) in [(1,True,False),(4,False,True),(5,True,False)]
                        exc.add((f,W*5==M,W*2==M))
                    # If a prime of exact order 'order' is forced to divide d,
                    # check the full primary part of the largest prime of d.
                    if d>1 and any((p-1)%order==0 for p in factorint(d)):
                        P=max(factorint(d)); H=P**factorint(d)[P]
                        assert P>2*B and P>f and H<=h and K%H==0 and W%H==0
                        assert len(factorint(M))>=2
                    tests+=1
    assert len(exc)==3
    return tests


def main():
    rng=Random(741208); count=0; shapes=0
    for nv in range(4,10):
        for T in nx.nonisomorphic_trees(nv):
            if sum(T.degree(v)==1 for v in T)<3: continue
            fixed=[]; free=[]
            for a,b in T.edges():
                if T.degree(a)==1: fixed.append((b,a))
                elif T.degree(b)==1: fixed.append((a,b))
                else: free.append((a,b))
            for k in range(1<<len(free)):
                arcs=fixed+[(b,a) if k>>i&1 else (a,b) for i,(a,b) in enumerate(free)]
                if any(T.degree(v)>1 and all(a!=v for a,b in arcs) for v in T): continue
                shapes+=1
                for j in range(2):
                    ws=[rng.randint(1,12) for _ in T] if j else [1]*nv
                    count+=cases(T,arcs,ws,rng.randint(2,5))
    print(f'PASS {shapes} oriented tree shapes, {count} exact isolated-pole residues; {arithmetic()} scalar arithmetic cases')

if __name__=='__main__': main()
