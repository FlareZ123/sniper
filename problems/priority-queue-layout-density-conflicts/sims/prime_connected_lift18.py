#!/usr/bin/env python3
"""Exact diagnostics for A18's high-connectivity prime equality lift.
No external libraries. Finite tests are not premises of the universal proof.
"""
from itertools import combinations, permutations, product
from random import Random
import argparse


def graph(n, edges):
    g = [0] * n
    for u, v in edges:
        assert u != v
        g[u] |= 1 << v
        g[v] |= 1 << u
    return tuple(g)


def edge(g, u, v):
    return bool(g[u] & (1 << v))


def represented(h, r):
    assert len(h) == len(r)
    assert all(i <= r[i] < len(h) for i in range(len(h)))
    return graph(len(h), ((i, j) for i in range(len(h)) for j in range(i+1, r[i]+1) if h[i] < h[j]))


def literal(h, r):
    n = len(h)
    d = n+1
    l = [-d*r[i]-(i+1) for i in range(n)]
    e = [-d*i for i in range(n)]
    w = [d*h[i]-i+n for i in range(n)]
    assert len(set(l+e)) == 2*n and len(set(w)) == n
    assert all(l[i] < e[i] for i in range(n))
    return graph(n, ((i,j) for i,j in combinations(range(n),2)
                     if l[i] < e[j] < e[i] and w[j] > w[i]))


def connected(g, deleted=0):
    rem = ((1 << len(g))-1) ^ deleted
    if not rem:
        return True
    todo = rem & -rem
    seen = todo
    while todo:
        x = todo & -todo
        todo ^= x
        new = g[x.bit_length()-1] & rem & ~seen
        seen |= new
        todo |= new
    return seen == rem


def prime(g):
    """Independent minimal-module closure for every pair, not a hierarchy test."""
    n = len(g)
    allv = (1 << n)-1
    for i, j in combinations(range(n),2):
        s = (1 << i) | (1 << j)
        seen_union = g[i] | g[j]
        seen_intersection = g[i] & g[j]
        # Every outside vertex meeting both an edge and a nonedge to s is forced.
        todo = (seen_union ^ seen_intersection) & ~s & allv
        while todo:
            x = todo & -todo
            s |= x
            adj = g[x.bit_length()-1]
            seen_union |= adj
            seen_intersection &= adj
            todo = (seen_union ^ seen_intersection) & ~s & allv
        if s != allv:
            return False
    return True


def lift(h, r, k):
    """Construct *only* anchor/reach/height data and the named vertices."""
    assert k >= 2 and len(h) == len(r) and len(h) >= 1
    # C indices are 1..2k. P_j=[1,j], S_j=[j,2k].
    names = []
    for i in range(len(h)):
        names.extend((i,t,0) for t in ('u','v','z'))
        for j in range(1,2*k+1):
            if j == 1:
                names.extend((i,'P',q) for q in range(k,2*k))
            if 2 <= j <= k+1:
                names.append((i,'S',j))
            names.append((i,'C',j))
    pos = {v: i for i,v in enumerate(names)}
    lo = min(h)
    hh, rr = [], []
    for i,t,j in names:
        if t == 'C':
            hh.append(h[i]); rr.append(pos[r[i],'C',2*k])
        elif t in ('u','v','z'):
            hh.append(lo + {'u':-3,'v':-1,'z':-2}[t])
            rr.append(pos[i,'C',k if t == 'z' else 2*k])
        elif t == 'P':
            hh.append(lo-4); rr.append(pos[i,'C',j])
        else:
            assert t == 'S'
            hh.append(lo-4); rr.append(pos[i,'C',2*k])
    return names, hh, rr


def expected(g, names, k):
    """Independent graph specification, no order/height/reach comparisons."""
    n = len(names)
    es = []
    for a,b in combinations(range(n),2):
        i,t,j = names[a]; i2,t2,j2 = names[b]
        if i != i2:
            yes = t == t2 == 'C' and edge(g,i,i2)
        elif t == t2 == 'C':
            yes = False
        elif t != 'C' and t2 != 'C':
            yes = {t,t2} in ({'u','v'},{'u','z'})
        else:
            if t == 'C':
                t,t2,j,j2 = t2,t,j2,j
            assert t2 == 'C'
            yes = t in ('u','v') or (t=='z' and j2 <= k) or (t=='P' and j2 <= j) or (t=='S' and j2 >= j)
        if yes:
            es.append((a,b))
    return graph(n,es)


def verify_geometry(h, r, k, check_prime=True, check_cuts=False):
    g = represented(h,r)
    names,hh,rr = lift(h,r,k)
    gg = represented(hh,rr)
    assert gg == literal(hh,rr) == expected(g,names,k)
    assert len(gg) == (4*k+3)*len(g)
    assert min(x.bit_count() for x in gg) == k
    if connected(g):
        assert connected(gg)
        if check_prime:
            assert prime(gg)
        if check_cuts:
            for s in range(k):
                for ds in combinations(range(len(gg)),s):
                    deleted = sum(1 << x for x in ds)
                    assert connected(gg,deleted)
            # Removing the neighbors of P_k isolates it.
            v = names.index((0,'P',k))
            assert not connected(gg,gg[v])
    else:
        assert not connected(gg)
    return names,gg


# Integer matrices represented by 4-tuples.
I = (1,0,0,1)
Z = (0,0,0,0)
def mm(a,b):
    return (a[0]*b[0]+a[1]*b[2],a[0]*b[1]+a[1]*b[3],a[2]*b[0]+a[3]*b[2],a[2]*b[1]+a[3]*b[3])
def add(a,b):
    return tuple(x+y for x,y in zip(a,b))
def sm(c,a):
    return tuple(c*x for x in a)


def count(g, lists, mats):
    """Independent proper-color search with MRV and literal ordered product."""
    n = len(g)
    assignment = [-1]*n
    count = 0
    total = Z
    def rec(remaining):
        nonlocal count,total
        if not remaining:
            m = I
            for i,c in enumerate(assignment):
                m = mm(m,mats[i][c])
            total = add(total,m); count += 1
            return
        todo = remaining
        best = -1; choices = 8; bestdeg = -1
        while todo:
            bit = todo & -todo; todo ^= bit; v = bit.bit_length()-1
            allowed = lists[v]
            nbr = g[v] & ~remaining
            while nbr:
                b = nbr & -nbr; nbr ^= b
                allowed &= ~(1 << assignment[b.bit_length()-1])
            if not allowed:
                return
            d = (g[v] & remaining).bit_count()
            if best < 0 or allowed.bit_count() < choices.bit_count() or (allowed.bit_count()==choices.bit_count() and d>bestdeg):
                best,choices,bestdeg = v,allowed,d
        while choices:
            b = choices & -choices; choices ^= b
            assignment[best] = b.bit_length()-1
            rec(remaining ^ (1 << best))
        assignment[best] = -1
    rec((1 << n)-1)
    return count,total


def verify_counts(h,r,k,rng):
    g = represented(h,r)
    names,gg = verify_geometry(h,r,k,False)
    lists = [rng.randrange(1,8) for _ in g]
    mats = [[tuple(rng.randrange(-2,3) for _ in range(4)) for c in range(3)] for i in g]
    newlists = [lists[i] if t=='C' else 7 for i,t,j in names]
    newmats = [mats[i] if t=='C' and j==1 else [I]*3 for i,t,j in names]
    n0,m0 = count(g,lists,mats)
    n1,m1 = count(gg,newlists,newmats)
    factor = 2 ** (len(g)*(2*k+1))
    assert n1 == n0*factor and m1 == sm(factor,m0)


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--quick',action='store_true'); args=ap.parse_args()
    rng=Random(1805848)
    geometries=0; primecases=0; cuts=0; counts=0
    for n in range(1,5):
        # Exhaustive labeled geometric encodings with distinct heights; independent tie samples below.
        for h in permutations(range(n)):
            for r in product(*(range(i,n) for i in range(n))):
                g=represented(h,r)
                verify_geometry(h,r,2,check_prime=True,check_cuts=False)
                geometries+=1; primecases+=connected(g)
    for _ in range(100 if args.quick else 350):
        n=rng.randrange(1,8)
        h=tuple(rng.randrange(-3,4) for i in range(n)); r=tuple(rng.randrange(i,n) for i in range(n))
        k=rng.randrange(2,5)
        g=represented(h,r)
        verify_geometry(h,r,k,check_prime=True)
        geometries+=1; primecases+=connected(g)
    for k in range(2,5):
        for h,r in [((0,),(0,)),((0,1),(1,1)),((0,1,2),(2,2,2))]:
            if k==4 and len(h)>1: continue
            verify_geometry(h,r,k,check_cuts=True)
            cuts+=1
    for n in (1,2):
        for _ in range(8 if args.quick else 40):
            h=tuple(rng.randrange(-2,3) for i in range(n)); r=tuple(rng.randrange(i,n) for i in range(n))
            verify_counts(h,r,2,rng); counts+=1
    # Non-3-colorable complete core: K4 must remain impossible despite new structure.
    h=(0,1,2,3);r=(3,3,3,3)
    names,gg=verify_geometry(h,r,2)
    num,_=count(gg,[7]*len(gg),[[I]*3 for _ in gg]);assert num==0
    geometries+=1;primecases+=1
    print(f'PASS: {geometries} literal lifts; {primecases} complete primeness closure checks; {cuts} exact vertex-cut checks; {counts} signed ordered count checks; K4 infeasibility.')

if __name__=='__main__': main()
