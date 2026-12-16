"""Independent endpoint-forest codec diagnostic. Python 3, stdlib only."""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb
from random import Random
import sys


def carries(c):
    q = 0
    out = []
    for x in c + (0,) * len(c):
        q = max(0, q + x - 1)
        out.append(q)
    return out


def steps(c):
    q = carries(c)
    top = max((i for i, x in enumerate(c) if x == 1), default=-1)
    for j in range(max(0, top), len(c)):
        if c[j]:
            b = q.index(0, j)
            yield j, b-j, c[:j] + (c[j]-1,) + c[j+1:]


def histories(c):
    if not any(c):
        yield ()
    else:
        for j, d, nxt in steps(c):
            for tail in histories(nxt):
                yield ((j,d),) + tail


def sources(c):
    stk, nonleaf, endpoints, parents, singles = [], set(), {}, {}, set()
    for j,x in enumerate(c + (0,) * len(c)):
        if x == 2:
            if stk: nonleaf.add(stk[-1])
            stk.append(j)
        elif x == 0 and stk:
            endpoints[stk.pop()] = j
        elif x == 1:
            singles.add(j)
            if stk: parents[j] = stk[-1]
    return sorted({endpoints[j] for j in nonleaf} | singles |
                  {endpoints[j] for j in parents.values()})


def codec(c, hist):
    ds = {j:d for j,d in hist if c[j] == 2 and d > 0 and d % 2 == 0}
    base = sources(c)
    roots, children = {}, {}
    assert len({j+d for j,d in ds.items()}) == len(ds)
    for j,d in ds.items():
        b = j+d
        if b in base:
            assert b not in roots
            roots[b] = j
        else:
            k = max(k for k in ds if k>j and b in (k,k+1))
            key = (k,b-k)
            assert key not in children
            children[key] = j
    bits, vals = [], []
    def encode(j):
        bits.append(j is not None)
        if j is not None:
            vals.append(ds[j])
            encode(children.get((j,0)))
            encode(children.get((j,1)))
    for b in base: encode(roots.get(b))
    assert len(bits) == len(base) + 2*len(ds) and sum(bits) == len(ds)
    assert len(vals) == len(ds)
    ib, iv, out = iter(bits), iter(vals), {}
    def decode(b):
        if next(ib):
            d = next(iv); j = b-d
            assert j not in out and j >= 0
            out[j] = d
            decode(j); decode(j+1)
    for b in base: decode(b)
    assert next(ib, None) is None and next(iv, None) is None
    assert out == ds
    return tuple(bits), tuple(vals), tuple(sorted(ds.items()))


@lru_cache(None)
def shapes(s,b):
    if s == 0: return int(b == 0)
    if b == 0: return 1
    return shapes(s-1,b) + shapes(s+1,b-1)


def check_witness():
    w = (10,9,12,11,11,10,10,9,3,2,4,3,1,0,1,0,2,1,1,0)
    paths = [
      (9,9,5,5,4,4,3,3,2,2,7,7,6,6,8,8,1,1,0,0),
      (9,9,5,5,4,4,3,3,8,8,1,1,0,0,2,2,7,7,6,6)]
    sigs = []
    for path in paths:
        c = (2,)*10
        endpoints = []
        for j,d in zip(path,w):
            choices = [(k,e,nxt) for k,e,nxt in steps(c) if k==j and e==d]
            assert len(choices)==1
            c = choices[0][2]; endpoints.append(j+d)
        assert not any(c) and sorted(endpoints)==list(range(20))
        assert all(len({b>=10 for k,b in zip(path,endpoints) if k==j})==1 for j in range(10))
        sigs.append(tuple(d for d,b in zip(w,endpoints) if b>=10))
    assert sigs[0]!=sigs[1]
    # Count precisely the adjacent, unmixed paths realizing this word.
    def rec(c,i):
        if i==len(w): return int(not any(c))
        total=0
        for j,d,nxt in steps(c):
            if d!=w[i]: continue
            for k,f,last in steps(nxt):
                if k==j and f==w[i+1] and (j+d>=10)==(j+f>=10):
                    total+=rec(last,i+2)
        return total
    assert rec((2,)*10,0)==4
    print('unmixed witness: 4 adjacent unmixed paths; distinct exterior subsequences',sigs)


def main(n=6, samples=1500):
    total=0; exc=0; rng=Random(1084168)
    for s in range(1,11):
        for b in range(13):
            assert shapes(s,b)*(s+2*b)==s*comb(s+2*b,b)
    for k in range(1,n+1):
        for c in product(range(3),repeat=k):
            for hist in histories(c):
                bits, vals, _ = codec(c,hist)
                total+=1; exc+=len(vals)
    print('exhaustive histories',total,'exceptional nodes',exc)
    exc=0
    for _ in range(samples):
        c = tuple(rng.randrange(3) for _ in range(rng.randrange(1,151)))
        cur=c; hist=[]
        while any(cur):
            j,d,cur=rng.choice(list(steps(cur))); hist.append((j,d))
        _, vals, _ = codec(c,hist); exc+=len(vals)
    print('random histories',samples,'exceptional nodes',exc)
    check_witness()
    print('PASS')

if __name__=='__main__': main(*(int(x) for x in sys.argv[1:]))
