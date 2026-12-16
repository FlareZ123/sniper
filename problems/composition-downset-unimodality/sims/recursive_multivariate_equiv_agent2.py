"""Independent exact regression for recursive multivariate equivalence.
No external dependencies. Python >= 3.9.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import factorial


@lru_cache(None)
def canonical(word):
    if not word:
        return ()
    m = max(word)
    blocks = []
    start = 0
    for i, a in enumerate(word):
        if a == m:
            blocks.append(canonical(word[start:i]))
            start = i+1
    blocks.append(canonical(word[start:]))
    out = []
    for i, b in enumerate(sorted(blocks)):
        if i:
            out.append(m)
        out.extend(b)
    return tuple(out)


@lru_cache(None)
def multiplicity(word):
    if not word:
        return 1
    m = max(word)
    blocks = []
    start = 0
    for i, a in enumerate(word):
        if a == m:
            blocks.append(canonical(word[start:i]))
            start = i+1
    blocks.append(canonical(word[start:]))
    c = Counter(blocks)
    out = factorial(len(blocks))
    for b, k in c.items():
        out //= factorial(k)
        out *= multiplicity(b)**k
    return out


@lru_cache(None)
def content(word, m):
    # Greedy FIRST feasible host position for the first letter. Independent of
    # the maximum-factorization proof; only actual subwords are counted.
    d = defaultdict(int)
    d[(0,)*m] = 1
    for a in range(1, max(word, default=0)+1):
        j = next(i for i, x in enumerate(word) if x >= a)
        for exp, coeff in content(word[j+1:], m):
            mon = list(exp)
            mon[a-1] += 1
            d[tuple(mon)] += coeff
    return tuple(sorted(d.items()))


def count_table(mmax, nmax, weighted):
    # Euler-transform recurrence for the multiset of nonempty virtual parts
    # (each lower block plus one separator).
    # Need degree N+c_m at stage m. For d=n-c_m, the required previous index
    # is <= N, so one N-sized table per stage suffices.
    rows = [[1]+[0]*nmax, [1]*(nmax+1)]
    for m in range(2, mmax+1):
        c = m if weighted else 1
        top = nmax+c
        a = rows[-1]
        v = [0]*(top+1)
        for d in range(c, top+1):
            z = d*a[d-c]
            for k in range(d, top+1, d):
                v[k] += z
        p = [1]+[0]*top
        for k in range(1, top+1):
            s = sum(v[j]*p[k-j] for j in range(1, k+1))
            assert s % k == 0
            p[k] = s//k
        rows.append(p[c:])
    return rows


def compositions(n, m):
    if n == 0:
        yield ()
    for a in range(1, min(n,m)+1):
        for w in compositions(n-a,m):
            yield (a,)+w


def check_family(words, m):
    c_to_f = {}
    f_to_c = {}
    counts = Counter()
    for w in words:
        c, f = canonical(w), content(w,m)
        assert c_to_f.setdefault(c,f) == f
        assert f_to_c.setdefault(f,c) == c
        counts[c] += 1
    assert all(v == multiplicity(c) for c,v in counts.items())
    return len(counts), sum(counts.values())


def main():
    length_counts = count_table(4,8,False)
    weight_counts = count_table(8,13,True)
    total=0
    for m, nmax in [(1,8),(2,8),(3,8),(4,6)]:
        for n in range(nmax+1):
            a,b = check_family(product(range(1,m+1),repeat=n),m)
            assert a==length_counts[m][n], (m,n,a,length_counts[m][n])
            total += b
        content.cache_clear()
    print('length-bounded exact content/class-size checks:',total)
    total=0
    for m in [2,3,4,8]:
        for n in range(14):
            a,b = check_family(compositions(n,m),m)
            assert a==weight_counts[m][n], (m,n,a,weight_counts[m][n])
            total += b
        content.cache_clear()
    print('weight-bounded exact content/class-size checks:',total)
    print('length class counts, n=0..8:')
    for m in range(1,5): print(m,length_counts[m])
    print('weight class counts, N=0..13:')
    for m in range(1,9): print(m,weight_counts[m])


if __name__ == '__main__':
    main()
