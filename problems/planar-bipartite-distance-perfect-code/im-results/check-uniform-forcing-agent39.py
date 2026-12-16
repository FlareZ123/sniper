#!/usr/bin/env python3
"""Polynomial forced tree for p=d+1 even; exact small host counts."""
from collections import deque
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path

src=Path(__file__).with_name('check-subcubic-selector-agent39.py')
if not src.exists(): src=Path(__file__).with_name('check_subcubic.py')
spec=spec_from_file_location('selector',src)
m=module_from_spec(spec);spec.loader.exec_module(m)

def polyforce(G,w,d,p,s):
    if p%2 or p!=d+1:return m._oldforced(G,w,d,p,s)
    L=p//2
    R=L-1
    steps=[]
    while R:
        t=min(R,L-R)
        steps.append(t)
        R-=t
    z=G.path(w,s)
    fringe=[z]
    for t in reversed(steps):
        fringe=[G.path(v,t) for v in fringe for _ in range(2)]
    for v in fringe:
        G.arm(v,L);G.arm(v,L)
    assert len(fringe)<2*L or len(fringe)==L
    return z

def count_without(G,d,p,forbidden):
    n=len(G.adj)
    B=[sum(1<<v for v in G.ball(u,d)) for u in range(n)]
    P=[sum(1<<v for v in G.ball(u,p)) for u in range(n)]
    allmask=(1<<n)-1
    def visit(U,A):
        if not U:return 1
        best=None
        u=U
        while u:
            bit=u&-u;u-=bit;C=B[bit.bit_length()-1]&A
            if not C:return 0
            if best is None or C.bit_count()<best.bit_count():best=C
            if best.bit_count()==1:break
        out=0
        while best:
            bit=best&-best;best-=bit;k=bit.bit_length()-1
            out+=visit(U&~B[k],A&~P[k]);A&=~bit
        return out
    return visit(allmask,allmask & ~(1<<forbidden))

def main():
    m._oldforced=m.forced;m.forced=polyforce
    geom=0;counts=0;full=0
    for L in range(2,65):
        d=2*L-1;p=d+1
        G=m.Graph();w=G.vertex();z=polyforce(G,w,d,p,p)
        G.check()
        assert len(G.adj)<8*L*L+2*L+1
        assert len(G.ball(z,p-1))==len(G.adj)-1
        assert w not in G.ball(z,d)
        assert len(G.ball(z,p))==len(G.adj)
        assert len(G.ball(z,d))==len(G.adj)-1
        geom+=1
    for L in (2,3,4,5):
        d=2*L-1;p=d+1
        for length in (0,1,2,d):
            G=m.Graph();w=G.vertex();z=polyforce(G,w,d,p,p)
            if length:G.arm(w,length)
            assert count_without(G,d,p,z)==0
            counts+=1
    for d in (3,5,7,9):
        p=d+1
        for formula in ([(0,1,2)],[(0,1,2),(0,1,3)]):
            G,choices,fixed,ext,host_n=m.construct(formula,d,p)
            n=1+max(max(c) for c in formula)
            from itertools import product
            want=sum(all(sum(bits[v] for v in c)==1 for c in formula) for bits in product((0,1),repeat=n))
            assert m.restricted_count(G,choices,fixed,d,p)==want
            full+=1
    print(f'PASS {geom} geometry, {counts} exhaustive forced-root, {full} exact formula counts')

if __name__=='__main__':main()
