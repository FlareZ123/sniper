#!/usr/bin/env python3
"""Independent exact checker for the universal greedy defense DAG.
No search heuristics, canonicalization, or external dependencies are trusted.
Run without Python -O; all proof checks use explicit exceptions, not assert.
"""
import argparse
from collections import Counter, deque
from pathlib import Path

MASK = (1 << 32) - 1


def require(condition, message):
    if not condition:
        raise ValueError(message)


def flats():
    # Independent construction: cosets of intersections of kernels of two
    # distinct nonzero linear forms on F_2^5 (every such pair is independent).
    result = set()
    for a in range(1, 32):
        for b in range(a + 1, 32):
            cells = [0] * 4
            for x in range(32):
                c = ((a & x).bit_count() & 1) | (((b & x).bit_count() & 1) << 1)
                cells[c] |= 1 << x
            result.update(cells)
    require(len(result) == 620 and all(e.bit_count() == 8 for e in result),
            "incorrect affine-flat enumeration")
    require(all(sum(bool(e & (1 << x)) for e in result) == 155 for x in range(32)),
            "point incidence mismatch")
    return sorted(result)


def parse(path):
    nodes = {}
    with open(path, "r", encoding="ascii") as f:
        require(f.readline().strip() == "affine-greedy-dag-v1", "wrong header")
        for lineno, line in enumerate(f, 2):
            fields = line.split()
            require(len(fields) >= 2 and len(fields) % 2 == 0, f"bad row {lineno}")
            k = int(fields[0], 16)
            require(0 <= k < (1 << 64) and k not in nodes, f"bad/duplicate key {lineno}")
            tag = fields[1]
            require(tag in ("T", "M", "G"), f"bad tag {lineno}")
            moves = tuple((int(fields[j], 16), int(fields[j + 1], 16))
                          for j in range(2, len(fields), 2))
            nodes[k] = (tag, moves)
    require(0 in nodes, "root missing")
    return nodes


def affine_image(a, b, packed):
    # Map canonical coordinate y to the raw board f(y)=o+sum y_i*d_i.
    require(0 <= packed < (1 << 30), "invalid packed affine map")
    origin = packed & 31
    basis = [(packed >> (5 * i)) & 31 for i in range(1, 6)]
    xs = [origin]
    for d in basis:
        xs += [x ^ d for x in xs]
    require(len(set(xs)) == 32, "noninvertible affine map")
    ca = cb = 0
    for y, x in enumerate(xs):
        ca |= ((a >> x) & 1) << y
        cb |= ((b >> x) & 1) << y
    return ca | (cb << 32)


def check(nodes):
    lines = flats()
    counts = Counter()
    edge_count = 0
    seen = {0}
    todo = deque([0])
    while todo:
        k = todo.popleft()
        a, b = k & MASK, k >> 32
        na, nb = a.bit_count(), b.bit_count()
        require(not (a & b) and na in (nb, nb + 1) and na <= 16 and nb <= 16,
                f"illegal board {k:x}")
        require(not any((e & a) == e for e in lines), f"Maker already won at {k:x}")
        tag, moves = nodes[k]
        counts[tag] += 1
        free = MASK ^ (a | b)
        if tag == "T":
            require(not moves, f"terminal has moves {k:x}")
            require(not any(not (e & b) and (e & free).bit_count() <= 16 - na for e in lines),
                    f"nonterminal marked terminal {k:x}")
            continue
        require((tag == "M") == (na == nb), f"wrong turn at {k:x}")
        if tag == "M":
            expected = free
        else:
            profiles = [[0] * 9 for _ in range(32)]
            for e in lines:
                if e & b:
                    continue
                r = (e & free).bit_count()
                if not 1 <= r <= 16 - na:
                    continue
                for p in range(32):
                    if e & free & (1 << p):
                        profiles[p][0] += 1 << (8 - r)
                        profiles[p][r] += 1
            best = max(profiles[p] for p in range(32) if free & (1 << p))
            expected = sum(1 << p for p in range(32)
                           if free & (1 << p) and profiles[p] == best)
        used = 0
        for p, trans in moves:
            require(0 <= p < 32 and (free & (1 << p)) and not (used & (1 << p)),
                    f"illegal/repeated move {k:x}:{p}")
            used |= 1 << p
            aa, bb = (a | (1 << p), b) if tag == "M" else (a, b | (1 << p))
            child = affine_image(aa, bb, trans)
            require(child in nodes, f"missing child {child:x} of {k:x}")
            require(((child & MASK) | (child >> 32)).bit_count() == na + nb + 1,
                    f"non-increasing ply {k:x}")
            edge_count += 1
            if child not in seen:
                seen.add(child)
                todo.append(child)
        require(used == expected, f"incomplete or incorrect {tag} move coverage {k:x}")
    require(len(seen) == len(nodes), "unreachable/extraneous certificate nodes")
    return counts, edge_count


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("certificate", type=Path)
    args = parser.parse_args()
    nodes = parse(args.certificate)
    counts, edges = check(nodes)
    print(f"PASS: {len(nodes)} reachable nodes, {edges} legal affine-witnessed edges, "
          f"{counts['T']} terminals, {counts['M']} universal Maker nodes, "
          f"{counts['G']} universal greedy Breaker nodes")
    print("THEOREM: Every play of the lexicographic greedy Breaker rule prevents Maker completion.")


if __name__ == "__main__":
    main()
