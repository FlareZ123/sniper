#!/usr/bin/env python3
"""Exact diagnostics for content-preserving metered parking injections."""
from itertools import permutations, product
from collections import Counter
from random import Random


def step(q, p, n, t):
    h = next((h for h in range(p, n+1) if h not in q), None)
    if h is None:
        return None
    return (q+(h,))[-t:] if t else ()


def trace(word, n, t, q=()):
    for p in word:
        q = step(q, p, n, t)
        if q is None:
            return None
    return q


def caps_one_hole(q, k, n):
    h, = set(range(1, n+1)) - set(q)
    c = (h,)+q
    assert 0 <= k <= n
    return c[:k]


def encode_box(caps, prefs, universe, blocked):
    """blocked is the chronological list of original occupants, one release/step."""
    caps, prefs = list(caps), list(prefs)
    universe, blocked = set(universe), list(blocked)
    out = []
    assert len(caps) == len(set(caps)) == len(prefs)
    assert len(blocked) < len(caps) or not caps
    while caps:
        holes = universe - set(blocked)
        assert len(blocked) < len(caps)
        assert set(caps) <= universe
        assert all(1 <= p <= b for p,b in zip(prefs,caps))
        i = next(i for i,b in enumerate(caps) if b in holes)
        b, p = caps.pop(i), prefs.pop(i)
        h = min(h for h in holes if h >= p)
        assert h <= b
        out.append(p)
        caps = [b if a == h else a for a in caps]
        universe.remove(h)
        if blocked:
            blocked.pop(0)
    return tuple(out)


def decode_box(caps, word, universe, blocked):
    caps, universe, blocked = list(caps), set(universe), list(blocked)
    indexes = []
    for p in word:
        holes = universe - set(blocked)
        i = next(i for i,b in enumerate(caps) if b in holes)
        b = caps.pop(i)
        assert p <= b
        h = min(h for h in holes if h >= p)
        indexes.append(i)
        caps = [b if a == h else a for a in caps]
        universe.remove(h)
        if blocked:
            blocked.pop(0)
    out = []
    for i,p in reversed(list(zip(indexes,word))):
        out.insert(i,p)
    return tuple(out)


def decomposition(m,n,t):
    s=n-1
    if m<s:
        return m,[]
    b,r=divmod(m-s,n)
    return (s+r,[n]*b) if r<=t else (s,[r]+[n]*b)


def encode_global(word,n,t):
    s=n-1
    a,blocks=decomposition(len(word),n,t)
    output=word[:a]
    q=trace(output,n,t)
    Q=trace(output,n,s)
    assert q is not None and Q is not None
    for k in blocks:
        w=word[a:a+k]
        v=encode_box(caps_one_hole(Q,k,n),w,range(1,n+1),q)
        assert Counter(v)==Counter(w)
        q=trace(v,n,t,q)
        Q=trace(w,n,s,Q)
        assert q is not None and Q is not None
        output+=v
        a+=k
    return output


def decode_global(word,n,t):
    s=n-1
    a,blocks=decomposition(len(word),n,t)
    output=word[:a]
    q=trace(output,n,t)
    Q=trace(output,n,s)
    for k in blocks:
        v=word[a:a+k]
        w=decode_box(caps_one_hole(Q,k,n),v,range(1,n+1),q)
        q=trace(v,n,t,q)
        Q=trace(w,n,s,Q)
        assert q is not None and Q is not None
        output+=w
        a+=k
    return output


def source_words(n,m,q=()):
    if not m:
        yield ()
        return
    for p in range(1,n+1):
        Q=step(q,p,n,n-1)
        if Q is not None:
            for w in source_words(n,m-1,Q):
                yield (p,)+w


def main():
    count=0
    for n,maxm in [(3,13),(4,10),(5,8)]:
        for t in range(1,n-1):
            for m in range(1,maxm+1):
                for w in source_words(n,m):
                    v=encode_global(w,n,t)
                    assert trace(v,n,t) is not None
                    assert Counter(v)==Counter(w)
                    assert decode_global(v,n,t)==w
                    count+=1
    rng=Random(20261208)
    for _ in range(20000):
        n=rng.randrange(2,31)
        k=rng.randrange(1,n+1)
        U=rng.sample(range(1,3*n+1),n)
        B=rng.sample(U,rng.randrange(k))
        C=rng.sample(U,k)
        p=tuple(rng.randint(1,c) for c in C)
        w=encode_box(C,p,U,B)
        assert Counter(w)==Counter(p)
        assert decode_box(C,w,U,B)==p
    print(f'PASS {count} exhaustive one-hole source words/meter pairs; 20000 random sparse-universe release boxes')

if __name__=='__main__':
    main()
