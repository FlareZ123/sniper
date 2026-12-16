#!/usr/bin/env python3
"""Monotone atom algorithm for <=2 incomparable exceptional rows.
All intermediate exceptional patterns are obtained within a square (or edge).
No search over atom subsets is used. Original literal moves are replayed.
"""
from nci_weighted_exception_agent3 import (
    bits, adjust_chi, LiteralGame, TwoLayer, Antichain,
    simplex_facets, set_weight,
)
from collections import deque
import random


def effective(q, x, ys):
    p = sum(max(q.w[y], 0) for y in ys)
    n = sum(min(q.w[y], 0) for y in ys)
    # Width and pairwise bounds imply subset-shift intervals have no gaps.
    assert all(q.guard(x, q.w[y]) for y in ys)
    return -q.M[x] - p, q.Kx[x] - n


def within(iv, b):
    return iv[0] <= b <= iv[1]


def schedule(a):
    q, g = a.q, a.g
    A, Y = set(bits(a.A)), list(bits(a.Y))
    assert len(Y) <= 2
    J = {x: {y for y in Y if g.up[x] >> y & 1} for x in A}
    L = {x: effective(q,x,set(Y)-J[x]) for x in A}
    T = sum(q.w[x] for x in A)
    for x in A:
        assert within(L[x],0) and within(L[x],T-q.w[x])
        assert all(within(L[x],q.w[z]) for z in A-{x})
    for y in Y:
        iy = effective(q,y,set(Y)-{y})
        assert all(within(iy,b) for b in [0,T]+[q.w[x] for x in A])
    left = set(A)
    b = 0
    atom_order = []
    while left:
        pos = {x for x in left if q.w[x] > 0}
        neg = {x for x in left if q.w[x] < 0}
        zero = left-pos-neg
        x = min(zero or ((pos if b<=0 else neg) if pos and neg else left))
        assert within(L[x], b)
        atom_order.append(x)
        b += q.w[x]
        left.remove(x)

    w = [q.w[y] for y in Y]
    masks = list(range(1<<len(Y)))
    sw = [sum(w[i] for i in range(len(Y)) if m>>i&1) for m in masks]
    def graph(b):
        adj = {m:[] for m in masks}
        axes = set()
        for m in masks:
            for i,y in enumerate(Y):
                if not(m>>i&1) and q.guard(y,b+sw[m]):
                    n=m^(1<<i)
                    adj[m].append(n); adj[n].append(m); axes.add(i)
        assert len(axes)==len(Y)
        active = {m for m in masks if adj[m]} if Y else {0}
        return adj,active
    def path(adj,s,t):
        parents={s:None}; todo=deque([s])
        while todo:
            m=todo.popleft()
            if m==t:
                p=[]
                while parents[m] is not None:
                    p.append(m); m=parents[m]
                return p[::-1]
            for n in adj[m]:
                if n not in parents: parents[n]=m; todo.append(n)
        raise AssertionError(('square disconnected',s,t))
    def walk(adj,s,t):
        for n in path(adj,s,t):
            i=(s^n).bit_length()-1
            a.set_y(Y[i],bool(n>>i&1)); s=n
        return s

    b = 0; m=0; bridge_shifts=0; free=0
    for x in atom_order:
        adj,active = graph(b)
        _,next_active=graph(b+q.w[x])
        assert m in active
        j=sum(1<<i for i,y in enumerate(Y) if y in J[x])
        legal=[s for s in masks if not(s&j) and q.guard(x,b+sw[s])]
        assert legal
        if not j: free+=1
        ok=[s for s in legal if s in active and (s|j) in next_active]
        assert ok, ('bridge missing',x,b,legal,active,next_active)
        bridge_shifts += legal[0] not in ok
        m=walk(adj,m,ok[0]); a.add_atom(x); m|=j; b+=q.w[x]
        assert q.W(g.state)==b+sw[m]
    adj,active=graph(b)
    assert masks[-1] in active and m in active
    walk(adj,m,masks[-1]); a.finish()
    assert sorted(x for x,p in g.word if x in A and p)==sorted(A)
    assert not any(x in A and not p for x,p in g.word)
    return len(g.word),bridge_shifts,free


def structured(rng,n,keep):
    F=adjust_chi(simplex_facets(n,n-1))
    q0=TwoLayer(LiteralGame.from_facets(F))
    targets={s:rng.choice([-4,-3,-2,-1,1,2,3,4]) for s in keep}
    targets.update({1<<i:rng.randrange(-4,5) for i in range(n)})
    for x in bits(q0.P):
        s=q0.g.rows[x]; set_weight(F,s,q0.w[x],targets.get(s,0))
    F=adjust_chi(F)
    a=Antichain(TwoLayer(LiteralGame.from_facets(F)))
    assert {a.g.rows[x]:a.q.w[x] for x in bits(a.Y)} == {s:targets[s] for s in keep}
    assert all(a.q.w[a.g.rows.index(s)]==v for s,v in targets.items())
    return (len(a.g.rows),schedule(a))


def test():
    rng=random.Random(3012026)
    count=[0,0,0]; mixed=0; totals=[0,0,0]; maxword=0
    for _ in range(600):
        n=rng.randrange(5,11)
        F=[rng.randrange(1,1<<n) for _ in range(rng.randrange(5,18))]
        F=[f for f in F if f.bit_count()<=4]
        if not F:continue
        F=adjust_chi(F)
        a=Antichain(TwoLayer(LiteralGame.from_facets(F)))
        k=a.Y.bit_count()
        if k>2:continue
        count[k]+=1
        mixed+=k==2 and len({a.q.w[y]>0 for y in bits(a.Y)})==2
        r=schedule(a)
        for i,v in enumerate(r):totals[i]+=v
        maxword=max(maxword,r[0])
    print('random counts by exceptions',count,'mixed',mixed,'moves,bridge shifts,free atoms',totals,'maxword',maxword,flush=True)
    for keep in [(7,28),(7,56),(7,11),(3,12),(3,6)]:
        for _ in range(2): print('structured',keep,structured(rng,6,keep),flush=True)
    print('PASS',flush=True)

if __name__=='__main__':test()
