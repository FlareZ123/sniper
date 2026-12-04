#!/usr/bin/env python3
"""Exact rank-oracle replay of the two-circuit pivot lemma on literal PSD duals."""
from itertools import combinations
from collections import Counter
from random import Random
import networkx as nx
from psd_defect_recovery_agent25 import literal, bits, BASE

def fundamental(r,B,x):
    assert r[B]==B.bit_count() and not B&x and r[B|x]==r[B]
    return x|sum(b for b in bits(B) if r[(B^b)|x]==r[B])

def check(n,edges,rng,counts):
    data=literal(n,edges)
    if data is None: return
    g,V,H,co,cyc,r=data
    counts['positive graphs']+=1
    candidates=[b for b in range(1,V+1) if b.bit_count()>=3 and r[b]==b.bit_count()]
    if n>8 and len(candidates)>500: candidates=rng.sample(candidates,500)
    for B0 in candidates:
        C={x:fundamental(r,B0,x) for x in bits(V^B0) if r[B0|x]==r[B0]}
        for v,q in combinations(C,2):
            Cv,Cq=C[v],C[q]
            for u in bits((Cv&~Cq)&B0):
                for p in bits((Cq&~Cv)&B0):
                    for b in bits(Cv&Cq&B0):
                        B1=(B0^b)|v
                        assert r[B1]==r[B0]
                        assert r[B1|q]==r[B1]
                        Cp=fundamental(r,B1,q)
                        assert Cp&(u|v|p|q)==u|v|p|q
                        assert Cp&(Cq&~Cv)==Cq&~Cv
                        counts['pivot certificates']+=1
                        R=B0&~(b|u|p)
                        X=u|v|p|q
                        assert r[R|X]-r[R]==3
                        assert all(r[R|(X^x)]-r[R]==3 for x in bits(X))
                        counts['quotient rank certificates']+=1

def main():
    rng=Random(253112)
    counts=Counter()
    for G in nx.graph_atlas_g():
        n=len(G)
        if n>=3 and nx.is_connected(G):check(n,list(G.edges()),rng,counts)
    check(11,BASE,rng,counts)
    from psd_cyclebranch_replay_agent25 import construct
    for ns in [(4,4),(4,5),(5,5)]:
        n,e,*_=construct(ns)
        check(n,e,rng,counts)
    print(dict(counts));print('PASS')

if __name__=='__main__':main()
