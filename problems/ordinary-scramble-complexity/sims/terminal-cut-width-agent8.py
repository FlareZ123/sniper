#!/usr/bin/env python3
"""Exact small-instance regression for terminal-tight cut-width theorem.
Python standard library only. Not an implementation of the FPT algorithm.
"""
import argparse
import itertools as it
import random
from collections import Counter


def subsets(v):
    z = v
    while True:
        yield z
        if not z:
            break
        z = (z - 1) & v


def components(v, adj):
    while v:
        todo = c = v & -v
        v ^= todo
        while todo:
            x = todo & -todo
            todo ^= x
            z = adj[x.bit_length()-1] & v
            todo |= z
            c |= z
            v ^= z
        yield c


def capacity(x, edges):
    return sum(w for u, v, w in edges if bool(x >> u & 1) != bool(x >> v & 1))


def crossing_cover(b, ae, t):
    es = [(1 << u) | (1 << v) for u, v, w in ae
          if not (((1 << u) | (1 << v)) & t) and bool(b >> u & 1) != bool(b >> v & 1)]
    vs = 0
    for e in es:
        vs |= e
    return min(x.bit_count() for x in subsets(vs) if all(x & e for e in es))


def masks(c, cuts):
    p = sum(1 << i for i, x in enumerate(cuts) if c & x == c)
    n = sum(1 << i for i, x in enumerate(cuts) if not c & x)
    return p, n


def solve(domains, signs):
    """Return a consistent selection of one component in each domain, or None."""
    def dfs(ds, p, n, chosen):
        while True:
            ds = [tuple(c for c in a if not (signs[c][0] & n or signs[c][1] & p)) for a in ds]
            if any(not a for a in ds):
                return None
            pp, nn = p, n
            for a in ds:
                x, y = signs[a[0]]
                for c in a[1:]:
                    u, v = signs[c]
                    x &= u
                    y &= v
                pp |= x
                nn |= y
            if pp & nn:
                return None
            if (pp, nn) == (p, n):
                break
            p, n = pp, nn
        rem = []
        for a in ds:
            c = next((c for c in a if not (signs[c][0] & ~p or signs[c][1] & ~n)), None)
            if c is None:
                rem.append(a)
            else:
                chosen = chosen + (c,)
        if not rem:
            return chosen
        a = min(rem, key=len)
        rest = rem.copy()
        rest.remove(a)
        for c in a:
            x, y = signs[c]
            out = dfs(rest, p | x, n | y, chosen + (c,))
            if out is not None:
                return out
        return None
    return dfs(list(set(domains)), 0, 0, ())


def compatible(c, z, full):
    p, n = full[c]
    u, v = full[z]
    return not (p & v or n & u)


def width(xs):
    # Dilworth, bipartite maximum matching on strict inclusion.
    mate = {}
    def augment(i, seen):
        for j, y in enumerate(xs):
            if i == j or xs[i] & y != xs[i] or j in seen:
                continue
            seen.add(j)
            if j not in mate or augment(mate[j], seen):
                mate[j] = i
                return True
        return False
    return len(xs) - sum(augment(i, set()) for i in range(len(xs)))


def check(a, p, n, r, h, ae, we, root, stats):
    A = (1 << a)-1
    T = (1 << p)-1
    V = (1 << n)-1
    W = (V ^ A) | T
    q = sum(w == 0 for u, v, w in ae)
    assert h >= r+q and p >= 1
    adj, wadj = [0]*n, [0]*n
    for u,v,w in ae+we:
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    for u,v,w in we:
        wadj[u] |= 1 << v
        wadj[v] |= 1 << u
    assert len(list(components(W, wadj))) == 1
    ds = set()
    for deleted in it.combinations(range(n), h-1):
        mask = V ^ sum(1 << u for u in deleted)
        ds.add(tuple(sorted(c for c in components(mask, adj) if c & root)))
    ds = sorted(ds, key=lambda a: (len(a), a))
    universe = set(c for a0 in ds for c in a0)
    cheap = [x for x in range(1,V,2) if capacity(x, ae+we) < r]
    full = {c:masks(c,cheap) for c in universe}
    ans = solve(ds, full)
    stats['instances'] += 1
    stats['cheap_cuts'] += len(cheap)
    stats['full_yes'] += ans is not None
    d = max(0, min(r,p-(h-r-q)))
    fam = {}
    for x in subsets(W):
        trace = x & T
        if trace and trace != T and capacity(x,we)<d and all(c&T for y in (x,W^x) for c in components(y,wadj)):
            fam.setdefault(trace,[]).append(x)
    w = max((width(xs) for xs in fam.values()),default=0)
    stats['width_max'] = max(stats['width_max'],w)
    stats['width_sum'] += w
    critical = []
    grouped = []
    for b in range(1,A,2):
        if p+crossing_cover(b,ae,T)<h:
            continue
        xlist = [x for x in fam.get(b&T,[]) if capacity(x,we)+capacity(b,ae)<r]
        if xlist:
            grouped.append((b,xlist))
            critical.extend(b|x for x in xlist)
    assert len(set(critical)) == len(critical)
    assert set(critical) <= set(cheap)
    stats['critical_cuts'] += len(critical)
    stats['nonempty_critical'] += bool(critical)
    reds = {c:masks(c,critical) for c in universe}
    ex = sorted(c for c in universe if not c&T)
    assert all(c & ~A == 0 for c in ex)
    ans2 = None
    for ff in range(1<<len(ex)):
        f = {c for i,c in enumerate(ex) if ff>>i&1}
        allowed = {c for c in universe if (c&T or c in f) and all(compatible(c,z,full) for z in f)}
        d2 = [tuple(c for c in a0 if c in allowed) for a0 in ds]
        ans2 = solve(d2,reds)
        if ans2 is not None:
            assert all(compatible(c,z,full) for c,z in it.combinations(ans2,2)), (a,p,n,r,h,ae,we,root,ans2)
            break
    assert (ans is None) == (ans2 is None), (a,p,n,r,h,ae,we,root,ans,ans2)
    if ans is not None:
        for b,xs in grouped:
            pos = [x for x in xs if any(c & (b|x)==c for c in ans)]
            neg = [x for x in xs if x not in pos]
            assert all(any(not c&(b|x) for c in ans) for x in neg)
            assert not any(x&y==x for x in pos for y in neg)
            mins = [x for x in pos if not any(z!=x and z&x==z for z in pos)]
            maxs = [x for x in neg if not any(z!=x and z&x==x for z in neg)]
            markers = 0
            for x in mins:
                for y in maxs:
                    diff = x & ~y
                    assert diff
                    markers |= diff & -diff
            assert markers.bit_count() <= w*w
            assert not any(x&markers==y&markers for x in pos for y in neg)
            stats['marker_checks']+=1


def random_case(rng):
    p = rng.randint(2,4)
    a = p+rng.randint(0,3)
    n = a+rng.randint(1,4)
    verts = list(range(p))+list(range(a,n))
    we = []
    for i in range(1,len(verts)):
        we.append((verts[rng.randrange(i)], verts[i],rng.choice([1,1,1,2])))
    for u,v in it.combinations(verts,2):
        if rng.random()<.17:
            we.append((u,v,rng.choice([1,1,2,3])))
    ae = [(u,v,rng.choice([0,1,1,2])) for u,v in it.combinations(range(a),2) if rng.random()<.23]
    q = sum(w==0 for u,v,w in ae)
    r = rng.randint(2, min(5,n))
    h = r+q+rng.choice([0,0,0,1])
    if h>n:
        return None
    root = rng.randrange(1,1<<a)
    return a,p,n,r,h,ae,we,root


def cycle_case(rng):
    p=3; a=p+rng.randrange(1,3); n=a+rng.randrange(3,6)
    verts=list(range(p))+list(range(a,n)); rng.shuffle(verts)
    we=[(verts[i-1],v,1) for i,v in enumerate(verts)]
    ae=[(u,v,rng.choice([1,1,2])) for u,v in it.combinations(range(a),2) if rng.random()<.3]
    r=rng.randint(3,5); h=r
    root=(1<<a)-1
    return a,p,n,r,h,ae,we,root


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=80154);ap.add_argument('--trials',type=int,default=300); args=ap.parse_args()
    rng=random.Random(args.seed); stats=Counter()
    for i in range(args.trials):
        case=cycle_case(rng) if i%4==0 else random_case(rng)
        if case is not None:
            check(*case,stats)
    print(dict(stats))

if __name__=='__main__':
    main()
