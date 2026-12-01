#!/usr/bin/env python3
"""Logarithmically connected information-bound path-separation hardness.

Each output vertex is its intended binary word, represented as an integer.
The graph is explicit. The first reduction module supplies the parity gadget
and exact small Hamiltonian-path oracle, not the new signature construction.
"""
from dataclasses import dataclass
from itertools import combinations
from math import comb
from pathlib import Path
import runpy
import random

base = runpy.run_path(str(Path(__file__).with_name('binary-signature-reduction.py')))
evenize = base['evenize']
hp_exact = base['hp_exact']
alternating = base['alternating']


@dataclass
class Instance:
    adj: dict
    k: int
    portals: tuple
    special: tuple
    A: tuple
    F: tuple
    CA: tuple
    CF: tuple
    paths: list | None
    gap_paths: list


def reduction(H0, hp=None, covered=False):
    H, hp = evenize(H0, hp)
    h = len(H)
    assert h and h % 2 == 0
    r = 3
    while comb(2*r-2, r-2) < 2*r+2+h//2:
        r += 1
    d, k = 2*r, 2*r+1
    m = 1 << d
    # Special words: zero, all unit words, all weight-two words except a
    # cycle on the d noncritical coordinates. Critical bit is bit d.
    cycle = {(1 << i) | (1 << ((i+1) % d)) for i in range(d)}
    special = {0} | {1 << i for i in range(k)} | {
        (1 << i) | (1 << j) for i,j in combinations(range(k),2)
        if ((1 << i) | (1 << j)) not in cycle}
    assert len(special) == 2 + comb(k,2)
    full = 2*m-1
    Z = {full} | {full ^ (1 << i) for i in range(d)}
    assert len(Z) == k and not (Z & special)
    A = set(range(m,2*m)) - special - Z
    F = set(range(m)) - special
    assert len(A)==m-2*k and len(F)==m+k-len(special)
    assert len(special)>=3*k
    W = {w for w in range(m) if w.bit_count()>r or
         (w.bit_count()==r and w & 1)}
    assert len(W)==m//2
    CA = sorted({m+w for w in W} - Z)[h//2:]
    CF = sorted(W)[k+1:]
    cA=(m-2*k-h)//2
    cF=m//2-k-1
    assert len(CA)==cA and len(CF)==cF and cA>=h-1
    assert set(CA)<=A and set(CF)<=F
    otherA = sorted(A-set(CA))
    HV, IA = otherA[:h], otherA[h:]
    IF = sorted(F-set(CF))
    assert len(IA)==cA
    V = range(int(covered),2*m)
    adj={v:set() for v in V}
    if covered:
        special.remove(0)
    def add(u,v):
        adj[u].add(v)
        adj[v].add(u)
    for i,ns in enumerate(H):
        for j in ns:
            if i<j:
                add(HV[i],HV[j])
    for C,I in ((CA,HV+IA),(CF,IF)):
        for u,v in combinations(C,2):
            add(u,v)
        for u in C:
            for v in I:
                add(u,v)
    for z in Z:
        for v in V:
            if v!=z:
                add(z,v)
    bits=[]
    for j in range(d):
        ca=[v for v in CA if v>>j&1]
        ia=[v for v in HV+IA if v>>j&1]
        cf=[v for v in CF if v>>j&1]
        ii=[v for v in IF if v>>j&1]
        pa,pf=alternating(ca,ia),alternating(cf,ii)
        zz=sorted(v for v in Z if v>>j&1)
        ll=sorted(v for v in special if v>>j&1)
        assert len(zz)==k-1 and len(ll)==k-2
        p=pa+[v for pair in zip(zz,ll) for v in pair]+[zz[-1]]+pf
        assert len(p)==m and set(p)=={v for v in V if v>>j&1}
        bits.append(p)
    critical_special=sorted(v for v in special if v&m)
    assert len(critical_special)==k
    start=[v for pair in zip(critical_special,sorted(Z)) for v in pair]
    tail=[v for pair in zip(CA,IA) for v in pair]
    paths=None
    if hp is not None:
        p=start+[HV[i] for i in hp]+tail
        assert len(p)==m and set(p)=={v for v in V if v&m}
        paths=bits+[p]
    gap=bits+[start+tail,alternating(CA[:h-1],HV)]
    return Instance(adj,k,tuple(sorted(Z)),tuple(sorted(special)),tuple(sorted(A)),
                    tuple(sorted(F)),tuple(CA),tuple(CF),paths,gap)


def verify(adj, paths, covered=False):
    sig={v:0 for v in adj}
    seen=set()
    for j,p in enumerate(paths):
        assert p and len(p)==len(set(p))
        assert all(v in adj for v in p)
        assert all(v in adj[u] for u,v in zip(p,p[1:]))
        key=frozenset(p)
        assert key not in seen
        seen.add(key)
        for v in p:
            sig[v] |= 1<<j
    assert len(set(sig.values()))==len(adj)
    if covered:
        assert 0 not in sig.values()
    return sig


def diagnostic():
    import networkx as nx
    rng=random.Random(20261201)
    tests=[g for g in nx.graph_atlas_g() if 1<=len(g)<=5]
    for n in range(6,15):
        for p in (0.12,0.3,0.5,0.8):
            tests.append(nx.gnp_random_graph(n,p,seed=rng.randrange(1<<30)))
    yes=0
    for g in tests:
        H=dict(g.adj)
        hp=hp_exact(H)
        yes+=hp is not None
        for covered in (False,True):
            R=reduction(H,hp,covered)
            n,k=len(R.adj),R.k
            assert n==(1<<k)-int(covered)
            assert len(R.portals)==k
            assert all(len(R.adj[z])==n-1 for z in R.portals)
            assert all(R.adj[v]==set(R.portals) for v in R.special)
            assert not any(v in R.adj[u] for u in R.A for v in R.F)
            verify(R.adj,R.gap_paths,covered)
            assert len(R.gap_paths)==k+1
            if R.paths is not None:
                sig=verify(R.adj,R.paths,covered)
                assert sig=={v:v for v in R.adj}
                assert all(len(p)==1<<(k-1) for p in R.paths)
    print(f'PASS: {len(tests)} inputs ({yes} HP), {2*len(tests)} log-connected reduced graphs, gap certificates and exact yes signatures')


if __name__=='__main__':
    diagnostic()
