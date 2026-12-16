#!/usr/bin/env python3
"""Exact finite diagnostics for near-clique k-cactus thresholds; stdlib only.

Counts unoriented cycles through a fixed surviving edge by inclusion-exclusion
on the missing edges, and independently by literal simple-path DFS on small n.
No experimental output is needed for the analytic theorem.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, permutations, product
from math import comb
import argparse


@lru_cache(None)
def P(j):
    assert j >= 1
    return 1 if j == 1 else 1 + (j-1)*P(j-1)


def components(edges):
    adj = defaultdict(set)
    for u,v in edges:
        adj[u].add(v)
        adj[v].add(u)
    unseen = set(adj)
    cc = []
    while unseen:
        root = min(unseen)
        C = {root}
        todo = [root]
        unseen.remove(root)
        while todo:
            v = todo.pop()
            for w in adj[v] & unseen:
                C.add(w); unseen.remove(w); todo.append(w)
        cc.append(C)
    return adj, cc


def forced(n, edges):
    """K_n cycles containing the nonempty set of distinct edges (one fixed anchor)."""
    adj, cc = components(edges)
    if max(map(len, adj.values())) > 2:
        return 0
    if any(all(len(adj[v]) == 2 for v in C) for C in cc):
        return int(len(cc) == 1)
    t, b = len(edges), len(cc)-1
    return 2**b*sum((-1)**i*comb(b,i)*P(n-t-i) for i in range(b+1)) - (t == 1)


def edgecap(n, H, e):
    assert e not in H
    return sum((-1)**j*forced(n,(e,)+S)
               for j in range(len(H)+1) for S in combinations(H,j))


def literal(n, H, e):
    """One path from each orientation-fixed edge endpoint to the other, length >=2."""
    forb = {frozenset(f) for f in H}
    u,v = e
    def dfs(x, seen):
        ans = 0
        for y in range(n):
            if y in seen or frozenset((x,y)) in forb:
                continue
            if y == v:
                ans += x != u
            else:
                ans += dfs(y, seen | {y})
        return ans
    return dfs(u,{u})


def cap(n,H):
    h = max((max(e) for e in H), default=-1)+1
    assert h <= n
    # Isolated complement vertices are interchangeable. Two representatives suffice.
    return max(edgecap(n,H,e) for e in combinations(range(min(n,h+2)),2) if e not in H)


def canon(edges):
    """Canonical unlabeled graph on its nonisolated support, componentwise."""
    adj, cc = components(edges)
    keys=[]
    for C in cc:
        groups=defaultdict(list)
        for v in C:
            groups[len(adj[v])].append(v)
        es=[(u,v) for u,v in edges if u in C]
        best=None
        # All degree-preserving labelings; different degrees always occupy ordered slots.
        for blocks in product(*(permutations(groups[d]) for d in sorted(groups))):
            order=sum((tuple(b) for b in blocks),())
            idx={v:i for i,v in enumerate(order)}
            key=tuple(sorted(tuple(sorted((idx[u],idx[v]))) for u,v in es))
            if best is None or key < best:
                best=key
        keys.append((len(C),best))
    offset=0; result=[]
    for size,es in sorted(keys):
        result.extend((offset+u,offset+v) for u,v in es)
        offset+=size
    return tuple(result)


def levels(R):
    """Exhaustive via edge deletion: every support graph arises by one extension."""
    current={()}
    yield current
    for _ in range(R):
        new=set()
        for H in current:
            h=max((max(e) for e in H), default=-1)+1
            for u,v in combinations(range(h+2),2):
                if (u,v) in H or u==h+1 or (v==h+1 and u<h):
                    continue
                new.add(canon(H+((u,v),)))
        current=new
        yield current


def matching(r):
    return tuple((2*i,2*i+1) for i in range(r))


def formula(n,r):
    B=P(n-1)-1
    if r==0: return B
    A=P(n-2)
    if r==1: return B-A
    if r==2: return B-2*A+1
    if r==3: return B-4*A+4*P(n-3)
    return B+sum((-1)**(a+b)*comb(2,a)*comb(r-2,b)*2**b*
                 sum((-1)**i*comb(b,i)*P(n-a-b-1-i) for i in range(b+1))
                 for a in range(3) for b in range(r-1) if a+b)


def optimum_pattern(r):
    if r==0:return ()
    if r==1:return ((0,1),)
    if r==2:return canon(((0,1),(0,2)))
    if r==3:return canon(((0,1),(0,2),(1,2)))
    return matching(r)


def run(R):
    literal_checks=0
    finite_caps=0
    for r,shapes in enumerate(levels(R)):
        print(f'r={r} unlabeled missing supports={len(shapes)}',flush=True)
        for H in shapes:
            h=max((max(e) for e in H), default=-1)+1
            if r<=4:
                for n in range(max(3,h),9):
                    for e in combinations(range(n),2):
                        if e not in H:
                            assert edgecap(n,H,e)==literal(n,H,e),(n,H,e)
                            literal_checks+=1
            if r==0: ns=[7]
            elif r<=3: ns=[7,8,11]
            else: ns=sorted({min(2*r*(r-1)+5,16*r+1),16*r+1})
            for n in ns:
                if h>n:continue
                value=cap(n,H); expected=formula(n,r)
                assert value>=expected,(n,H,value,expected)
                assert (value==expected)==(H==optimum_pattern(r)),(n,H,value,expected)
                if r>=4 and H==matching(r):
                    assert edgecap(n,H,(0,2))==expected
                finite_caps+=1
    # Below the proved regime, matching is not always optimal.
    H=((0,1),(0,2),(0,3),(0,4))
    a,b=cap(8,H),cap(8,matching(4))
    assert a<b
    print(f'n=8,r=4 counterexample to unconditional matching: star={a}, matching={b}')
    print(f'PASS literal fixed-edge comparisons={literal_checks}; exact support cap comparisons={finite_caps}')


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-r',type=int,default=6)
    run(p.parse_args().max_r)
