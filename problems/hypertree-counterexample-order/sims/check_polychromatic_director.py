#!/usr/bin/env python3
"""Finite diagnostics for the external-line augmentation theorem.
Supports prime q and q=2^d for listed irreducible binary polynomials.
Uses exact incidence and pair-coverage checks; existence proof is analytic.
"""
import argparse
import math
import random

IRRED = {8: 0b1011, 16: 0b10011, 32: 0b100101, 64: 0b1000011,
         128: 0b10000011, 256: 0x11B}


def operations(q):
    if q not in IRRED:
        assert q >= 3 and all(q % p for p in range(2, math.isqrt(q)+1))
        return lambda x, y: (x+y) % q, lambda x, y: (x*y) % q
    def mul(x, y):
        out = 0
        while y:
            if y & 1:
                out ^= x
            y >>= 1
            x <<= 1
            if x & q:
                x ^= IRRED[q]
        return out
    return lambda x, y: x ^ y, mul


def instance(q, seed=20261207):
    add, mul = operations(q)
    v = q*q+q+1
    vertical, horizontal = q*q+q, q*q
    # Point x*q+y is affine; point q*q+a is direction a.
    lines = [tuple(x*q+add(mul(a,x),b) for x in range(q))+(q*q+a,)
             for a in range(q) for b in range(q)]
    lines += [tuple(b*q+y for y in range(q))+(vertical,) for b in range(q)]
    lines += [tuple(range(q*q,v))]
    marked = {x*q+mul(x,x) for x in range(q)} | {vertical}
    if q % 2 == 0:
        marked.add(horizontal)
    a = len(marked)
    copy = {x:v+i for i,x in enumerate(sorted(marked))}
    cores = [list(line)+[copy[x] for x in line if x in copy] for line in lines]
    assert all(len(line)==q+1 and len(core)<=q+3 for line,core in zip(lines,cores))
    ext = [i for i,line in enumerate(lines) if marked.isdisjoint(line)]
    E = len(ext)
    assert E == q*(q-1)//2
    degrees = [0]*v
    for i in ext:
        for x in lines[i]: degrees[x] += 1
    assert all(degrees[x] >= (q-1)//2 for x in range(v) if x not in marked)
    old_unmarked = set(range(v))-marked
    if q < 64:
        assert q%2==0 and q>=8
        t0=1
        g=E
        H=g-2*a
        target=1
    else:
        L=math.ceil(math.log(q))
        t0=(q-1)//(2*L)
        g=E//t0
        H=g-2*a-(t0-1)
        target=t0-(t0*q//(H+1))
        assert target>=2
    rng = random.Random(seed+q)
    # The theorem guarantees a suitable partition; fixed-seed attempts are
    # illustrative search, not an assumption of the theorem.
    for attempts in range(1,1001):
        rng.shuffle(ext)
        groups = [ext[(i*E)//t0:((i+1)*E)//t0] for i in range(t0)]
        good=[]
        for G in groups:
            covered=set().union(*(set(lines[j]) for j in G))
            missing=sorted(old_unmarked-covered)
            if len(missing)<=H:
                good.append((G,missing))
        if len(good)>=target: break
    else:
        raise AssertionError('diagnostic partition search exhausted')
    t=len(good)
    n=v+a+t
    k=q+3
    assert n-v>=k
    for i,(G,missing) in enumerate(good):
        z=v+a+i
        for j in G: cores[j].append(z)
        requests=sorted(marked)+list(copy.values())+missing+list(range(z+1,n))
        assert len(requests)<=len(G)
        for j,x in zip(G,requests):
            assert x not in cores[j]
            cores[j].append(x)
    # Fill remaining slots; keep original cores immutable as part of each edge.
    edges=[]
    for core in cores:
        S=set(core)
        x=0
        while len(S)<k:
            if x not in S: S.add(x)
            x+=1
        assert len(S)==k
        edges.append(S)
    assert len({frozenset(S) for S in edges})==v
    full=(1<<n)-1
    coverage=[0]*n
    for S in edges:
        mask=sum(1<<x for x in S)
        for x in S: coverage[x] |= mask
    assert all(mask==full for mask in coverage)
    # Universal overlap bound is analytic; additionally test literal edge
    # intersection on small instances, avoiding expensive quadratic checks.
    max_overlap=None
    if q<=16:
        max_overlap=max(len(A&B) for i,A in enumerate(edges) for B in edges[:i])
        assert max_overlap<=k-2
    print(f'q={q} n={n} m={v} k={k} t0={t0} t={t} target={target} '
          f'max_missing={max(len(M) for _,M in good)} H={H} '
          f'attempts={attempts} pairs={n*(n-1)//2} max_overlap={max_overlap} PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('q',type=int,nargs='*',default=[8,16,64,67,101,127,128])
    p.add_argument('--seed',type=int,default=20261207)
    args=p.parse_args()
    for q in args.q: instance(q,args.seed)
