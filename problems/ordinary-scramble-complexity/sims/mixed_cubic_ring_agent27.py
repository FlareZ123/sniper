#!/usr/bin/env python3
"""Independent exact regression for the mixed cubic ring classification.

A=0, B=1; enumerate every four-deletion in each dihedral word of 3..7
units with at least five pair layers, then run synchronous arc consistency.
The three positive bases also get a literal exhaustive cut/egg check.
No external packages; Python 3.10+.
"""
from itertools import combinations, product


def graph(word):
    a, bags, left, right, unit = [], [], [], [], []
    for i, t in enumerate(word):
        n = len(a)
        size = 2 + 2*t
        a.extend([0]*size)
        unit.extend([i]*size)
        bags.append(((1 << size)-1) << n)
        left.append((n, n+1))
        right.append((n+2, n+3) if t else left[-1])
    def add(x, y):
        a[x] |= 1 << y
        a[y] |= 1 << x
    for i, t in enumerate(word):
        if t:
            for x in left[i]:
                for y in right[i]:
                    add(x, y)
        else:
            add(*left[i])
        for x, y in zip(right[i], left[(i+1) % len(word)]):
            add(x, y)
    assert all(x.bit_count() == 3 for x in a)
    return a, bags, unit


def components(a, s):
    while s:
        f = c = s & -s
        while f:
            x = f & -f
            f ^= x
            new = a[x.bit_length()-1] & s & ~c
            c |= new
            f |= new
        s ^= c
        yield c


def projection(c, unit):
    p = 0
    while c:
        x = c & -c
        c ^= x
        p |= 1 << unit[x.bit_length()-1]
    return p


def predicted(w):
    b = [i for i, t in enumerate(w) if t]
    if len(b) >= 5:
        return True
    if len(b) < 3:
        return False
    gaps = [((b[(i+1) % len(b)] - j) % len(w)) > 1 for i, j in enumerate(b)]
    return all(gaps) if len(b) == 3 else (gaps[0] or gaps[2]) and (gaps[1] or gaps[3])


def ac_decision(w):
    a, bags, unit = graph(w)
    n = len(a)
    full = (1 << n)-1
    weight = [sum(b.bit_count() for i, b in enumerate(bags) if p >> i & 1)
              for p in range(1 << len(w))]
    domains = set()
    count = 0
    for D in combinations(range(n), 4):
        d = sum(1 << x for x in D)
        values = set()
        for c in components(a, full ^ d):
            p = projection(c, unit)
            if c.bit_count() >= 3 and weight[p] >= 5:
                values.add(p)
        domains.add(tuple(sorted(values)))
        count += 1
    rounds = 0
    while () not in domains:
        keep = {v for domain in domains for v in domain
                if all(any(v & u for u in e) for e in domains)}
        new = {tuple(v for v in d if v in keep) for d in domains}
        if new == domains:
            return True, count, rounds
        domains = new
        rounds += 1
    return False, count, rounds


def base_check(w, eligible):
    a, bags, unit = graph(w)
    n = len(a)
    full = (1 << n)-1
    cut = bytearray(1 << (n-1))
    num_cheap = 0
    # Every unordered nontrivial cut occurs once, by fixing the last vertex outside.
    for s in range(1, len(cut)):
        x = s & -s
        r = s ^ x
        cut[s] = cut[r] + 3 - 2*(a[x.bit_length()-1] & r).bit_count()
        if cut[s] < 5:
            num_cheap += 1
            other = full ^ s
            small = min(s.bit_count(), other.bit_count()) <= 2
            whole = all((s & b) in (0, b) for b in bags)
            if whole:
                p = projection(s, unit)
                switches = sum(((p >> i) ^ (p >> ((i+1) % len(w)))) & 1
                               for i in range(len(w)))
                assert switches == 2
            assert small or whole, (w, s, cut[s])
    count = 0
    for D in combinations(range(n), 4):
        d = sum(1 << x for x in D)
        assert any(c.bit_count() >= 3 and eligible(projection(c, unit))
                   for c in components(a, full ^ d)), (w, D)
        count += 1
    marks = [p for p in range(1, 1 << len(w)) if eligible(p)]
    assert all(p & q for p in marks for q in marks)
    print('base', ''.join('B' if t else 'A' for t in w), 'cheap cuts', num_cheap,
          'four-deletions', count)


def canonical(w):
    return min(v[i:]+v[:i] for v in (w, w[::-1]) for i in range(len(w)))


def main():
    base_check((1,)*5, lambda p: p.bit_count() >= 3)
    base_check((0,1,0,1,0,1), lambda p: (p & 0b101010).bit_count() >= 2)
    base_check((0,1,0,1,1,1), lambda p: (p & 0b111010).bit_count() >= 3 or
               bool(p & 2) and bool(p & (8|32)))
    words = deletions = positive = 0
    maxrounds = 0
    for m in range(3, 8):
        for w in product((0,1), repeat=m):
            if m+sum(w) < 5 or w != canonical(w):
                continue
            yes, cnt, r = ac_decision(w)
            assert yes == predicted(w), (w, yes, r)
            words += 1
            deletions += cnt
            positive += yes
            maxrounds = max(maxrounds, r)
    print('words', words, 'positive', positive, 'four-deletions', deletions,
          'max pruning rounds', maxrounds, 'PASS')


if __name__ == '__main__':
    main()
