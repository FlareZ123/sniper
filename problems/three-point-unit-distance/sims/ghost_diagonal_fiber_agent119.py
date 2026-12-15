"""Exact finite illustrations for ghost-diagonal-and-fiber-energy-agent119.md."""
from collections import Counter
from itertools import combinations, product
from math import prod
from functools import lru_cache

SCALE = 10**12

def lines(X):
    if not X:
        return []
    return [m for j in range(len(X[0]))
            for m in Counter(a[:j] + a[j+1:] for a in X).values()
            if m >= 2]

def floor_cuberoot(a):
    lo, hi = 0, 1
    while hi**3 <= a:
        hi *= 2
    while hi - lo > 1:
        mid = (hi + lo) // 2
        if mid**3 <= a:
            lo = mid
        else:
            hi = mid
    return lo

@lru_cache(None)
def energy_interval(m):
    """Integer lower and upper bounds for SCALE*(m**(4/3)-m)."""
    N = m**4 * SCALE**3
    r = floor_cuberoot(N)
    lo = r - m*SCALE
    return lo, lo + int(r**3 != N)

def check_energy(X):
    n = len(X)
    if n == 0:
        return
    ms = lines(X)
    assert sum(m*m-m for m in ms) <= n*n-n
    assert prod(m**m for m in ms) <= n**n
    if not ms or (len(ms) == 1 and ms[0] == n):
        return
    assert sum(energy_interval(m)[1] for m in ms) <= energy_interval(n)[0], (X, ms)

def add(a, b):
    return tuple(x+y for x, y in zip(a, b))

def sub(a, b):
    return tuple(x-y for x, y in zip(a, b))

def dot(a, b):
    return sum(x*y for x, y in zip(a, b))

def image(x, vecs):
    return tuple(sum(a*v[j] for a, v in zip(x, vecs)) for j in range(3))

def sqdist(a,b):
    v = sub(a,b)
    return dot(v,v)

def check_ghost(X, box, vecs, length2):
    Q = {image(x, vecs) for x in box}
    P = {image(x, vecs) for x in X}
    if len(P) != len(X):
        return False, 0, 0
    edges = [(p,q) for p,q in combinations(X,2)
             if sqdist(image(p,vecs), image(q,vecs)) == length2]
    sums = [add(image(p,vecs),image(q,vecs)) for p,q in edges]
    if len(set(sums)) != len(sums):
        return False, 0, 0
    seen = set()
    nonpairwise_cuts = 0
    for p,q in edges:
        p0,q0 = image(p,vecs),image(q,vecs)
        active = [i for i in range(len(p)) if p[i] != q[i]]
        ds = [tuple((q[i]-p[i])*v for v in vecs[i]) for i in active]
        orth = all(dot(a,b)==0 for a,b in combinations(ds,2))
        edgeghosts = set()
        for mask in range(1,(1<<len(active))-1):
            u,v = list(p),list(q)
            for k,i in enumerate(active):
                if mask>>k&1:
                    u[i],v[i] = v[i],u[i]
            u,v = image(u,vecs),image(v,vecs)
            if u in (p0,q0) or v in (p0,q0) or sqdist(u,v)!=length2:
                continue
            assert u in Q and v in Q
            assert add(u,v)==add(p0,q0)
            assert not (u in P and v in P)
            edgeghosts.add(tuple(sorted((u,v))))
        assert not (seen & edgeghosts)
        seen |= edgeghosts
        if orth:
            assert len(edgeghosts)==2**(len(active)-1)-1
        elif edgeghosts:
            nonpairwise_cuts += 1
    H = Q-P
    pool = {tuple(sorted((p,q))) for p,q in combinations(Q,2)
            if (p in H or q in H) and sqdist(p,q)==length2}
    assert seen <= pool
    return True, len(seen), nonpairwise_cuts

def subsets(box):
    for mask in range(1<<len(box)):
        yield [box[i] for i in range(len(box)) if mask>>i&1]

def main():
    energy_count = 0
    for d in range(1,5):
        box = list(product(range(2),repeat=d))
        for X in subsets(box):
            check_energy(X)
            energy_count += 1
    # Also exhaust every subset of 3 x 3; nonbinary line lengths matter.
    for X in subsets(list(product(range(3),repeat=2))):
        check_energy(X)
        energy_count += 1
    passed = ghosts = nonpairwise = 0
    examples = [
        ([(3,0,0),(0,4,0)],25),
        ([(1,0,0),(0,2,0),(0,0,2)],9),
        ([(1,1,0),(2,-1,0),(0,0,4)],25),
        ([(1,0,0),(1,0,0),(0,1,0)],2),
        ([(1,0,0),(0,1,0),(0,0,1)],1),
    ]
    for vecs,r2 in examples:
        box = list(product(range(2),repeat=len(vecs)))
        for X in subsets(box):
            ok,g,k = check_ghost(X,box,vecs,r2)
            passed += ok
            ghosts += g
            nonpairwise += k
    assert passed == 816
    assert ghosts > 0 and nonpairwise > 0
    print(f"PASS: {energy_count} finite fiber sets; {passed} eligible ghost sets; "
          f"{ghosts} distinct-per-set ghost charges; {nonpairwise} non-pairwise cut edges")

if __name__ == "__main__":
    main()
