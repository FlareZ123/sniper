#!/usr/bin/env python3
"""Diagnostics for the fixed-rank source-gap family; no exhaustive burning search."""
from collections import defaultdict, deque

def instance(m):
    k=2*m+1
    T=k+2
    D=6*(4*T+1)+1
    # (block, -1) denotes c_i; (block, D) denotes d_i.
    V={(i,j) for i in range(k) for j in range(-1,D+1)}
    E=[]
    for i in range(k):
        c,d=(i,-1),(i,D)
        E.extend(frozenset(((i,j),(i,j+1),(i,j+2))) for j in range(D-1))
        E.extend(frozenset((c,d,(i,j))) for j in range(D))
        if i+1<k:
            E.extend(frozenset((c,d,(i+1,j))) for j in (0,1))
    assert len(set(E))==len(E) and all(len(e)==3 for e in E)
    return k,D,V,E

def propagate(F,E):
    return {next(iter(e-F)) for e in E if len(e-F)==1}

def close(S,E,inc):
    F=set(S)
    Q=deque(S)
    pending=[3]*len(E)
    while Q:
        v=Q.popleft()
        for j in inc[v]:
            pending[j]-=1
            if pending[j]==1:
                for w in E[j]-F:
                    F.add(w);Q.append(w)
    return F

def run(m, exhaust):
    k,D,V,E=instance(m)
    inc=defaultdict(list)
    for j,e in enumerate(E):
        for v in e:inc[v].append(j)
    seq=[(m,-1),(m,D)]
    for t in range(1,m+1):
        seq.extend(((m-t,-1),(m+t,-1)))
    seq.extend(((k-1,D),(k-1,D//2)))
    F=set()
    for t,v in enumerate(seq,1):
        assert v not in F, (m,t,v)
        F |= propagate(F,E)|{v}
        if t==k+2:
            assert F!=V and all((i,j) in F for i in range(k-1) for j in range(-1,D+1))
    assert F==V and len(seq)==k+3
    assert close({(0,-1),(0,D)},E,inc)==V
    smallest={(i,-1) for i in range(m+1)}|{(m,D)}
    assert len(smallest)==m+2 and close(smallest,E,inc)==V
    for i in range(m):
        assert close(set(seq)-{(i,-1)},E,inc)!=V
    if exhaust:
        # Necessity of all upstream seeds reduces the finite check to at most
        # one extra seed beyond them. These are all potential subsets of size <=m+1.
        prefix={(i,-1) for i in range(m)}
        for v in set(seq)-prefix:
            assert close(prefix|{v},E,inc)!=V
    print(f'm={m} k={k} D={D} n={len(V)} e={len(E)} optimal_schedule={len(seq)} best_subset={m+2} PASS',flush=True)

if __name__=='__main__':
    for m in (1,2,3,4,5,8):run(m,True)
