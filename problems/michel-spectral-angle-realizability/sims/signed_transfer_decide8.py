#!/usr/bin/env python3
"""Exact polynomial-token positive-ray decision for arbitrary DAG transfers.
Edges (u,v,r) are topologically ordered, with gain exp(2*pi*i*r/M), M even.
The decision uses only residues and one-divergence path pairs; no enumeration
of paths or vector phases occurs except in the independent regression oracle.
"""
from itertools import product
import random


def prepare(n, edges):
    out = [[] for _ in range(n)]
    for i, (u,v,r) in enumerate(edges):
        assert 0 <= u < v < n
        out[u].append(i)
    reach=[False]*n; reach[0]=True
    for u in range(n):
        if reach[u]:
            for i in out[u]: reach[edges[i][1]]=True
    sink=[False]*n; sink[-1]=True
    for u in range(n-2,-1,-1):
        sink[u]=any(sink[edges[i][1]] for i in out[u])
    return [[i for i in out[u] if reach[u] and sink[edges[i][1]]] for u in range(n)]


def residues(n, edges, out, M, k, pairs=()):
    """Reachable gain tuples of k paths with one divergence in each pair."""
    states={((0,)*k,(0,)*k,(0,)*len(pairs))}
    for u in range(n-1):
        nxt=set()
        for pos,phase,div in states:
            choices=[out[u] if p==u else (-1,) for p in pos]
            for ee in product(*choices):
                d=tuple(div[h]+int(ee[a]>=0 and ee[b]>=0 and ee[a]!=ee[b]) for h,(a,b) in enumerate(pairs))
                if any(z>1 for z in d):
                    continue
                p=tuple(pos[j] if e<0 else edges[e][1] for j,e in enumerate(ee))
                r=tuple(phase[j] if e<0 else (phase[j]+edges[e][2])%M for j,e in enumerate(ee))
                nxt.add((p,r,d))
        states=nxt
    return {r for p,r,d in states if p==(n-1,)*k and d==(1,)*len(pairs)}


def decide(n, edges, M=4):
    """Complete membership with reason; target is the positive real ray."""
    assert M>=4 and M%2==0
    q=M//2
    out=prepare(n,edges)
    gains={r[0] for r in residues(n,edges,out,M,1)}
    if not gains:
        return 'NO:no-path'
    if len({r%q for r in gains})==1:
        return 'YES:line' if 0 in gains else 'NO:line'
    plus=lambda r:0<r<q
    minus=lambda r:q<r<M
    # Fast elementary exclusions (not needed for the theorem).
    if not any(map(plus,gains)) or not any(map(minus,gains)):
        return 'NO:imaginary-sign'
    if M==4 and 0 not in gains:
        return 'NO:no-positive-path'
    adj=residues(n,edges,out,M,2,((0,1),))
    if any(a and b and abs(a-b)>q for a,b in adj):
        return 'YES:adjacent-cross'
    if 0 in gains:
        if any(a==0 and plus(b) and minus(c) for a,b,c in residues(n,edges,out,M,3,((0,1),(0,2)))):
            return 'YES:mixed'
        if any(a==b==0 and plus(c) and minus(d) for a,b,c,d in residues(n,edges,out,M,4,((0,1),(0,2),(1,3)))):
            return 'YES:opposite-adjacent'
    return 'NO:prefix-lift'


def cone_contains(inputs,target,M):
    """Independent exact planar relative-interior cone test; None means zero."""
    r=sorted(set(inputs))
    if not r: return target is None
    if len(r)==1: return target==r[0]
    gaps=[((r[(i+1)%len(r)]-r[i])%M,i) for i in range(len(r))]
    gap,i=max(gaps)
    half=M//2
    if gap<half: return True
    if gap==half and len(r)==2:
        return target is None or target in r
    if target is None: return False
    start=r[(i+1)%len(r)]
    return 0<(target-start)%M<M-gap


def oracle(n,edges,M):
    """Exact full phase-grid search via independent row-cone constraints.

    Each real phase in units of 2*pi/M has integer cell and fractional part.
    Replacing the at most n-2 distinct nonzero fractional classes by their
    ordered ranks/n preserves all ray and antipode comparisons. Thus the
    grid M*n is complete for this source/sink-normalized problem.
    """
    C=n; L=M*C
    incoming=[[] for _ in range(n)]
    for u,v,r in edges: incoming[v].append((u,(r%M)*C))
    phi=[None]*n; phi[0]=0
    def dfs(v):
        inputs=[(phi[u]+r)%L for u,r in incoming[v] if phi[u] is not None]
        if v==n-1:
            return cone_contains(inputs,0,L)
        for a in [None]+list(range(L)):
            if cone_contains(inputs,a,L):
                phi[v]=a
                if dfs(v+1): return True
        phi[v]=None
        return False
    return dfs(1)


def test():
    counts={}; total=0
    def compare(n,E,M):
        nonlocal total
        got=decide(n,E,M); want=oracle(n,E,M)
        assert got.startswith('YES')==want,(n,E,M,got,want)
        counts[got]=counts.get(got,0)+1;total+=1
    for n in range(2,5):
        slots=[(u,v) for u in range(n) for v in range(u+1,n)]
        for gs in product(range(-1,4),repeat=len(slots)):
            compare(n,[(u,v,g) for (u,v),g in zip(slots,gs) if g>=0],4)
    print('exhaustive quarter-turn comparisons:',total,flush=True)
    rng=random.Random(81222)
    for _ in range(400):
        n=rng.randrange(4,7); M=rng.choice([4,6,8,10,12])
        E=[(u,v,rng.randrange(M)) for u in range(n) for v in range(u+1,n) if rng.random()<.48]
        compare(n,E,M)
    # The previously nonadditive case: the prefix-lift theorem resolves it.
    E=[(0,1,1),(0,2,2),(0,6,3),(1,2,3),(1,4,0),(1,5,1),(2,4,1),(2,5,3),(4,5,0),(5,6,0),(5,7,1),(6,7,3)]
    assert decide(8,E,4)=='NO:prefix-lift'
    # Explicit general-angle crossing pair; no path gain is the target.
    assert decide(3,[(0,1,1),(1,2,0),(0,2,5)],6)=='YES:adjacent-cross'
    print('total comparisons:',total,'decision counts:',sorted(counts.items()))
    print('nonadditive residual and non-quarter-turn crossing: PASS')


if __name__=='__main__':
    test()
