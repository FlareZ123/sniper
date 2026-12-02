"""Independent checks of the upper PSD irredundance edge-wing formula."""
from itertools import combinations
from functools import lru_cache
from random import Random
from psd_edge_wings_agent3 import adjacency, wings, vertices, components, closure, masks, literal_forts, fort_ir


def upper_witness(n, edges):
    incident = 0
    s = 0
    for i, (u,v) in enumerate(edges):
        incident |= (1<<u) | (1<<v)
        s |= 6 << (n+3*i)
    return s | (((1<<n)-1)^incident)


def quotient_check(n, edges, s):
    double_ears = []
    claims = list(vertices(s & ((1<<n)-1)))
    for i, (u,v) in enumerate(edges):
        t = (s >> (n+3*i)) & 7
        if t==6:
            double_ears.append((u,v))
        elif t==3:
            claims.append(u)
        elif t==5:
            claims.append(v)
        elif t==7:
            claims.extend([u,v])
    a = adjacency(n, double_ears)
    cls = {}
    for j,c in enumerate(components(a, (1<<n)-1)):
        for u in vertices(c):
            cls[u] = j
    assert len({cls[u] for u in claims}) == len(claims), (n,edges,s,claims)


def exact(n, edges):
    a = wings(n, edges)
    @lru_cache(None)
    def cl(s):return closure(a,s)
    def irr(s):return all(not cl(s^(1<<u)) & (1<<u) for u in vertices(s))
    s = upper_witness(n,edges)
    bound = s.bit_count()
    fs = literal_forts(a)
    assert fort_ir(fs,s) and irr(s)
    checked = 0
    for t in masks(len(a),bound+1):
        assert not irr(t)
        assert not fort_ir(fs,t)
        checked += 1
    irredundant = 0
    for t in range(1<<len(a)):
        if irr(t):
            assert t.bit_count() <= bound
            quotient_check(n,edges,t)
            irredundant += 1
    return checked, irredundant


def replay():
    cores = excluded = irredundant = sampled = 0
    for n in range(1,5):
        poss=list(combinations(range(n),2))
        for m in range(min(3,len(poss))+1):
            for edges in combinations(poss,m):
                x,y=exact(n,edges);excluded+=x;irredundant+=y;cores+=1
    rng=Random(16890317)
    for trial in range(200):
        n=rng.randrange(5,14)
        prob=rng.uniform(.08,.78)
        edges=[e for e in combinations(range(n),2) if rng.random()<prob]
        a=wings(n,edges)
        @lru_cache(None)
        def cl(s):return closure(a,s)
        def irr(s):return all(not cl(s^(1<<u)) & (1<<u) for u in vertices(s))
        witness=upper_witness(n,edges);bound=witness.bit_count()
        assert irr(witness)
        quotient_check(n,edges,witness)
        for u in range(n):
            if not witness & (1<<u):
                assert not irr(witness | (1<<u))
        for _ in range(120):
            if rng.randrange(2):
                s=witness
                for v in rng.sample(range(len(a)),rng.randrange(min(12,len(a))+1)):
                    s^=1<<v
            else:
                s=sum(1<<v for v in rng.sample(range(len(a)),rng.randrange(len(a)+1)))
            if irr(s):
                assert s.bit_count()<=bound
                quotient_check(n,edges,s)
                sampled+=1
    print('PASS:',cores,'exact cores;',excluded,'forbidden-size sets;',irredundant,
          'exact irredundant sets;',sampled,'sampled irredundant sets')


if __name__=='__main__':replay()
