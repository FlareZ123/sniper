#!/usr/bin/env python3
"""Exact five-cycle orbit/certificate census. Python 3, stdlib only.
Point 2*i+e denotes base i, layer e; products act right to left.
"""
from collections import Counter
from itertools import permutations, product, combinations


def diag(p):
    return tuple(2*p[i//2]+i%2 for i in range(2*len(p)))


def compose(a, b):
    return tuple(a[i] for i in b)


def inv(p):
    return tuple(p.index(i) for i in range(len(p)))


def from_cycle(n, c):
    p = list(range(n))
    for i, j in zip(c, c[1:]+c[:1]):
        p[i] = j
    return tuple(p)


def cycles(p):
    seen, ans = set(), []
    for i in range(len(p)):
        if i in seen:
            continue
        c = []
        while i not in seen:
            seen.add(i)
            c.append(i)
            i = p[i]
        ans.append(c)
    return ans


def vecs(s, c, r):
    return tuple(sorted(tuple(sum(c[x]//2 == i for x in C) for i in range(r))
                        for C in cycles(compose(diag(s), c))))


def paired(V, w):
    return all(n % 2 == 0 for n in Counter(sum(a*b for a, b in zip(v, w))
                                           for v in V).values())


def pairings(V):
    """All perfect matchings of cycle occurrences (duplicates may be skipped)."""
    if not V:
        yield ()
        return
    a, seen = V[0], set()
    for j in range(1, len(V)):
        b = V[j]
        if b in seen:
            continue
        seen.add(b)
        d = tuple(x-y for x, y in zip(a, b))
        d = min(d, tuple(-x for x in d))
        for E in pairings(V[1:j]+V[j+1:]):
            yield tuple(sorted(set(E+(d,))-{(0,)*len(d)}))


def signed_nonzero(v):
    return any(v) and (all(x >= 0 for x in v) or all(x <= 0 for x in v))


def certificate(E):
    if any(signed_nonzero(v) for v in E):
        return 1
    if any(signed_nonzero(tuple(x+k*y for x, y in zip(u, v)))
           for u, v in combinations(E, 2) for k in (-1, 1)):
        return 2
    return 0


def canonical(c, r):
    z = []
    c_inv = inv(c)
    for s in permutations(range(r)):
        for t in (0, 1):
            f = tuple(2*s[i//2]+((i%2)^t) for i in range(2*r))
            fi = inv(f)
            z.extend((compose(compose(f, c), fi), compose(compose(f, c_inv), fi)))
    return min(z)


def reps(r):
    full = 5-r
    freq = Counter()
    for bits in product(range(2), repeat=r-full):
        marks = list(range(2*full))+[2*i+b for i,b in zip(range(full,r),bits)]
        for p in permutations(marks[1:]):
            c = from_cycle(2*r, (marks[0],)+p)
            freq[canonical(c, r)] += 1
    return freq


def show(c):
    return next(tuple(C) for C in cycles(c) if len(C) == 5)


def direct_unit(c, r, m):
    c = c+tuple(range(2*r,2*m))
    for s in permutations(range(m)):
        lengths = Counter(map(len, cycles(compose(diag(s), c))))
        if all(n%2 == 0 for n in lengths.values()):
            return True
    return False


def main():
    expected = {3: (8,7,1,8), 4: (8,5,3,72), 5: (4,4,0,0)}
    neg_expected = {(1,2,4,3,5),(1,2,4,7,3),(1,2,4,5,7),(1,2,5,7,3)}
    excluded = set()
    for r in (3,4,5):
        freq = reps(r)
        ok = no = bad_count = 0
        for c,n in sorted(freq.items()):
            V = {vecs(s,c,r): s for s in permutations(range(r))}
            witness = next((s for v,s in V.items() if paired(v,(1,)*r)), None)
            if witness is not None:
                ok += 1
                print(r,show(c),n,'YES',witness)
            else:
                E = {e for v in V for e in pairings(v)}
                k = Counter(certificate(e) for e in E)
                assert not k[0]
                no += 1
                bad_count += n
                excluded.add(show(c))
                print(r,show(c),n,'NO',dict(sorted(k.items())))
            # Independently replay actual permutations on up to six base points.
            for m in range(r,7):
                assert direct_unit(c,r,m) == (witness is not None)
        assert (len(freq),ok,no,bad_count) == expected[r]
        print('SUMMARY',r,len(freq),ok,no,bad_count)
    assert excluded == neg_expected
    print('PASS: 20 orbits, 16 unit witnesses, 4 universal obstructions')


if __name__ == '__main__':
    main()
