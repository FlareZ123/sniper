"""Independent exact checker for the new potential DAG and A1 defense DAG.
No reliance on the generator's orbit search, memoization or autocorrelation.
"""
import argparse
from hashlib import sha256
from itertools import combinations

MASK = (1 << 32) - 1


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def points(m):
    while m:
        b = m & -m
        yield b.bit_length() - 1
        m ^= b


def all_flats():
    # Codimension-two linear functionals, independent of closure enumeration.
    forms = [sum(1 << x for x in range(32) if (x & d).bit_count() % 2)
             for d in range(1, 32)]
    ans = {a & b for u, v in combinations(forms, 2)
           for a in (u, MASK ^ u) for b in (v, MASK ^ v)}
    require(len(ans) == 620 and all(f.bit_count() == 8 for f in ans), 'flats')
    require(all(sum(bool(f & (1 << p)) for f in ans) == 155 for p in range(32)), 'incidence')
    return sorted(ans)


FLATS = all_flats()


def win(A):
    return any(A & f == f for f in FLATS)


def state(key):
    require(0 <= key < 1 << 64, 'state range')
    A, B = key & MASK, key >> 32
    require(not A & B and A.bit_count() - B.bit_count() in (0, 1), 'state legality')
    return A, B, MASK ^ (A | B), A.bit_count() == B.bit_count()


def stats(A, B, free):
    phi = 0
    counts = [[0] * 8 for _ in range(32)]
    for f in FLATS:
        if f & B:
            continue
        j = (f & A).bit_count()
        require(j < 8, 'Maker win')
        phi += 1 << j
        for p in points(f & free):
            counts[p][j] += 1
    weight = [sum((1 << j) * a for j, a in enumerate(row)) for row in counts]
    lex = [(w, *reversed(row)) for w, row in zip(weight, counts)]
    return phi, weight, lex


def analytic_terminal(A, B):
    free = MASK ^ (A | B)
    phi, weights, _ = stats(A, B, free)
    if not free:
        return True
    if A.bit_count() != B.bit_count():
        return phi < 256
    return phi + max(weights[p] for p in points(free)) < 256


def affine_image_table(code):
    require(0 < code < 1 << 30, 'affine code range')
    origin = code & 31
    basis = [(code >> (5 * (i + 1))) & 31 for i in range(5)]
    img = [origin]
    for v in basis:
        img += [x ^ v for x in img]
    require(len(set(img)) == 32, 'singular affine map')
    return img


def raw_child(A, B, maker, p):
    bit = 1 << p
    return (A | bit, B) if maker else (A, B | bit)


def read_dag(path):
    nodes = {}
    with open(path, encoding='ascii') as f:
        header = f.readline().strip()
        require(header in ('affine-potential-dag-v1', 'affine-mb-dag-v1'), 'header')
        for line in f:
            row = line.split()
            require(len(row) >= 2 and len(row) % 2 == 0, 'row width')
            k = int(row[0], 16)
            require(k not in nodes, 'duplicate node')
            moves = tuple((int(row[i], 16), int(row[i + 1], 16)) for i in range(2, len(row), 2))
            nodes[k] = (row[1], moves)
    require(0 in nodes, 'root absent')
    return header, nodes


def verify(path):
    header, nodes = read_dag(path)
    potential = header == 'affine-potential-dag-v1'
    stack = [0]
    seen = set()
    ne = nt = nm = nb = nbtie = 0
    max_depth = 0
    while stack:
        k = stack.pop()
        if k in seen:
            continue
        require(k in nodes, 'missing child')
        seen.add(k)
        A, B, free, maker = state(k)
        max_depth = max(max_depth, 32 - free.bit_count())
        typ, edges = nodes[k]
        require(not win(A), 'existing Maker win')
        if typ == 'T':
            require(not potential and not edges, 'explicit terminal')
            require(all(f & B or (f & free).bit_count() > 16 - A.bit_count() for f in FLATS), 'unsafe A1 terminal')
            nt += 1
            continue
        require(typ == ('M' if maker else 'B') and bool(free), 'turn')
        ps = [p for p, _ in edges]
        require(len(set(ps)) == len(ps) and all(0 <= p < 32 and free & (1 << p) for p in ps), 'illegal or duplicate move')
        if maker:
            require(set(ps) == set(points(free)), 'omitted Maker move')
            nm += 1
        elif potential:
            _, _, lex = stats(A, B, free)
            best = max(lex[p] for p in points(free))
            require(set(ps) == {p for p in points(free) if lex[p] == best}, 'omitted/nonoptimal Breaker move')
            nb += 1
            nbtie += len(ps) > 1
        else:
            require(len(ps) == 1, 'A1 Breaker response not unique')
            nb += 1
        for p, code in edges:
            ne += 1
            X, Y = raw_child(A, B, maker, p)
            if potential and code == 0:
                require(analytic_terminal(X, Y), 'unsafe analytic terminal')
                nt += 1
                continue
            img = affine_image_table(code)
            X1 = sum(1 << i for i, j in enumerate(img) if X & (1 << j))
            Y1 = sum(1 << i for i, j in enumerate(img) if Y & (1 << j))
            require(X1.bit_count() + Y1.bit_count() == A.bit_count() + B.bit_count() + 1, 'depth')
            stack.append(X1 | (Y1 << 32))
    require(len(seen) == len(nodes), 'unreachable nodes')
    with open(path, 'rb') as f:
        digest = sha256(f.read()).hexdigest()
    print('PASS', header, 'nodes', len(seen), 'edges', ne, 'terminals', nt, 'Maker', nm, 'Breaker', nb, 'Breaker ties', nbtie, 'maximum explicit depth', max_depth, 'SHA256', digest, flush=True)
    return digest


def pure_weight_counterexample():
    # Exact raw-board play from the independently generated failing branch.
    moves = [0,1,2,4,8,5,24,26,31,23,28,22,9,25,3,17,12,15,30,20,13,7,14,29,27,16,10]
    A = B = 0
    for i, p in enumerate(moves):
        free = MASK ^ (A | B)
        require(free & (1 << p) and not win(A), 'bad counterexample history')
        if i % 2:
            _, w, _ = stats(A, B, free)
            require(w[p] == max(w[j] for j in points(free)), 'nonmaximal pure-weight move')
            B |= 1 << p
        else:
            A |= 1 << p
    wins = [list(points(f)) for f in FLATS if A & f == f]
    require(bool(wins), 'counterexample did not win')
    print('PASS pure-weight tie counterexample: all 13 Breaker moves maximize weight; Maker flats', wins, flush=True)


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('dags', nargs='+')
    args = ap.parse_args()
    pure_weight_counterexample()
    for path in args.dags:
        verify(path)
