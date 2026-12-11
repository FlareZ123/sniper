#!/usr/bin/env python3
"""Independent literal constraint graphs for single-block cs reconstruction.
All checks are finite diagnostics; the residue-class theorem is analytic.
"""
from itertools import permutations, product
from collections import Counter
from math import factorial


def cs(w, k):
    m = tuple(w.count(a) for a in range(k))
    return m, tuple(a for a in w if m[a] == 1)


def minor_state(w, t, k):
    return cs((w[0],) * t + w, k)


def orientations(words, t, k, limit=None):
    words = tuple(words)
    states = sorted({minor_state(w, t, k) for w in words})
    ids = {x: i for i, x in enumerate(states)}
    left = [ids[minor_state(w, t, k)] for w in words]
    reverse = [ids[(m, s[::-1])] for m, s in states]
    N = len(states)
    results = Counter()
    for number, p in enumerate(permutations(range(len(words[0])))):
        if limit is not None and number >= limit:
            break
        parent = list(range(2 * N))
        def root(x):
            while parent[x] != x:
                parent[x] = parent[parent[x]]
                x = parent[x]
            return x
        for x, w in zip(left, words):
            y = ids[minor_state(tuple(w[j] for j in p), t, k)] + N
            a, b = root(x), root(y)
            if a != b:
                parent[b] = a
        ident = all(root(i) == root(i + N) for i in range(N))
        rev = all(root(reverse[i]) == root(i + N) for i in range(N))
        results[ident, rev] += 1
    return len(states), len(words), results


def compositions(q, s):
    if s == 1:
        yield (q,)
    else:
        for a in range(q + 1):
            for b in compositions(q - a, s - 1):
                yield (a,) + b


def multiset_words(counts):
    counts = list(counts)
    w = []
    def go(n):
        if n == 0:
            yield tuple(w)
            return
        for a in range(len(counts)):
            if counts[a]:
                counts[a] -= 1
                w.append(a)
                yield from go(n - 1)
                w.pop()
                counts[a] += 1
    yield from go(sum(counts))


def class_words(r, t, Q):
    for q in compositions(Q - 1, len(r)):
        yield from multiset_words(tuple(a + t * b for a, b in zip(r, q)))


def good(r, Q):
    u = r.count(1)
    return Q >= 3 or (Q == 2 and (u < len(r) or len(r) <= 4)) or (Q == 1 and u <= 1)


def q1_value(st, r, t, side):
    m, s = st
    a, = [i for i in range(len(r)) if m[i] == r[i] + t]
    U = [i for i in range(len(r)) if r[i] == 1]
    z = U[0]
    order = ((a,) + s if side == 0 else s + (a,)) if a in U else s
    return bool(order and order[0] == z)


def q2_value(st, t, side):
    m, s = st
    repeated = [i for i, a in enumerate(m) if a > 1]
    if len(repeated) == 1:
        order = tuple(repeated) + s
    else:
        a, b = repeated
        order = (a, b) + s if side == 0 else (a,) + s + (b,)
    return order[2] == 0


def check_witness(r, t, Q):
    k = len(r)
    value = (lambda st, side: q1_value(st, r, t, side)) if Q == 1 else (lambda st, side: q2_value(st, t, side))
    states = set()
    count = 0
    for w in class_words(r, t, Q):
        # F: mark first, star last; G: mark last, star first.
        a = minor_state(w, t, k)
        b = minor_state((w[-1],) + w[:-1], t, k)
        assert value(a, 0) == value(b, 1), (r, t, Q, w, a, b)
        states.add(a)
        count += 1
    assert any(value(st, 0) != value(st, 1) for st in states)
    assert any(value((m, s[::-1]), 0) != value((m, s), 1) for m, s in states)
    return count


def main():
    print('Ordinary and higher-block threshold literal graphs:')
    for k, t, n in [(2,1,4),(3,1,5),(4,1,6),(2,2,5),(2,3,7),(2,4,9),(3,2,7)]:
        ans = orientations(product(range(k), repeat=n-t), t, k)
        assert ans[2][False, False] == 0
        print(k, t, n, ans, flush=True)
    print('Class-wise checks (all permutations, small independent arity):')
    total_cases = 0
    total_sims = 0
    # Include Q=1 repeated residues, Q=2 mixed residues, all-1 Q=2,
    # and Q>=3. Keep factorial times multiset size bounded.
    for t in (1, 2, 3):
        for k in range(1, 6):
            for r in product(range(1, t + 1), repeat=k):
                if tuple(sorted(r)) != r:
                    continue
                for Q in (1,2,3):
                    L = sum(r) + t * (Q - 1)
                    if L > 7:
                        continue
                    words = tuple(class_words(r,t,Q))
                    if factorial(L) * len(words) > 2_500_000:
                        continue
                    ans = orientations(words,t,k)
                    observed = ans[2][False,False] == 0
                    assert observed == good(r,Q), (r,t,Q,ans)
                    total_cases += 1
                    total_sims += sum(ans[2].values())
    print('class cases', total_cases, 'all similarities', total_sims, 'PASS')
    print('Explicit binary non-reconstruction witnesses:')
    witnesses = 0
    for t in (1,2,3,4):
        for r in [(1,1), (1,1,1), (1,1,1,1)] + ([(1,1,2), (1,1,2,2)] if t >= 2 else []):
            witnesses += check_witness(r,t,1)
        for k in (5,6):
            witnesses += check_witness((1,)*k,t,2)
    print(witnesses, 'literal assignments, PASS')

if __name__ == '__main__':
    main()
