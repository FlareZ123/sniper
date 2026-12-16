#!/usr/bin/env python3
"""Exact canonical-form enumeration for finite examples in the Q17 proof."""
from collections import Counter

def degree_counts(words, n):
    words = sorted(set(words))
    all_mask = (1 << n) - 1
    # cover[S] is the bitset of words containing S; hit[T] those meeting T.
    cover = [0] * (1 << n)
    hit = [0] * (1 << n)
    for i, w in enumerate(words):
        s = w
        while True:
            cover[s] |= 1 << i
            if s == 0:
                break
            s = (s - 1) & w
    for t in range(1, 1 << n):
        b = t & -t
        hit[t] = hit[t ^ b] | cover[b]
    def relation(s, t):
        return not (cover[s] & ~hit[t])
    def deletions(s):
        x = s
        while x:
            b = x & -x
            yield s ^ b
            x ^= b
    counts = Counter()
    for s in range(1 << n):
        rest = all_mask ^ s
        t = rest
        while True:
            if relation(s, t) and all(not relation(q, t) for q in deletions(s)) and all(not relation(s, q) for q in deletions(t)):
                counts[s.bit_count() + t.bit_count()] += 1
            if t == 0:
                break
            t = (t - 1) & rest
    return dict(sorted(counts.items()))

def encode(word):
    return sum(1 << (int(i) - 1) for i in word)

def chain(d):
    a = [1 << i for i in range(2*d)]
    al = [1 << (2*d+i) for i in range(d)]
    de = [1 << (3*d+i) for i in range(d)]
    pairs = [a[j] | a[j+1] for j in range(2*d-1)]
    triples = [a[j] | a[j+1] | a[j+2] for j in range(2*d-2)]
    attach = [pairs[2*i] | al[i] | de[i] for i in range(d)]
    rest = [al[i] | de[i] for i in range(d)]
    return [0, *pairs, *triples, *attach, *rest, sum(al)+sum(de), sum(de)]

def main():
    for name, n, data, expected in [
        ('L', 5, '2345 123 134 145 13 14 23 34 45 3 4', {2: 2, 3: 6}),
        ('R', 6, '123 126 156 234 345 456 12 16 23 34 45 56', {2: 3, 3: 14}),
    ]:
        got = degree_counts([0]+[encode(w) for w in data.split()], n)
        assert got == expected, (name, got, expected)
        print(name, got, 'PASS')
    for d, expected in ((2, {2: 13, 3: 14}), (3, {2: 35, 3: 53})):
        got = degree_counts(chain(d), 4*d)
        assert got == expected, (d, got, expected)
        print('D_'+str(d), got, 'PASS')

    # F is the nine-label (2,2,infinity) non-degenerate-gap code.
    f = [0,3,6,7,24,48,56,64,67,128,131,134,135,140,142,152,156,176,184,256,304,448]
    got = degree_counts(f, 9)
    assert got == {2: 16, 3: 20}, got
    print('F', got, 'PASS')

if __name__ == '__main__':
    main()
