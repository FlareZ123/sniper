#!/usr/bin/env python3
"""Independent diagnostic of one-deletion fibre sizes; no author code used."""
from collections import Counter, defaultdict
import sys


def packed(n):
    if n == 0:
        yield (), 0
        return
    for p, k in packed(n - 1):
        for a in range(1, k + 1):
            yield p + (a,), k
        for a in range(1, k + 2):
            yield tuple(x + (x >= a) for x in p) + (a,), k + 1


def expected(p, k, delta):
    m = len(p)
    multiplicity = Counter(p)
    s = sum(c == 1 for c in multiplicity.values())
    # W[t] is the sum of max(fibre_size - t + 1, 0) over hosts.
    W = [0] * (m + 4)
    W[1] = (k + delta) * (m + 1)
    for t in range(2, m + 2):
        q = t - 1
        if delta == 1 and q == 1:
            W[t] = 2 * s
            continue
        for j in range(m - q + 1):
            b = p[j:j+q]
            if delta == 0:
                W[t] += len(set(b)) == 1
            else:
                W[t] += all(multiplicity[x] == 1 for x in b) and (
                    all(b[i+1] - b[i] == 1 for i in range(q-1)) or
                    all(b[i+1] - b[i] == -1 for i in range(q-1)))
    return Counter({d: W[d] - 2*W[d+1] + W[d+2]
                    for d in range(1, m+2) if W[d] - 2*W[d+1] + W[d+2]})


def check(max_m):
    total_p = total_w = total_f = 0
    for m in range(1, max_m + 1):
        hist = defaultdict(Counter)
        n_w = n_f = 0
        for w, K in packed(m+1):
            n_w += 1
            # Standardize each actual one-deletion, independent of fibre lemma.
            groups = defaultdict(list)
            for i in range(m+1):
                v = w[:i] + w[i+1:]
                rank = {a: j+1 for j, a in enumerate(sorted(set(v)))}
                p = tuple(rank[a] for a in v)
                groups[p, K-len(rank)].append(i)
            for key, marks in groups.items():
                assert marks == list(range(marks[0], marks[-1]+1)), (w, key, marks)
                hist[key][len(marks)] += 1
                n_f += 1
        n_p = 0
        for p, k in packed(m):
            n_p += 1
            for delta in (0, 1):
                got = hist.pop((p, delta), Counter())
                want = expected(p, k, delta)
                assert got == want, (p, delta, got, want)
                assert all(x > 0 for x in want.values())
        assert not hist
        total_p += n_p
        total_w += n_w
        total_f += n_f
        print(f'm={m} patterns={n_p} hosts={n_w} nonempty_fibres={n_f}', flush=True)
    print(f'PASS patterns={total_p} hosts={total_w} nonempty_fibres={total_f}')

if __name__ == '__main__':
    check(int(sys.argv[1]) if len(sys.argv) > 1 else 6)
