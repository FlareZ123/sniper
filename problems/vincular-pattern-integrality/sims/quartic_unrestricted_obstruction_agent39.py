#!/usr/bin/env python3
"""Exact diagnostics for quartic-unrestricted-obstruction-agent39.md."""
from bisect import bisect_left
from collections import Counter, defaultdict, deque
from fractions import Fraction as Q
from itertools import product
import random

L = ((0,1),(1,2),(2,3),(3,0))
R = ((0,4),(4,5),(5,6),(6,0))
EDGES = L + R
ADJ = {v: sorted(b for a,b in EDGES if a == v) for v in range(7)}
PATHS = {}
for u in range(7):
    for v in range(7):
        if u == v:
            PATHS[u,v] = ()
            continue
        queue, seen = deque([(u,())]), {u}
        while queue:
            s, path = queue.popleft()
            if s == v:
                PATHS[u,v] = path
                break
            for t in ADJ[s]:
                if t not in seen:
                    seen.add(t)
                    queue.append((t,path+((s,t),)))
        assert (u,v) in PATHS
        if (u,v) in EDGES:
            assert PATHS[u,v] == ((u,v),)

VE = [(i,j) for i in range(4) for j in range(4) if i//2 == j//2]
ASSIGNMENTS = list(product(range(2),repeat=4))


def violated(i,j,b,d):
    assert i//2 == j//2
    return (b == d) if i == j and i%2 == 1 else (b != d)


def K(x,y):
    z = sum(violated(i,j,x[i],y[j]) for i,j in VE)
    assert z%2 == 0
    return z//2


def local_vec(P,abc):
    a,b,c = abc
    u,v = bisect_left(P,b),bisect_left(P,c)
    bit = int(a>b)
    out = [0]*16
    for edge in PATHS[u,v]:
        out[2*EDGES.index(edge)+bit] += 1
    return tuple(out)


def cross_weight(A,B):
    return sum(A[2*i+b]*B[8+2*j+d] for i,j in VE
               for b,d in product(range(2),repeat=2) if violated(i,j,b,d))


def flow_span(w):
    if len(w) < 8:
        return 0
    P = w[:6]
    if tuple(sorted(P)) != P or w[6] >= P[0] or w[-1] >= P[0]:
        return 0
    x = [0]*16
    for i in range(6,len(w)-1):
        for j,c in enumerate(local_vec(P,w[i-1:i+2])):
            x[j] += c
    assert len({x[2*i]+x[2*i+1] for i in range(4)}) == 1
    assert len({x[8+2*i]+x[8+2*i+1] for i in range(4)}) == 1
    z = cross_weight(x,x)
    assert z%2 == 0
    return z//2


def shape_from_edges(k,e):
    r,n = [],1
    for j in range(k-1):
        if j in e:
            n += 1
        else:
            r.append(n)
            n = 1
    r.append(n)
    return tuple(r)


UTYPES = defaultdict(list)
for q in range(8,15):
    for i,j in product(range(5,q-2),repeat=2):
        if set(range(7))|{q-1}|set(range(i,i+3))|set(range(j,j+3)) != set(range(q)):
            continue
        shape = shape_from_edges(q,set(range(6))|{i,i+1,j,j+1})
        UTYPES[shape].append((i,j))


def coefficient(shape,selected):
    """Compact half-integral coefficient of the selected order type."""
    P = selected[:6]
    if tuple(sorted(P)) != P or selected[6] >= P[0] or selected[-1] >= P[0]:
        return Q(0)
    return Q(sum(cross_weight(local_vec(P,selected[i:i+3]),
                              local_vec(P,selected[j:j+3]))
                 for i,j in UTYPES[shape]),2)


def compositions(n,r):
    if r == 0:
        if n == 0:
            yield ()
    elif r == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for rest in compositions(n-i,r-1):
                yield (i,)+rest


def placements(shape,n):
    if sum(shape) > n:
        return
    for gs in compositions(n-sum(shape),len(shape)-1):
        ind,start = [],0
        for i,k in enumerate(shape):
            ind.extend(range(start,start+k))
            start += k
            if i < len(gs):
                start += gs[i]
        assert ind[0] == 0 and ind[-1] == n-1
        yield tuple(ind)


def literal_span(w):
    z = Q(0)
    for s in UTYPES:
        for inds in placements(s,len(w)):
            z += coefficient(s,tuple(w[i] for i in inds))
    return z


def realize(cats,swaps):
    step = len(cats)+10
    P = tuple(step*i for i in range(1,7))
    cur,X = [0]*7,[]
    for c in cats:
        cur[c] += 1
        X.append(step*c+cur[c])
    for i in swaps:
        assert cats[i] == cats[i+1]
        X[i],X[i+1] = X[i+1],X[i]
    return P+tuple(X)


def cycle(bits,side,N):
    vs = (0,1,2,3) if side == 0 else (0,4,5,6)
    cats = tuple(v for v in vs for _ in range(N))
    swaps = tuple((i+1)*N-2 for i,b in enumerate(bits) if b)
    return cats,swaps


def special(x,y,m,n,N):
    C,swaps = [0]*N,[]
    for bits,side,t in [(x,0,m),(y,1,n)]:
        cats,S = cycle(bits,side,N)
        for _ in range(t):
            swaps.extend(len(C)+s for s in S)
            C.extend(cats)
    C.extend([0]*N)
    return realize(tuple(C),tuple(swaps))


def local_type(P,w):
    ranks = {z:i for i,z in enumerate(sorted(w))}
    return tuple(bisect_left(P,v) for v in w),tuple(ranks[z] for z in w)


def main():
    distribution = Counter(K(x,y) for x in ASSIGNMENTS for y in ASSIGNMENTS)
    assert distribution == {1:64,2:128,3:64}
    options = [[(b,d) for b in range(2) for d in range(2) if violated(i,j,b,d)]
               for i,j in VE]
    successes = 0
    for choices in product(*options):
        if all(sum(x[i]==b and y[j]==d for (i,j),(b,d) in zip(VE,choices)) == K(x,y)
               for x in ASSIGNMENTS for y in ASSIGNMENTS):
            successes += 1
    assert successes == 0
    print("Boolean 256 assignments; 256 unit orientation choices; no representation")

    assert (sum(map(len,UTYPES.values())),len(UTYPES),max(map(len,UTYPES)),
            max(map(sum,UTYPES))) == (42,20,4,14)
    rng = random.Random(405739)
    count,positive = 0,0
    for n in range(8,21):
        for _ in range(12):
            P = tuple(range(100,700,100))
            pool = [x for x in range(1,700) if x not in P]
            ends = rng.sample(range(1,100),2)
            X = (ends[0],)+tuple(rng.sample([x for x in pool if x not in ends],n-8))+(ends[1],)
            w = P+X
            f = flow_span(w)
            assert f == literal_span(w),(w,f)
            positive += f>0
            count += 1
    for _ in range(20):
        n = rng.randrange(8,19)
        w = tuple(rng.sample(range(n),n))
        assert flow_span(w) == literal_span(w)
        count += 1
    assert (count,positive) == (176,113)
    print("42 union configurations / 20 shapes; 176 literal vs flow PASS; 113 positive")

    count = 0
    for x in ASSIGNMENTS:
        for y in ASSIGNMENTS:
            for m,n in ((0,0),(0,1),(1,0),(1,1),(2,3)):
                assert flow_span(special(x,y,m,n,4)) == m*n*K(x,y)
                count += 1
    assert count == 1280
    print("1280 special span identities PASS")

    count = 0
    for side in range(2):
        N = 8
        for k in range(1,7):
            by = {}
            for bits in ASSIGNMENTS:
                C,S = cycle(bits,side,N)
                w = realize(C+C,S+tuple(len(C)+i for i in S))
                P,X = w[:6],w[6:]
                for i,b in enumerate(bits):
                    counts = Counter(local_type(P,X[j:j+k]) for j in range(i*N,(i+1)*N))
                    if (i,b) in by:
                        assert by[i,b] == counts
                    else:
                        by[i,b] = counts
                    count += 1
    assert count == 768
    print("768 per-run local-type comparisons PASS")


if __name__ == "__main__":
    main()
