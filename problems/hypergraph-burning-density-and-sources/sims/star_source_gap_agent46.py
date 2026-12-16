#!/usr/bin/env python3
"""Finite diagnostics for the protected-AND-star family and common padding."""
from collections import defaultdict,deque

def instance(k,r):
    assert k>=4 and r>=3
    T=k+3; D=7*(4*T+1)+1
    V={(i,j) for i in range(k) for j in range(-1,D+1)}
    E=[]
    for i in range(k):
        c,d=(i,-1),(i,D)
        E.extend(frozenset(((i,j),(i,j+1),(i,j+2))) for j in range(D-1))
        E.extend(frozenset((c,d,(i,j))) for j in range(D))
        if i:
            E.extend(frozenset((c,d,(0,j))) for j in (0,1))
    # The first k-2 leaves contribute gate inputs. Last leaf is not an input.
    l=k-2
    g,h=('key',0),('key',1)
    V.update((g,h))
    z=(1,0)
    for j in range(2,l):
        w=('gate',j);V.add(w)
        E.append(frozenset((z,(j,0),w)));z=w
    E.extend(frozenset((z,(l,0),w)) for w in (g,h))
    for i in range(k):
        E.extend(frozenset((g,h,(i,j))) for j in (0,1))
    W={('pad',i) for i in range(r-3)}
    V |= W; E=[e|W for e in E]
    assert len(set(E))==len(E) and all(len(e)==r for e in E)
    seq=sorted(W)+[(0,-1),(0,D)]+[(i,-1) for i in range(1,k)]+[(k-1,D),(k-1,D//2)]
    return D,V,E,seq,W,g,h

def propagate(F,E):
    return {next(iter(e-F)) for e in E if len(e-F)==1}

def close(S,E,inc,r):
    F=set(S);Q=deque(S);pending=[r]*len(E)
    while Q:
        v=Q.popleft()
        for j in inc[v]:
            pending[j]-=1
            if pending[j]==1:
                for w in E[j]-F:
                    F.add(w);Q.append(w)
    return F

def run(k,r):
    D,V,E,seq,W,g,h=instance(k,r)
    inc=defaultdict(list)
    for j,e in enumerate(E):
        for v in e:inc[v].append(j)
    F=set()
    for t,v in enumerate(seq,1):
        assert v not in F,(k,r,t,v)
        F |= propagate(F,E)|{v}
    assert F==V and len(seq)==k+r
    assert close(W|{g,h},E,inc,r)==V
    required={(i,-1) for i in range(1,k-1)}
    assert close(W|required|{(0,-1),(0,D)},E,inc,r)==V
    for v in required:assert close(set(seq)-{v},E,inc,r)!=V
    for v in set(seq)-W-required:assert close(W|required|{v},E,inc,r)!=V
    if W:
        w=next(iter(W))
        # With one pad missing, a fully seeded old triple is necessary.
        S=set(seq)-W
        old_full=[e-W for e in E if e-W<=S]
        assert old_full==[frozenset(((k-1,-1),(k-1,D),(k-1,D//2)))]
        assert len(required|old_full[0])==k+1
    print(f'k={k} r={r} D={D} n={len(V)} e={len(E)} optimal_schedule={len(seq)} best_subset={k+r-3} PASS',flush=True)

if __name__=='__main__':
    for k in (4,5,6,9,13,20):
        for r in (3,4,5,8):run(k,r)
