#!/usr/bin/env python3
"""Independent exact diagnostics for the dense cyclic alphabet theorem.
No external libraries. The finite scans do not replace the analytic proof.
"""
from itertools import combinations


def reachable(H, edges, start, phases):
    """All seeds reachable via forward edges in nonincreasing phase order.
    Here H=[0,R], edges descend by >=2, and all visited states stay in H.
    """
    seen = 1 << start
    for p in range(phases, -1, -1):
        while True:
            old = seen
            for u, v in edges:
                if u+p < H and (seen >> (u+p)) & 1:
                    seen |= 1 << (v+p)
            if old == seen:
                break
    return seen


def census(R):
    poss = [(u, v) for u in range(R+1) for v in range(u-1)]
    best = -1
    count = 0
    for mask in range(1 << len(poss)):
        if mask.bit_count() < best:
            continue
        es = [e for i, e in enumerate(poss) if (mask >> i) & 1]
        if reachable(R+1, es, R-1, R-1) & reachable(R+1, es, R, R-1):
            continue
        if len(es) > best:
            best, count = len(es), 0
        count += 1
    assert best == R*R//4, (R, best)
    return len(poss), best, count


def literal_greedy(n, edges, seed, budget):
    """Independent moving-frame infection, with all actual unitary edges."""
    infected = 1 << seed
    full = (1 << n) - 1
    outgoing = [0]*n
    for u,v in edges:
        outgoing[u] |= 1 << v
    for p in range(budget+1):
        pp=p%n
        while True:
            old=infected
            for u, mask in enumerate(outgoing):
                x=(u+pp)%n
                if infected >> x & 1:
                    continue
                rot=((mask<<pp)|(mask>>(n-pp))) & full
                if rot & infected:
                    infected |= 1 << x
            if old==infected:
                break
        if infected==full:
            return p
    return None


def construction(n,R):
    return ([(u,v) for u in range(R+1,n) for v in range(n) if u!=v]
            +[(u,v) for u in range(R+1) for v in range(u) if (u-v)%2==0])


def check_construction(n,R):
    edges=construction(n,R)
    assert len(edges)==len(set(edges))==(n-R-1)*(n-1)+R*R//4
    assert (n-1,0) in edges
    assert all(literal_greedy(n,edges,s,R-1) is None for s in range(n))
    assert literal_greedy(n,edges,R,R)==R


if __name__=='__main__':
    for R in range(2,7):
        print('internal census R, possible arcs, optimum, optimum count:', R,*census(R))
    cases=0
    for R in range(1,11):
        for n in {2*R+3, (R+2)**2, (R+2)**2+1}:
            check_construction(n,R)
            cases+=1
    print('literal construction checks:', cases, 'PASS')
