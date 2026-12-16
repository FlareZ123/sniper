#!/usr/bin/env python3
"""Exact rational diagnostics for Agent 85's cycle obstruction; no dependencies."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import prod
import random


def perrin(n):
    p = [3, 0, 2]
    for i in range(3, n+1):
        p.append(p[i-2] + p[i-3])
    return p[n]


def masks(n):
    # Literal maximal independent sets of the cycle: no adjacent selected,
    # every unselected vertex adjacent to at least one selected vertex.
    full = (1 << n)-1
    for s in range(1, full+1):
        a = ((s << 1) & full) | (s >> (n-1))
        b = (s >> 1) | ((s & 1) << (n-1))
        if not (s & a) and s | a | b == full:
            yield s


def from_gaps(gs):
    p = 0
    s = []
    for g in gs:
        s.append(p)
        p += g
    return p, s


def template(n):
    k, r = divmod(n, 3)
    if r == 0:
        return [3]*k
    if r == 2:
        return [2]+[3]*k
    assert k >= 3
    return [2,3,2,3]+[3]*(k-3)


def race_law(n, r):
    full = (1 << n)-1
    closed = [(1<<i)|(1<<((i-1)%n))|(1<<((i+1)%n)) for i in range(n)]
    @lru_cache(None)
    def go(a):
        if not a:
            return {0:F(1)}
        vertices = [i for i in range(n) if (a>>i)&1]
        total = sum(r[i] for i in vertices)
        law = {}
        for i in vertices:
            for s, prob in go(a & ~closed[i]).items():
                b = s | (1<<i)
                law[b] = law.get(b,F(0)) + prob * F(r[i],total)
        return law
    return go(full)


def private_bound(n, s, r):
    s = set(s)
    blocks = {v:[] for v in s}
    for w in set(range(n))-s:
        neighbors = {((w-1)%n), ((w+1)%n)} & s
        assert neighbors
        if len(neighbors)==1:
            blocks[next(iter(neighbors))].append(w)
    assert all(v not in s or all((v+d)%n not in s for d in (-1,1)) for v in s)
    return prod(F(r[v], r[v]+sum(r[w] for w in private)) for v,private in blocks.items())


def cluster_law(n,s,r):
    # Templates contain only clusters of one or two chosen vertices,
    # separated by gaps of length 3. Their closed blocks partition the cycle.
    s = set(s)
    heads = [v for v in s if (v-2)%n not in s]
    blocks=[]
    for v in heads:
        if (v+2)%n in s:
            assert (v+4)%n not in s
            a,b,c,d,e = [r[(v+j)%n] for j in (-1,0,1,2,3)]
            value = F(b,a+b)*F(d,d+e)*F(a+b+d+e,a+b+c+d+e)
            blocks.append((set((v+j)%n for j in (-1,0,1,2,3)),value))
        else:
            a,b,c = [r[(v+j)%n] for j in (-1,0,1)]
            blocks.append((set((v+j)%n for j in (-1,0,1)),F(b,a+b+c)))
    assert sum(len(b) for b,_ in blocks)==n and len(set.union(*(b for b,_ in blocks)))==n
    return prod(p for _,p in blocks)


def universal_bound(n):
    k, rem=divmod(n,3)
    if rem==0:
        return F(1,3**k)
    if rem==2:
        return F(n-1,n)*F(1,4*3**(k-1))
    return F(n-1,n)**2 * F(1,16*3**(k-3))


def main():
    rng=random.Random(85122026)
    counts = 0
    for n in range(3,19):
        m=list(masks(n)); assert len(m)==perrin(n),(n,len(m),perrin(n))
        counts+=len(m)
        if n in (3,4,5,7):
            s=m[0]; orb={((s<<j)|(s>>(n-j)))&((1<<n)-1) for j in range(n)}
            assert orb==set(m)
            assert set(race_law(n,[1]*n).values())=={F(1,len(m))}
    prob_tests=orbit_tests=0
    for n in (6,8,9,10,11,12,13,14,15,16,17,18,19,20,25,30,40):
        nn,s=from_gaps(template(n)); assert nn==n
        B=universal_bound(n); assert B<F(1,perrin(n))
        for trial in range(10):
            r=[rng.randint(1,31) for _ in range(n)] if trial else [1]*n
            vals=[]
            exact=race_law(n,r) if n<=13 else None
            for i in range(n):
                rot=[(v+i)%n for v in s]
                p=cluster_law(n,rot,r)
                assert p<=private_bound(n,rot,r)
                if exact is not None:
                    assert p==exact[sum(1<<v for v in rot)]
                    prob_tests+=1
                vals.append(p)
            assert prod(vals)<=B**n, (n,r,vals,B)
            assert min(vals)<F(1,perrin(n))
            orbit_tests+=1
    for n in range(5,401):
        assert perrin(n+3)<3*perrin(n)
        if n==6 or n>=8:
            assert universal_bound(n)<F(1,perrin(n))
    print(f'PASS: {counts} literal cycle MIS, {prob_tests} exact first-choice versus block-law comparisons, {orbit_tests} rotation-product checks; all arithmetic frontiers through n=400 (unbounded proof in manuscript/Lean).')
    for n in [6,8,9,10,11,12,13,14,15,16]:
        print(n,perrin(n),universal_bound(n),F(1,perrin(n))-universal_bound(n))

if __name__=='__main__': main()
