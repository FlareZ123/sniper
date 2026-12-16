#!/usr/bin/env python3
"""Independent exact check of Agent21's root6.cert and improved rank certificate.

Uses distances to previous equal symbol as permutation-invariant signatures,
not the author's first-occurrence naming or C++ replay.  All five literal
children are checked against bounded squares or earlier contiguous factors.
The optional optimization solves the all-gaps, all-rows finite min/max system
by synchronous induction, then takes a dependency-closed rank-ordered subset.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from pathlib import Path
import argparse
import hashlib

ALPHABET = '01234'


def git_blob(data):
    return hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest()


@lru_cache(maxsize=300_000)
def signature(word):
    last = {}
    result = []
    for i, a in enumerate(word):
        result.append(i - last[a] if a in last else 0)
        last[a] = i
    return tuple(result)


@lru_cache(maxsize=300_000)
def square(word, period):
    return any(word[i:i+p] == word[i+p:i+2*p]
               for p in range(1, period+1)
               for i in range(len(word)-2*p+1))


def read_rows(path, period):
    data = path.read_bytes()
    rows = [(w, int(g)) for w, g in (line.split() for line in data.decode().splitlines())]
    assert rows[-1] == ('0', 0)
    assert all(w and set(w) <= set(ALPHABET) and 0 <= g <= len(w)
               and not square(w, period) for w, g in rows)
    print(f'{path.name}: blob {git_blob(data)}, {len(rows)} rows, max length {max(len(w) for w,_ in rows)}')
    return rows


def add(index, word, row):
    for sig in {signature(word), signature(word[::-1])}:
        index[sig].append(row)


def prior_factors(word, index):
    # Full contiguous substring search, never a subsequence test.
    found = set()
    for i in range(len(word)):
        for j in range(i+1, len(word)+1):
            found.update(index.get(signature(word[i:j]), ()))
    return sorted(found)


def verify(rows, period):
    index = defaultdict(list)
    ranks = []
    branches = Counter()
    for k, (word, gap) in enumerate(rows):
        heights = []
        for a in ALPHABET:
            child = word[:gap] + a + word[gap:]
            if square(child, period):
                heights.append(0)
                branches['square'] += 1
            else:
                js = prior_factors(child, index)
                assert js, (k, word, gap, a, child)
                heights.append(min(ranks[j] for j in js))
                branches['earlier_factor'] += 1
        ranks.append(1+max(heights))
        add(index, word, k)
    print('literal certificate:', len(rows), 'rows;', dict(branches), '; root rank', ranks[-1])
    print('rank histogram:', dict(sorted(Counter(ranks).items())))
    return ranks[-1]


def optimize(rows, period):
    index = defaultdict(list)
    for k, (w, _) in enumerate(rows):
        add(index, w, k)
    opts = []
    for w, _ in rows:
        gaps = []
        for g in range(len(w)+1):
            branches = []
            for a in ALPHABET:
                v = w[:g] + a + w[g:]
                factors = [-1] if square(v, period) else prior_factors(v, index)
                if not factors:
                    break
                branches.append(factors)
            if len(branches) == len(ALPHABET):
                gaps.append((g, branches))
        opts.append(gaps)
    # INF denotes not yet certified.  A row at level h can use only a square
    # or a row with an already-certified smaller rank on every response.
    inf = len(rows)+1
    ranks = [inf] * len(rows)
    choices = {}
    for h in range(1, len(rows)+2):
        new = {}
        for k, gaps in enumerate(opts):
            if ranks[k] != inf:
                continue
            for g, branches in gaps:
                best = [min(ids, key=lambda i: (0 if i == -1 else ranks[i], i)) for ids in branches]
                if all(i == -1 or ranks[i] < h for i in best):
                    new[k] = (g, best)
                    break
        if not new:
            break
        for k, ch in new.items():
            ranks[k] = h
            choices[k] = ch
    root = len(rows)-1
    assert root in choices
    used = set()
    stack = [root]
    while stack:
        k = stack.pop()
        if k == -1 or k in used:
            continue
        used.add(k)
        stack.extend(choices[k][1])
    order = sorted(used, key=lambda k: (ranks[k], k))
    assert order[-1] == root
    result = [(rows[k][0], choices[k][0]) for k in order]
    print('all-gap optimum within given word pool:', ranks[root], 'moves;', len(used), 'dependency rows;',
          sum(choices[k][0] != rows[k][1] for k in used), 'changed gaps')
    assert verify(result, period) == ranks[root]
    return result


def main():
    p = argparse.ArgumentParser()
    p.add_argument('certificate', type=Path)
    p.add_argument('--period', type=int, default=6)
    p.add_argument('--optimize', type=Path)
    args = p.parse_args()
    rows = read_rows(args.certificate, args.period)
    verify(rows, args.period)
    if args.optimize:
        out = optimize(rows, args.period)
        args.optimize.write_text(''.join(f'{w} {g}\n' for w,g in out))
        print('optimized blob:', git_blob(args.optimize.read_bytes()))

if __name__ == '__main__':
    main()
