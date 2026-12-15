#!/usr/bin/env python3
"""Deterministic tests of the exact low-missing generator and compression."""
from random import Random
from bayonet_literal_core125 import *

def unbits(C,bits):
    if bits is None:return None
    out=set()
    while bits:
        x=bits&-bits;out.add(C.cores[x.bit_length()-1]);bits-=x
    return out

def test():
    cases=0
    for m in range(3,14):
        L=min(6,m-1)
        for A,B in tilings(m):
            T,M=low_missing(m,L,A,B,3)
            for d,S in enumerate(M):
                brute={g for t in range(4) for g in weak(m+d,t+1) if valid(g) and not realized(g,m,T)}
                assert brute==S,(m,A,B,d,len(brute),len(S))
            cases+=1
    rng=Random(125);incidences=0;compressed=0
    for trial in range(80):
        # Complete alternating radix tiling, truncated at an actual m.
        A=B=(0,);w=1
        for i in range(rng.randrange(2,7)):
            r=rng.randrange(2,6)
            if i%2:B=tuple(b+j*w for j in range(r) for b in B)
            else:A=tuple(a+j*w for j in range(r) for a in A)
            w*=r
        m=rng.randrange(2,w+1);L=rng.randrange(1,min(9,m-1)+1)
        A=tuple(a for a in A if a<m);B=tuple(b for b in B if b<m)
        C=Cover(m,L,A,B);(q,U,V,F),phi=compressed_type(m,L,A,B);E=Cover(q,L,U,V,high=F)
        compressed+=int(q<m)
        def move(v):
            cand={y+v-x for x,y in phi.items() if 0<=v-x<=L}
            assert len(cand)==1,(m,L,v,cand)
            return next(iter(cand))
        def move_core(g):return tuple(move(v) for v in g)
        for d in range(L+1):
            assert {move_core(g) for g in C.M[d]}==E.M[d]
            for g in rng.sample(sorted(C.M[d]),min(4,len(C.M[d]))):
                for l,r in [(0,0),(1,0),(0,1),(1,1),(2,0),(0,2)]:
                    c=unbits(C,C.coverage(g,l,r));e=unbits(E,E.coverage(move_core(g),l,r))
                    assert (c is None)==(e is None),(m,L,g,l,r)
                    if c is not None:assert {move_core(h) for h in c}==e
                    incidences+=1
    # A101's exceptional m=17,L=10 head. Both actual and compressed solve.
    A=(0,1,2,3,8,9,10,11);B=(0,4,16);m=17;L=10
    C=Cover(m,L,A,B);(q,U,V,F),_=compressed_type(m,L,A,B);E=Cover(q,L,U,V,high=F)
    for t,enter in [(0,0),(1,0),(2,0)]+[(0,k) for k in range(2,L)]:
        assert C.solve(t,enter,200000)[0]=='unsat'
        assert E.solve(t,enter,200000)[0]=='unsat'
    print('PASS literal core generator and compression:',cases,'heads;',compressed,'strict compressions;',incidences,'coverage comparisons; 11 exact cover exclusions each actual and compressed')
if __name__=='__main__':test()
