"""Exact small-state diagnostic for the root-only reverse-displacement theorem."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import factorial, prod
import sys


def carries(c):
    q = [0]
    for x in c:
        q.append(max(0, q[-1] + x - 1))
    return q + list(range(q[-1] - 1, -1, -1))


def edges(c):
    q = carries(c)
    h = max((i for i, x in enumerate(c) if x == 1), default=-1)
    for i, x in enumerate(c):
        if not x or i < h or (x == 1 and i != h):
            continue
        j = i + 1
        b = j
        while q[b]:
            b += 1
        d = b - j
        assert d == q[j] + 2 * sum(x == 2 for x in c[j:b])
        yield i, d, b, q[i], c[:i] + (x - 1,) + c[i+1:]


def canonical(w):
    stack, pairs = [], []
    for i, d in enumerate(w):
        if d:
            stack.append(i)
        elif stack:
            pairs.append((stack.pop(), i))
    return sorted(pairs)


def forest_data(c):
    n = len(c)
    p = sum(c) - carries(c)[n]
    s, external, labels = [], [], []
    a = c
    while 1 in a:
        j = max(i for i, x in enumerate(a) if x == 1)
        i, d, b, _, a = next(e for e in edges(a) if e[0] == j)
        s.append(d)
        external.append(b > n)
        labels.append(i)
    E = carries(a)[n]
    stack, size = [], {}
    for i, x in enumerate(a + (0,) * n):
        if x == 2:
            stack.append(i)
        elif stack:
            j = stack.pop()
            assert (i-j+1) % 2 == 0
            size[j] = (i-j+1)//2
    assert not stack
    m = Counter(size.values())
    assert len(m) >= E
    a_count, f = Counter(), Counter()
    for i, _ in canonical(s):
        if s[i] % 2 and (v := (s[i]+1)//2) in m:
            a_count[v] += 1
            if external[i]:
                f[v] = a_count[v]
                assert all(j < labels[i] for j, sz in size.items() if sz == v)
    b = a_count - f
    R = p - (2*sum(m.values())-E)
    assert R == len(s)-sum(external)
    assert 2*sum(b.values()) <= R
    bound = prod(factorial(k+b[v])//factorial(b[v]) for v,k in m.items())
    assert bound <= factorial((p+1)//2)
    return s, size, bound, prod(factorial(k) for k in m.values())


@lru_cache(None)
def root_fibers(c):
    if not any(c):
        return {(): 1}
    result = defaultdict(int)
    for i,d,_,prev,t in edges(c):
        if c[i] == 2 and prev:
            continue
        for w,v in root_fibers(t).items():
            result[(d,)+w] += v
    return dict(result)


def check_all_histories(c):
    q = carries(c)
    inherited = sum(x == 1 and q[i+1] > 0 and q[i+1] % 2 == 0 for i,x in enumerate(c))
    def walk(a, evens, nonroots):
        if not any(a):
            assert evens == inherited + nonroots
            return 1
        return sum(walk(t, evens + (d>0 and d%2==0),
                        nonroots + (a[i]==2 and prev>0))
                   for i,d,_,prev,t in edges(a))
    return walk(c, 0, 0)


def main(limit=7):
    for n in range(1,limit+1):
        states, words, histories, all_histories = 0,0,0,0
        for c in product(range(3),repeat=n):
            s, size, bound, exact = forest_data(c)
            fs = root_fibers(c)
            assert fs and max(fs.values()) <= bound, (c, bound, fs)
            if 1 not in c:
                assert max(fs.values()) == exact, (c,exact,fs)
            for w in fs:
                assert sum(d>0 and d%2==0 for d in w) == sum(d>0 and d%2==0 for d in s)
            states += 1
            words += len(fs)
            histories += sum(fs.values())
            if n<=6:
                all_histories += check_all_histories(c)
        root_fibers.cache_clear()
        print(n, states, words, histories, all_histories, flush=True)


if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 7)
