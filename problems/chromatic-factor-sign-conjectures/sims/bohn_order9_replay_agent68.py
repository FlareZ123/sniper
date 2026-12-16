#!/usr/bin/env python3
"""Run the n9 C++ census, then check every distinct polynomial exactly."""
import networkx as nx
import sympy as sp
from itertools import combinations
from pathlib import Path
import tempfile, subprocess
from bohn_quadratic_census_agent68 import coeffs, bad_quads, partitions

def main():
    here=Path(__file__).resolve().parent
    q=sp.symbols('q')
    es=list(combinations(range(7),2))
    seed=[sum(1<<i for i,e in enumerate(es) if G.has_edge(*e)) for G in nx.graph_atlas_g() if len(G)==7]
    with tempfile.TemporaryDirectory() as d:
        d=Path(d)
        (d/'seed.txt').write_text('\n'.join(map(str,seed)))
        subprocess.run(['g++','-O3','-std=c++17',str(here/'bohn_order9_agent68.cpp'),'-o',str(d/'census')],check=True)
        subprocess.run([str(d/'census'),str(d/'seed.txt'),str(d/'vectors.txt')],check=True)
        vectors=[tuple(map(int,l.split())) for l in (d/'vectors.txt').read_text().splitlines()]
    assert len(set(vectors))==len(vectors)==23075
    bad_sign=[]; violating=set(); all_quad=set()
    for a in vectors:
        f=sp.Poly.from_list(coeffs(a)[::-1],q)
        unit, factors=sp.factor_list(f)
        assert f==unit*sp.prod(h**k for h,k in factors)
        for h,k in factors:
            c=h.all_coeffs()
            if any(v*(-1)**i<0 for i,v in enumerate(c)):
                bad_sign.append((a,h.as_expr()))
            if h.degree()==2:
                all_quad.add(tuple(c))
        violating.update(bad_quads(a))
    assert not bad_sign and violating=={(2,4)}
    # Exact ten-vertex K4 subdivision: edges 01,02,03,12,13,23.
    lengths=[1,2,2,3,3,1]
    A={}; B={}
    for L in set(lengths):
        B[L]=sp.div((q-1)**L-(-1)**L,q)[0].expand(); A[L]=B[L]+(-1)**L
    P=0
    for m,blocks in partitions(4):
        p=sp.prod(q-i for i in range(len(blocks)))
        for i,L in enumerate(lengths):
            p*=A[L] if m>>i&1 else B[L]
        P+=p
    expected=q*(q-2)**2*(q-1)*(q**2-3*q+3)**2*(q**2-q+2)
    assert sp.expand(P-expected)==0 and 4+sum(L-1 for L in lengths)==10
    print('order9 vectors',len(vectors),'nonalternating factors',len(bad_sign),'violating quadratics',violating)
    print('exact ten-vertex K4 subdivision factorization:',sp.factor(P))

if __name__=='__main__': main()
