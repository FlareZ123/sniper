"""Exact rational tests for the independent residue-block alteration bound.

No external dependencies. The theorem covers arbitrary graph size under the
decomposition hypothesis; these checks certify constants and local laws.
"""
from fractions import Fraction as F
from itertools import product
from random import Random

t = F(2, 3)

def weight(d):
    assert d >= 3
    return F(d - 3, 6) * t ** (d - 1)

def check_group_laws():
    checked = 0
    for k in (1, 2, 3):
        q0 = 1 - F(k, 3)
        q1 = F(k, 3)
        assert q0 <= t ** k
        assert 2*q0 + q1 <= 2*t**k + F(k, 3)*t**(k-1)
    # Exhaust all unordered partitions into groups of size 1,2,3
    # for r<=30, checking the full product-law inequality exactly.
    for a in range(31):
        for b in range(16):
            for c in range(11):
                r = a + 2*b + 3*c
                if r > 30:
                    continue
                p0, p1 = F(1), F(0)
                for k in [1]*a + [2]*b + [3]*c:
                    q = F(k, 3)
                    p0, p1 = p0*(1-q), p1*(1-q)+p0*q
                assert p0 <= t**r
                assert 2*p0+p1 <= 2*t**r+F(r,3)*t**(r-1)
                checked += 1
    return checked

def check_constants():
    base = F(8,3) + sum(t**(d-1) for d in range(3,11))
    margin = 4 - base
    assert base == F(77708,19683)
    assert margin == F(1024,19683)
    assert max(weight(d) for d in range(3,101)) == F(16,243)
    assert margin / F(16,243) == F(64,81)
    assert margin - weight(4) == F(52,19683)
    assert F(2,21) < F(8,81)
    return base, margin

def check_graph(block_types, seed):
    rng = Random(seed)
    blocks = []
    off = 0
    for typ, n in block_types:
        blocks.append((typ, list(range(off,off+n))))
        off += n
    adj = [set() for _ in range(off)]
    which = {}
    phase = {}
    ends = set()
    states = []
    def add(u,v):
        adj[u].add(v); adj[v].add(u)
    for i,(typ, vs) in enumerate(blocks):
        for j,v in enumerate(vs):
            which[v]=i; phase[v]=j%3
        for u,v in zip(vs,vs[1:]):
            add(u,v)
        if typ == "C":
            add(vs[-1],vs[0])
        else:
            ends.update((vs[0],vs[-1]))
        states.append([set(v for v in vs if phase[v]==r) for r in range(3)])
    # Add only cross-block edges satisfying the residue restriction
    # simultaneously at both endpoints. This includes K2 as a
    # three-state block with one empty state.
    cand = [(u,v) for u in range(off) for v in range(u+1,off)
            if which[u]!=which[v]]
    rng.shuffle(cand)
    for u,v in cand:
        if rng.random() < 0.12:
            continue
        if any(which[x]==which[v] and phase[x]==phase[v] for x in adj[u]):
            continue
        if any(which[x]==which[u] and phase[x]==phase[u] for x in adj[v]):
            continue
        add(u,v)
    if min(map(len,adj)) < 3:
        return False
    total = 0
    for state in product(range(3),repeat=len(blocks)):
        R=set().union(*(states[i][r] for i,r in enumerate(state)))
        D=R|{v for v in range(off) if len(adj[v]&R)<2}
        assert all(v in D or len(adj[v]&D)>=2 for v in range(off))
        total += len(D)
    expectation=F(total,3**len(blocks))
    bound=F(off,3)+sum(t**(len(a)-1) for a in adj)+sum(weight(len(adj[v])) for v in ends)
    assert expectation <= bound, (seed,expectation,bound)
    return True

if __name__=="__main__":
    n=check_group_laws()
    base,margin=check_constants()
    templates=[[("C",3),("C",3),("P",3),("P",2)],
               [("P",6),("C",6),("P",3),("P",2)],
               [("C",3),("P",9),("C",6),("P",2),("P",3)]]
    graphs=sum(check_graph(b,i) for b in templates for i in range(50))
    assert graphs >= 100
    print("PASS",n,"exact group profiles;",graphs,"valid small graphs")
    print("normalized base",base,"strict margin",margin)
