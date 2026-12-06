"""Polynomial-time membership for a point-induced intersection-family limit.

A sparse finite set is an iterable of nonnegative integers. A closure result
is either a frozenset of points or an integer b representing [0,b).
No iteration over [0,b) occurs for the input set unless it is a tiny recursive
raw-mask query. All arithmetic and all comparison tests are exact.
"""
from functools import lru_cache
from math import isqrt


def pair(x, y):
    z = x + y
    return z * (z + 1) // 2 + y


def unpair(k):
    z = (isqrt(8*k+1)-1)//2
    y = k-z*(z+1)//2
    return z-y, y


def encode(pairs):
    t = 0
    for d, e in reversed(tuple(pairs)):
        t = 1+pair(pair(d, e), t)
    return t


@lru_cache(None)
def program(t):
    a = []
    while t:
        h, t = unpair(t-1)
        a.append(unpair(h))
    return tuple(a)


@lru_cache(None)
def block_size(t):
    a = program(t)
    return max(1, len(a), max((e.bit_length() for d, e in a), default=0))


def valuation(s):
    assert s > 0
    return (s & -s).bit_length()-1


@lru_cache(None)
def prefix(s):
    assert s >= 0
    return sum(block_size(t)*((s >> t)-(s >> (t+1)))
               for t in range(s.bit_length()))


def stage_for_max(x):
    lo, hi = 0, x+1
    while hi-lo > 1:
        mid = (lo+hi)//2
        if prefix(mid) > x:
            hi = mid
        else:
            lo = mid
    return hi


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length()-1
        mask ^= b


@lru_cache(None)
def close_mask(mask):
    # For raw masks <= valuation(stage), the largest possible prefix returned
    # here has O(log log(stage)) points. Never expand the top of a huge query.
    a = close(frozenset(bits(mask)))
    return frozenset(range(a)) if isinstance(a, int) else a


def generators(s):
    old = prefix(s-1)
    for d, e in program(valuation(s)):
        assert d.bit_length() <= old
        assert e.bit_length() <= block_size(valuation(s))
        yield close_mask(d) | frozenset(old+j for j in bits(e))


def close(S):
    S = frozenset(S)
    if not S:
        return S
    if min(S) < 0:
        raise ValueError('negative point')
    s = stage_for_max(max(S))
    a = None
    for G in generators(s):
        if S <= G:
            a = G if a is None else a & G
    return prefix(s) if a is None else a


def is_closed(S):
    S = frozenset(S)
    a = close(S)
    return len(S) == a if isinstance(a, int) else S == a


def materialize(a):
    return frozenset(range(a)) if isinstance(a, int) else a


def literal_graft(old, new_top, new_gens):
    """Independent finite hull by incremental all-pairs intersection."""
    C = set(old)
    for G in (new_top, *new_gens):
        C.update({G} | {G & H for H in C})
    return C


def self_test():
    import random
    rng = random.Random(841234)
    for t in range(10000):
        assert encode(program(t)) == t
        assert 1 <= block_size(t) <= max(1, t)
    C = {frozenset()}
    queries = 0
    for s in range(1, 257):
        b = prefix(s)
        assert b == prefix(s-1)+block_size(valuation(s))
        assert s <= b <= 2*s
        G = []
        for d,e in program(valuation(s)):
            D = frozenset(bits(d))
            raw = [T for T in C if D <= T]
            assert raw
            V = frozenset.intersection(*raw)
            G.append(V | frozenset(prefix(s-1)+j for j in bits(e)))
        old = C
        C = literal_graft(old, frozenset(range(b)), G)
        assert {S for S in C if all(x < prefix(s-1) for x in S)} == old
        assert all(is_closed(S) for S in C)
        if b <= 10:
            tests = [frozenset(bits(k)) for k in range(1 << b)]
        else:
            tests = [frozenset(rng.sample(range(b), rng.randrange(min(10,b)+1)))
                     for _ in range(40)]
        for S in tests:
            assert is_closed(S) == (S in C)
            assert materialize(close(S)) == frozenset.intersection(*[T for T in C if S <= T])
            queries += 1
    # Independent attachment check, including nonempty proper anchors and
    # arbitrary old families. Do not iterate to the huge recurrence stage.
    attachments = 0
    for _ in range(500):
        p = rng.randrange(1,7)
        F = literal_graft({frozenset()}, frozenset(range(p)),
            [frozenset(i for i in range(p) if rng.getrandbits(1)) for _ in range(8)])
        A = rng.choice(sorted(F,key=lambda X:(len(X),tuple(sorted(X)))))
        B = frozenset(range(len(A)))
        f = dict(zip(sorted(A), sorted(B)))
        C = literal_graft({frozenset()},frozenset(range(len(B)+2)),
            [frozenset(f[x] for x in T) for T in F if T <= A] +
            [frozenset({len(B)}),frozenset({len(B)+1})])
        assert {T for T in C if T <= B} == {frozenset(f[x] for x in T) for T in F if T <= A}
        offset = len(B)+2
        f.update({x:offset+j for j,x in enumerate(sorted(set(range(p))-A))})
        images = {frozenset(f[x] for x in T) for T in F}
        Q = frozenset(f.values())
        new = literal_graft(C,frozenset(range(offset+p+1)),list(images))
        assert {T for T in new if T <= Q} == images
        attachments += 1
    # Sparse binary inputs: impossible to enumerate any full prefix here.
    for k in [32,64,128,256,512,1024]:
        assert not is_closed({2**k, 2**k+1})
    print(f'PASS 10000 code inverses, 256 literal stages, {queries} closure comparisons, {attachments} arbitrary attachments, 6 sparse 1025-bit queries')


if __name__ == '__main__':
    self_test()
