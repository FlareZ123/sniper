"""Exhaustive paired-order lemma: no external packages, all integer arithmetic.
Run: python3 paired_eight_agent67.py
"""
from itertools import combinations, permutations

def signs(n, q):
    return tuple((i & 1) ^ ((q << 1) >> (i // 2) & 1) for i in range(n))

def alternating(mask, s):
    a = [v for i, v in enumerate(s) if (mask >> i) & 1]
    return len(a) % 2 == 1 and all(x != y for x, y in zip(a, a[1:]))

def candidates(n):
    """All partitions of n into four nonempty odd classes, unordered."""
    def visit(rem, k):
        if k == 1:
            if rem.bit_count() % 2:
                yield (rem,)
            return
        if rem.bit_count() < k:
            return
        lo = rem & -rem
        sub = rem
        while sub:
            if sub & lo and sub.bit_count() % 2:
                for tail in visit(rem ^ sub, k - 1):
                    yield (sub,) + tail
            sub = (sub - 1) & rem
    return list(visit((1 << n) - 1, 4))

def image(mask, pos):
    return sum(1 << pos[i] for i in range(len(pos)) if (mask >> i) & 1)

def test(n=8):
    k = 1 << (n // 2 - 1)
    allp = (1 << k) - 1
    pats = [signs(n, q) for q in range(k)]
    good = [sum(1 << q for q, s in enumerate(pats) if alternating(m, s))
            for m in range(1 << n)]
    red = [[] for _ in pats]
    for part in candidates(n):
        for q in range(k):
            if all(good[m] >> q & 1 for m in part):
                red[q].append(part)
    orders = cases = bad = 0
    for order in permutations(range(1, n)):
        pos = [0] * n
        for i, x in enumerate(order, 1):
            pos[x] = i
        img = [0] * (1 << n)
        for m in range(1, 1 << n):
            l = m & -m
            img[m] = img[m ^ l] | (1 << pos[l.bit_length() - 1])
        for ps in red:
            missing = allp
            for a, b, c, d in ps:
                missing &= ~(good[img[a]] & good[img[b]] & good[img[c]] & good[img[d]])
                if not missing:
                    break
            bad += missing.bit_count()
            cases += k
        orders += 1
    print(f'n={n} orders={orders} cases={cases} bad={bad}', flush=True)
    return orders, cases, bad

def example(n, order):
    s = signs(n, 0)
    pos = [order.index(i) for i in range(n)]
    return any(all(alternating(m, s) and alternating(image(m, pos), s)
                   for m in p) for p in candidates(n))

if __name__ == '__main__':
    assert test() == (5040, 322560, 0)
    assert not example(6, (0, 2, 4, 1, 3, 5))
    assert not example(10, (0, 2, 4, 1, 3, 6, 8, 5, 7, 9))
    print('fixed-support counterexamples at n=6 and n=10 checked')
