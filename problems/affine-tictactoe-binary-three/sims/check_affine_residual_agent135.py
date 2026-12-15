"""Check the abstract residual-game certificate, independently of its generator.

Usage: python3 check_affine_residual_agent135.py certificate.txt [--negative]
No search, affine canonicalization, or greedy-policy correctness is assumed.
"""
from collections import Counter, deque
from itertools import combinations
from pathlib import Path
import sys

ALPHABET = '0123456789abcdefghijklmnopqrstuv'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def flat_family():
    # Enumerate 3D linear spans directly, rather than dual equations.
    directions = set()
    for a, b, c in combinations(range(1, 32), 3):
        sub = {0, a, b, c, a ^ b, a ^ c, b ^ c, a ^ b ^ c}
        if len(sub) == 8:
            directions.add(tuple(sorted(sub)))
    require(len(directions) == 155, 'linear-subspace count')
    family = tuple(sorted({sum(1 << (x ^ t) for x in sub)
                           for sub in directions for t in range(32)}))
    require(len(family) == 620, 'affine-flat count')
    require(all(sum(bool(f & (1 << x)) for f in family) == 155
                for x in range(32)), 'point incidences')
    return family


def reduce_family(edges, n):
    # Keep exactly the inclusion-minimal reachable residual sets.
    result = []
    for e in sorted(set(edges), key=lambda x: (x.bit_count(), x)):
        if e.bit_count() > n // 2:
            break
        if not any((e & f) == f for f in result):
            result.append(e)
    return tuple(sorted(result))


def successor(edges, n, p, perm):
    # Permutation maps the old compressed free order to child labels.
    old_points = [i for i in range(n) if i != p]
    image = {1 << x: 1 << y for x, y in zip(old_points, perm)}
    ans = []
    for e in edges:
        if n % 2 and e & (1 << p):
            continue
        e &= ~(1 << p)
        z = 0
        while e:
            low = e & -e
            z |= image[low]
            e ^= low
        ans.append(z)
    return reduce_family(ans, n - 1)


def parse(lines):
    require(lines and lines[0] == 'affine-residual-dag-v1', 'header')
    records = []
    for line in lines[1:]:
        words = line.split()
        require(len(words) >= 2, 'short record')
        n, kind = int(words[0]), words[1]
        require(0 <= n <= 32 and kind in ('T', 'P', 'M', 'B'), 'record type')
        if kind == 'T':
            require(len(words) == 2, 'terminal payload')
            data = ()
        elif kind == 'P':
            require(n % 2 == 0, 'pairing at wrong turn')
            data = tuple(int(w, 16) for w in words[2:])
        else:
            require(n > 0 and (n % 2 == 0) == (kind == 'M'), 'wrong turn')
            require((len(words)-2) % 3 == 0, 'bad transitions')
            data = []
            for i in range(2, len(words), 3):
                p, j = int(words[i]), int(words[i+1])
                word = words[i+2]
                perm = () if word == '-' else tuple(ALPHABET.index(c) for c in word)
                require(0 <= p < n and sorted(perm) == list(range(n-1)), 'bad move/permutation')
                data.append((p, j, perm))
            require(([p for p, _, _ in data] == list(range(n))) if kind == 'M'
                    else len(data) == 1, 'incomplete/invalid move coverage')
        records.append((n, kind, data))
    return records


def check(lines, verbose=False):
    records = parse(lines)
    require(records and records[0][0] == 32, 'root')
    families = {0: flat_family()}
    todo = deque([0])
    counts = Counter()
    while todo:
        i = todo.popleft()
        n, kind, data = records[i]
        H = families[i]
        require(0 not in H, f'Maker already won at {i}')
        require(all(0 < e < (1 << n) and e.bit_count() <= min(8, n//2)
                    for e in H), f'family bounds at {i}')
        counts[kind] += 1
        if kind == 'T':
            w = [0]*n
            W = 0
            for e in H:
                value = 1 << (8-e.bit_count())
                W += value
                for p in range(n):
                    if e & (1 << p):
                        w[p] += value
            require(W + (max(w, default=0) if n % 2 == 0 else 0) < 256,
                    f'unsafe potential terminal {i}')
        elif kind == 'P':
            used = 0
            for pair in data:
                require(0 < pair < (1 << n) and pair.bit_count() == 2 and not pair & used,
                        f'invalid pairing terminal {i}')
                used |= pair
            require(all(any(e & pair == pair for pair in data) for e in H),
                    f'uncovered residual edge at {i}')
        else:
            for p, j, perm in data:
                require(0 <= j < len(records) and records[j][0] == n-1,
                        f'wrong child layer {i} -> {j}')
                child = successor(H, n, p, perm)
                require(0 not in child, f'Maker win on transition {i} -> {j}')
                if j in families:
                    require(families[j] == child, f'relabeling mismatch {i} -> {j}')
                else:
                    families[j] = child
                    todo.append(j)
                counts['edges'] += 1
    require(len(families) == len(records), 'unreachable extra records')
    if verbose:
        print('PASS independent residual checker', len(records), 'nodes', dict(counts))
    return counts


def negative_controls(lines):
    # All three corruptions must be rejected; no assertions are used.
    root = lines[1].split()
    mutants = [lines[:1]+['32 T']+lines[2:],
               lines[:1]+[' '.join(root[:-3])]+lines[2:]]
    bad = root.copy()
    bad[4] = bad[4][0] * len(bad[4])
    mutants.append(lines[:1]+[' '.join(bad)]+lines[2:])
    for mutation in mutants:
        try:
            check(mutation)
        except ValueError:
            continue
        raise ValueError('negative control was accepted')
    print('PASS three negative controls')


if __name__ == '__main__':
    lines = Path(sys.argv[1]).read_text(encoding='ascii').splitlines()
    check(lines, True)
    if '--negative' in sys.argv[2:]:
        negative_controls(lines)
