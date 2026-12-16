"""Exhaustive finite word certificate for rank-five dijoin additivity.
Run Python >=3.8, standard library only.  No randomized search, external data,
or unstated bound on the length of the original word.  The manuscript proves
why multiplicity capping and the finite deletion tree suffice.
"""
from functools import lru_cache, reduce
from itertools import permutations
from operator import xor


def pairs(d):
    return [(i, j) for i in range(d) for j in range(i+1, d)]


def wedge(d, a, b):
    return sum((((a >> i & 1)*(b >> j & 1)) ^
                ((a >> j & 1)*(b >> i & 1))) << k
               for k, (i, j) in enumerate(pairs(d)))


def outer(d, a):
    return sum(((a >> i & 1)*(a >> j & 1)) << k
               for k, (i, j) in enumerate(pairs(d)))


@lru_cache(None)
def full(n):
    return (1 << (1 << n))-1


@lru_cache(None)
def low(n, k):
    # Set precisely the index positions whose k-th bit is zero.
    return full(n)//((1 << (1 << k))+1)


def translate(n, bits, z):
    """Change every set bit's index x to x XOR z."""
    while z:
        l = z & -z
        k = l.bit_length()-1
        z ^= l
        s = 1 << k
        lo = low(n, k)
        bits = ((bits & lo) << s) | ((bits >> s) & lo)
    return bits


def attain(d, word):
    """Exact off-diagonal masks of all signed permutations of occurrences."""
    n = d*(d-1)//2
    m = len(word)
    w = [[wedge(d, a, b) for b in word] for a in word]
    dp = [0]*(1 << m)
    dp[0] = 1  # empty permutation gives mask 0
    for s in range(1, 1 << m):
        rest = s
        bits = 0
        while rest:
            l = rest & -rest
            i = l.bit_length()-1
            rest ^= l
            # All j>i in s precede i when i is appended last.
            z = 0
            tail = rest
            while tail:
                h = tail & -tail
                j = h.bit_length()-1
                tail ^= h
                z ^= w[i][j]
            bits |= translate(n, dp[s ^ l], z)
        dp[s] = bits
    bits = dp[-1]
    for a in word:
        bits |= translate(n, bits, outer(d, a))
    return bits


def covers(d, r, word):
    """Coverage after allowing a sum of at most r binary outer products."""
    n = d*(d-1)//2
    a = attain(d, word)
    forms = {outer(d, i) for i in range(1 << d)}
    for _ in range(r):
        b = 0
        for f in forms:
            b |= translate(n, a, f)
            if b == full(n):
                return True
        a = b
    return a == full(n)


def coord_perms(d):
    return [tuple(sum((a >> j & 1) << p[j] for j in range(d))
                  for a in range(1 << d))
            for p in permutations(range(d))]


def canonical(extra, pp):
    return min(tuple(sorted(p[a] for a in extra)) for p in pp)


def space(xs):
    s = {0}
    for x in xs:
        s |= {x ^ y for y in s}
    return frozenset(s)


def small_spaces(d, maxdim):
    ss = {frozenset({0})}
    for k in range(1, maxdim+1):
        ss |= {space(list(w)+[a]) for w in ss
               for a in range(1, 1 << d) if len(w) == 1 << (k-1)}
    return ss


def quotient_ok(d, word, ss):
    """Sufficient left rank <=4 criteria; not a necessary test."""
    for W in ss:
        wdim = len(W).bit_length()-1
        q = [min(a ^ b for b in W) for a in word if a not in W]
        if wdim == 1 and len(q) <= 6:
            return True
        if d == 5 and wdim <= 2:
            r = d-wdim
            if len(q) == r or (len(q) == r+1 and reduce(xor, q, 0) == 0):
                return True
    return False


def capped_census(d, r, tested_through, max_size, expected):
    # Fixed basis; cap each extra letter's multiplicity at 3.  A long word
    # that does not cover cannot contain any covering submultiset.
    base = tuple(1 << i for i in range(d))
    pp = coord_perms(d)
    ss = small_spaces(d, 2 if d == 5 else 1)
    prev = {()}
    counts = []
    for k in range(1, max_size+1):
        cand = {canonical(x+(a,), pp) for x in prev
                for a in range(1, 1 << d) if x.count(a) < 3}
        cand = {x for x in cand if all(canonical(x[:i]+x[i+1:], pp)
                                       in prev for i in range(k))}
        if k <= tested_through:
            cand = {x for x in cand if not covers(d, r, base+x)}
        counts.append(len(cand))
        # If cap is reached, original multiplicity can be larger.  All
        # outside-W count criteria have fewer than 3 extra slots, so every
        # capped-at-three type lies in the witnessing W.
        for x in cand:
            if d+k > 9 or any(x.count(a) == 3 for a in x):
                assert quotient_ok(d, base+x, ss), (d, x)
        prev = cand
        if not prev:
            break
    assert not prev, (d, 'nonempty final level')
    assert counts == expected, (d, counts)
    print('capped census', d, r, counts, 'PASS')


def seven():
    d = 7
    base = tuple(1 << i for i in range(d))
    # Single extra vector, up to coordinate permutation.
    vals = [covers(d, 2, base+((1 << w)-1,)) for w in range(1, 8)]
    assert vals == [True]*6+[False]
    assert covers(d, 2, base+(127, 127))
    print('rank seven single extra coverage:', vals, 'full circuit repeat PASS')


if __name__ == '__main__':
    capped_census(5, 0, 4, 11, [5,26,42,42,45,42,32,19,9,3,0])
    # With a cap of 3 the only possible 6-dimensional long failures have
    # a one-dimensional repeated type and <=6 outside letters.
    capped_census(6, 1, 3, 7, [4,5,4,2,0])
    seven()
