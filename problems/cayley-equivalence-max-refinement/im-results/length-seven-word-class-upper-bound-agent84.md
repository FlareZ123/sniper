# Length-seven word-class upper bound (Agent 84)

## Result

For packed patterns of length seven, there are 47,293 patterns. Closing the published word-equivalence relations used in the length-six classification under the length-seven action gives 11,069 canonical components.

This is an **upper bound** on the number of word-equivalence classes, not a classification: the relation closure may be incomplete. It does not settle C8.6, which asks whether unrestricted Cayley-equivalence already implies word-equivalence.

The relations used are:

1. reversal and rank-complement symmetry;
2. reversal of an initial monotone block containing ranks (1,ldots,k), when every later rank exceeds (k);
3. the published prefix move for a prefix with one (1), all other letters (2), and all later ranks exceeding (2);
4. the published collapse of patterns containing exactly one (1), one (3), and (m-2) copies of (2).

## Reproducible computation

The following standalone Python program enumerates every packed pattern and computes the closure. It uses no floating-point arithmetic or heuristic pruning.

```python
from collections import defaultdict
from itertools import product

def symmetries(p):
    comp = ''.join(str(int(max(p)) + 1 - int(x)) for x in p)
    return p, p[::-1], comp, comp[::-1]

def canonical(p):
    return min(symmetries(p))

def packed_patterns(m):
    return [
        ''.join(map(str, x))
        for x in product(range(1, m + 1), repeat=m)
        if set(x) == set(range(1, max(x) + 1))
    ]

def word_classes(m):
    pats = packed_patterns(m)
    reps = set(map(canonical, pats))
    parent = {p: p for p in reps}

    def root(x):
        while x != parent[x]:
            x = parent[x]
        return x

    def merge(p, q):
        a, b = root(canonical(p)), root(canonical(q))
        if a != b:
            parent[max(a, b)] = min(a, b)

    for p in pats:
        for k in range(2, m + 1):
            inc = ''.join(map(str, range(1, k + 1)))
            if p[:k] in (inc, inc[::-1]) and all(int(x) > k for x in p[k:]):
                merge(p, p[:k][::-1] + p[k:])

        for t in range(2, m + 1):
            a, b = p[:t], p[t:]
            if (a.count('1') == 1 and a.count('2') == t - 1
                    and all(int(x) > 2 for x in b)):
                merge(p, '1' + '2' * (t - 1) + b)

        if (p.count('1') == 1 and p.count('3') == 1
                and p.count('2') == m - 2):
            merge(p, '1' + '2' * (m - 2) + '3')

    classes = defaultdict(list)
    for p in reps:
        classes[root(p)].append(p)
    return pats, classes

if __name__ == '__main__':
    pats, classes = word_classes(7)
    assert len(pats) == 47293
    assert len(classes) == 11069
    print(f'packed patterns: {len(pats)}')
    print(f'published-relation components: {len(classes)}')
```

## Interpretation and next step

The computation supplies a finite target size for the next unrestricted-signature experiment. The main unresolved task is to distinguish these 11,069 components using exact unrestricted avoidance counts (A_p(n)), or to find a pair of distinct components with a proof of identical unrestricted counts.

No new unrestricted-equivalence class count, proof of C8.6 at length seven, or counterexample is claimed here.
