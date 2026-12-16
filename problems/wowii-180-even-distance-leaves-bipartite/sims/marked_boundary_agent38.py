#!/usr/bin/env python3
"""Exact small checks for marked boundary and incidence construction (Python 3)."""
from itertools import combinations, product
from random import Random


def maskset(mask):
    return {i for i in range(mask.bit_length()) if mask >> i & 1}


def alpha(adj, verts):
    if not verts:
        return 0
    v = min(verts)
    return max(alpha(adj, verts-{v}), 1+alpha(adj, verts-{v}-adj[v]))


def closed(adj, r):
    return set(r).union(*(adj[v] for v in r)) if r else set()


def components(adj, verts):
    left = set(verts)
    out = []
    while left:
        comp = {left.pop()}
        todo = list(comp)
        while todo:
            new = adj[todo.pop()] & left
            left -= new
            comp |= new
            todo += list(new)
        out.append(comp)
    return out


def cost(adj, col, r, q, verts=None, anchored=None):
    if verts is None:
        verts = set(range(len(adj)))
    if anchored is None:
        anchored = verts
    assert r <= verts
    assert verts <= closed(adj, r) | {v for v in verts if col[v] in q}
    # Contract selected Y components; construct the actual H[R union U_Q].
    n = len(adj)
    g = {v: adj[v] & r for v in r}
    for i in q:
        g[n+i] = {v for v in r if col[v] == i}
        for v in g[n+i]:
            g[v].add(n+i)
    comps = components(g, set(g))
    assert all(c & anchored or any(v >= n for v in c) for c in comps)
    return len(r) + len(comps) - len({col[v] for v in r}-q)


def marked2(adj, col, verts, mark):
    """For alpha <= 2 return (R,Q), mark selected or not dominated."""
    active = {col[v] for v in verts}
    if len(active) <= 2:
        return set(), active
    unmarked = sorted(v for v in verts if col[v] != mark)
    for x, y in combinations(unmarked, 2):
        if col[x] != col[y] and y not in adj[x]:
            return {x,y}, set()
    x, y = next((x,y) for x,y in combinations(unmarked,2) if col[x] != col[y])
    r = {x,y}
    return r, ({mark} if verts - closed(adj,r) else set())


def marked_ok(col,r,q,mark):
    return mark in q or mark not in {col[v] for v in r}


def unmarked3(adj,col,verts):
    if not verts:
        return set(), set()
    if alpha(adj,verts) <= 2:
        return marked2(adj,col,verts,-1)
    y = min(verts)
    r,q = marked2(adj,col,verts-{y}-adj[y],col[y])
    assert marked_ok(col,r,q,col[y])
    return r|{y},q


def incidence(adj,col,r,anchored):
    """Connect each component-fiber block, retaining an attachment if necessary."""
    q = {col[v] for v in r}
    initial = set(q)
    # Connectivity of original selected Y components within the enlarged graph.
    def groups(q):
        n = len(adj)
        g = {v: adj[v] & r for v in r}
        for i in q:
            g[n+i] = {v for v in r if col[v] == i}
            for v in g[n+i]:
                g[v].add(n+i)
        c = components(g,set(g))
        if any(not (p & anchored) and not any(v >= n for v in p) for p in c):
            return None
        return {frozenset(p & r) for p in c}
    target = groups(q)
    for i in sorted(initial):
        if groups(q-{i}) == target:
            q.remove(i)
    return q, len(target), len(initial)-len(q)


def test(adj,col,anchors,rng):
    verts=set(range(len(adj)))
    a=alpha(adj,verts)
    count2=count3=0
    if a<=2:
        for mark in sorted(set(col)|{-1}):
            r,q=marked2(adj,col,verts,mark)
            assert marked_ok(col,r,q,mark)
            assert cost(adj,col,r,q)<=2
            count2+=1
    if a<=3:
        r,q=unmarked3(adj,col,verts)
        assert cost(adj,col,r,q)<=max(2,a)
        count3+=1
    # Random dominating sets, using one maximal independent set as baseline.
    order=list(verts); rng.shuffle(order)
    d=set()
    for v in order:
        if v not in closed(adj,d): d.add(v)
    r=set(d)
    for v in verts-d:
        if rng.randrange(3)==0: r.add(v)
    for an in [verts,anchors]:
        q,b,omitted=incidence(adj,col,r,an)
        assert cost(adj,col,r,q,anchored=an)==len(r)+b-omitted
        if an==verts:
            assert cost(adj,col,r,q)<=len(r)+len(components(adj,r))//2
    return count2,count3


def main():
    rng=Random(381203)
    c2=c3=ct=0
    # Exhaust every graph through order 4 and every assignment to 3 labelled centers.
    for n in range(1,5):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            adj=[set() for _ in range(n)]
            for e,(x,y) in enumerate(es):
                if mask>>e&1: adj[x].add(y);adj[y].add(x)
            for col in product(range(3),repeat=n):
                a,b=test(adj,col,{v for v in range(n) if rng.randrange(2)},rng)
                c2+=a;c3+=b;ct+=1
    # Larger finite diagnostics only; no claim of exhaustive general proof.
    for _ in range(2000):
        n=rng.randrange(5,13); m=rng.randrange(1,7)
        p=rng.choice([.2,.4,.6,.8]); adj=[set() for _ in range(n)]
        for x,y in combinations(range(n),2):
            if rng.random()<p: adj[x].add(y);adj[y].add(x)
        col=tuple(rng.randrange(m) for _ in range(n))
        a,b=test(adj,col,{v for v in range(n) if rng.randrange(2)},rng)
        c2+=a;c3+=b;ct+=1
    # Two-mark obstruction, C5, fibers {0},{1,2},{3,4}.
    adj=[{(i-1)%5,(i+1)%5} for i in range(5)]; col=(0,1,1,2,2)
    best=99
    for rmask in range(32):
        r=maskset(rmask)
        for qmask in range(8):
            q=maskset(qmask)
            if not all(marked_ok(col,r,q,i) for i in [1,2]): continue
            if set(range(5)) <= closed(adj,r)|{v for v in range(5) if col[v] in q}:
                best=min(best,cost(adj,col,r,q))
    assert best==3
    print(f'PASS {ct} instances; {c2} marked-alpha<=2 certificates; {c3} alpha<=3 certificates; {2*ct} incidence constructions; C5 two-mark optimum {best}')

if __name__=='__main__': main()
