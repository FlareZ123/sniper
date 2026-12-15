#!/usr/bin/env python3
"""Exact diagnostics for intrinsic interval-module quotient width (issue #5848).
The finite checks are not premises of the universal analytic proof.
"""
from functools import lru_cache
from itertools import combinations, permutations, product
import argparse
import random


def graph(n, edges):
    g = [0] * n
    for u, v in edges:
        g[u] |= 1 << v
        g[v] |= 1 << u
    return tuple(g)


def edge(g, u, v):
    return (g[u] >> v) & 1


def mask(a, b):
    return ((1 << b) - 1) ^ ((1 << a) - 1)


def module(g, m):
    return all(g[v] & m in (0, m) for v in range(len(g)) if not (m >> v & 1))


def overlaps(I, J):
    a, b = I
    c, d = J
    return a < c < b < d or c < a < d < b


def canonical(g):
    """All global interval modules, then strong intervals, then binary refinements."""
    n = len(g)
    modules = [(a, b) for a in range(n) for b in range(a + 1, n + 1)
               if module(g, mask(a, b))]
    strong = [I for I in modules if not any(overlaps(I, J) for J in modules)]
    children = {I: [] for I in strong}
    for a, b in strong:
        if (a, b) == (0, n):
            continue
        p = min((J for J in strong if J != (a, b) and J[0] <= a and b <= J[1]),
                key=lambda J: J[1] - J[0])
        children[p].append((a, b))

    def build(I):
        a, b = I
        if b == a + 1:
            return a
        cs = sorted(children[I])
        assert len(cs) >= 2 and cs[0][0] == a and cs[-1][1] == b
        assert all(x[1] == y[0] for x, y in zip(cs, cs[1:]))
        q = graph(len(cs), ((i, j) for i, j in combinations(range(len(cs)), 2)
                            if edge(g, cs[i][0], cs[j][0])))
        m = len(q)
        empty = not any(q)
        complete = all(q[i] == ((1 << m) - 1) ^ (1 << i) for i in range(m))
        if not (empty or complete):
            assert not any(module(q, mask(i, j)) for i in range(m)
                           for j in range(i + 2, m + 1) if (i, j) != (0, m))
        nodes = [build(J) for J in cs]
        if empty or complete:
            # Balanced binary refinement of consecutive children.
            def binary(xs):
                if len(xs) == 1:
                    return xs[0]
                k = len(xs) // 2
                return (binary(xs[:k]), binary(xs[k:]))
            return binary(nodes)
        return tuple(nodes)

    return build((0, n))


@lru_cache(None)
def tw(g):
    """Exact elimination-width recurrence on arbitrary simple graphs."""
    n = len(g)
    if n <= 1:
        return 0
    best = n - 1
    for v in range(n):
        deg = g[v].bit_count()
        if deg >= best:
            continue
        vs = [u for u in range(n) if u != v]
        h = graph(n - 1, ((i, j) for i, j in combinations(range(n - 1), 2)
                          if edge(g, vs[i], vs[j]) or
                          (edge(g, v, vs[i]) and edge(g, v, vs[j]))))
        best = min(best, max(deg, tw(h)))
    return best


def quotient(g, blocks):
    """Independent cross-child test: examine every literal pair."""
    es = []
    for i, j in combinations(range(len(blocks)), 2):
        vals = {edge(g, u, v) for u in blocks[i] for v in blocks[j]}
        if len(vals) != 1:
            return None
        if vals == {1}:
            es.append((i, j))
    return graph(len(blocks), es)


def width(g, H):
    if isinstance(H, int):
        return 0, (H,)
    sub = [width(g, c) for c in H]
    blocks = [b for _, b in sub]
    flat = sum(blocks, ())
    assert flat == tuple(range(flat[0], flat[-1] + 1))
    q = quotient(g, blocks)
    assert q is not None
    return max([tw(q)] + [w for w, _ in sub]), flat


def brute_optimum(g):
    """Independent oracle: all nontrivial consecutive partitions, no module tree."""
    @lru_cache(None)
    def dp(a, b):
        if b == a + 1:
            return 0
        ans = b - a - 1
        for cuts in range(1, 1 << (b - a - 1)):
            p = [a] + [v for v in range(a + 1, b) if cuts >> (v - a - 1) & 1] + [b]
            blocks = [range(x, y) for x, y in zip(p, p[1:])]
            q = quotient(g, blocks)
            if q is not None:
                ans = min(ans, max([tw(q)] + [dp(x, y) for x, y in zip(p, p[1:])]))
        return ans
    return dp(0, len(g))


def connected(g):
    seen = 1
    while True:
        new = seen
        for v in range(len(g)):
            if seen >> v & 1:
                new |= g[v]
        if new == seen:
            return seen == (1 << len(g)) - 1
        seen = new


def corona(g):
    n = len(g)
    return graph(2 * n, [(2*i, 2*i+1) for i in range(n)] +
                 [(2*i+1, 2*j+1) for i,j in combinations(range(n),2) if edge(g,i,j)])


def represented(h, r):
    assert len(h) == len(r) and all(i <= r[i] < len(h) for i in range(len(h)))
    return graph(len(h), ((i,j) for i,j in combinations(range(len(h)),2)
                          if j <= r[i] and h[i] < h[j]))


def lift(h, r):
    low = min(h)-1
    H = tuple(x for hi in h for x in (low, hi))
    R = tuple(x for i, ri in enumerate(r) for x in (2*i+1, 2*ri+1))
    return H,R


def literal(h,r):
    n = len(h)
    D = n+1
    L = [-D*r[i]-(i+1) for i in range(n)]
    R = [-D*i for i in range(n)]
    W = [D*h[i]-i+n for i in range(n)]
    assert len(set(L+R)) == 2*n and len(set(W)) == n
    assert all(L[i]<R[i] for i in range(n))
    return graph(n, ((i,j) for i,j in combinations(range(n),2)
                     if L[i]<R[j]<R[i] and W[j]>W[i]))


I = (1,0,0,1)
Z = (0,0,0,0)


def mul(A,B):
    a,b,c,d=A
    e,f,g,h=B
    return (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)


def count(g, lists, mats):
    out=Z
    for w in product(*lists):
        if any(w[i]==w[j] for i,j in combinations(range(len(g)),2) if edge(g,i,j)):
            continue
        v=I
        for i,c in enumerate(w):
            v=mul(v,mats[i][c])
        out=tuple(a+b for a,b in zip(out,v))
    return out


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-n',type=int,default=5,choices=(4,5,6))
    args=ap.parse_args()
    total=prime=0
    for n in range(1,args.max_n+1):
        es=list(combinations(range(n),2))
        for z in range(1<<len(es)):
            g=graph(n,(e for i,e in enumerate(es) if z>>i&1))
            w,vertices=width(g,canonical(g))
            assert vertices==tuple(range(n)) and w==brute_optimum(g),(g,w,brute_optimum(g))
            total+=1
            if n<=5 and connected(g):
                c=corona(g)
                full=(1<<len(c))-1
                assert not any(module(c,m) for m in range(1,full) if m.bit_count()>1)
                prime+=1
        print(f'n={n}: exact canonical optimum checked on {1<<len(es)} ordered graphs',flush=True)
    geo=0
    for n in range(1,5):
        for h in permutations(range(n)):
            for r in product(*(range(i,n) for i in range(n))):
                H,R=lift(h,r)
                assert represented(H,R)==corona(represented(h,r))==literal(H,R)
                geo+=1
    rng=random.Random(185848)
    for _ in range(500):
        n=rng.randrange(1,18)
        h=tuple(rng.randrange(-3,4) for i in range(n))
        r=tuple(rng.randrange(i,n) for i in range(n))
        H,R=lift(h,r)
        assert represented(H,R)==corona(represented(h,r))==literal(H,R)
        geo+=1
    weighted=0
    for _ in range(80):
        n=rng.randrange(1,5)
        g=graph(n,(e for e in combinations(range(n),2) if rng.randrange(2)))
        lists=[tuple(c for c in range(3) if rng.randrange(2)) for i in range(n)]
        mats=[[tuple(rng.randrange(-2,3) for _ in range(4)) for c in range(3)] for i in range(n)]
        L=[x for ls in lists for x in ((0,1,2),ls)]
        M=[x for ms in mats for x in ((I,I,I),ms)]
        assert count(corona(g),L,M)==tuple((2**n)*x for x in count(g,lists,mats))
        weighted+=1
    for k in range(1,65):
        n=2*k
        h=(0,)*k+(1,)*k
        r=(n-1,)*k+tuple(range(k,n))
        g=represented(h,r)
        H,R=lift(h,r)
        c=represented(H,R)
        assert c==corona(g)==literal(H,R)
        assert all(edge(g,i,j)==(i<k<=j) for i,j in combinations(range(n),2))
        assert not any(module(c,mask(i,j)) for i in range(len(c)) for j in range(i+2,len(c)+1)
                       if (i,j)!=(0,len(c)))
    print(f'PASS: {total} exact hierarchy optima; {prime} exhaustive prime coronas; '
          f'{geo} literal lift geometries; {weighted} signed matrix counts; 64 biclique coronas')


if __name__=='__main__':
    main()
