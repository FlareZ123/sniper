#!/usr/bin/env python3
"""Independent direct-matching and Lean-cover replay for the order-23 witness.

Reads only the literal operation table and cover masks from the pinned author
artifacts. It does not use the author's fiber-count matching formula.
"""
from collections import Counter
from hashlib import sha1
from itertools import combinations
from pathlib import Path
import re

HERE = Path(__file__).parent
DATA = HERE / "check_medial23_agent77.py"
LEAN = HERE / "Medial23Agent77.lean"

def git_blob_sha(path):
    raw = path.read_bytes()
    return sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()

source = DATA.read_text()
rows_match = re.search(r'ROWS = """(.*?)"""', source, re.S)
assert rows_match, "could not locate literal table"
rows = rows_match.group(1).splitlines()
N, A = 23, 14
T = [list(map(int, row)) for row in rows]
assert len(T) == N and all(len(row) == N for row in T)
assert set(z for row in T for z in row) == set(range(9))
assert all(T[i][j] == T[j][i] for i in range(N) for j in range(N))
assert all(T[i][j] == 5 for i in range(A, N) for j in range(A, N))


def maximum_matching(a, b):
    """Kuhn augmenting-path algorithm on the literal legal equality graph."""
    right_match = [-1] * N

    def augment(x, seen):
        for y in range(N):
            if y == a or seen[y] or T[a][x] != T[b][y]:
                continue
            seen[y] = True
            if right_match[y] == -1 or augment(right_match[y], seen):
                right_match[y] = x
                return True
        return False

    size = 0
    for x in range(N):
        if x != b and augment(x, [False] * N):
            size += 1
    pairs = sorted((x, y) for y, x in enumerate(right_match) if x != -1)
    return size, pairs

hist = Counter()
maxima = [(-1, None) for _ in range(3)]
for a, b in combinations(range(N), 2):
    size, _ = maximum_matching(a, b)
    reverse_size, _ = maximum_matching(b, a)
    assert size == reverse_size, (a, b, size, reverse_size)
    assert size < 11, (a, b, size)
    kind = int(a >= A) + int(b >= A)
    maxima[kind] = max(maxima[kind], (size, (a, b)))
    hist[size] += 1
assert maxima == [(10, (11, 13)), (10, (13, 20)), (10, (21, 22))]
assert sorted(hist.items()) == [
    (0, 1), (1, 4), (2, 19), (3, 24), (4, 15), (5, 18),
    (6, 8), (7, 17), (8, 14), (9, 35), (10, 98)
]
size, witness = maximum_matching(11, 13)
assert size == 10
assert len({x for x, _ in witness}) == len(witness)
assert len({y for _, y in witness}) == len(witness)
assert all(x != 13 and y != 11 and T[11][x] == T[13][y] for x, y in witness)

lean = LEAN.read_text()
def parse_rows(start, end):
    section = lean.split(start, 1)[1].split(end, 1)[0]
    return [list(map(int, m.group(1).split(','))) for m in re.finditer(r"#\[([0-9,\s]+)\]", section)]
LT = parse_rows("def table : Array (Array E) := #[", "\ndef mul")
MASK = parse_rows("def masks : Array (Array Nat) := #[", "\ndef chooseL")
assert len(LT) == len(MASK) == N and all(len(r) == N for r in LT + MASK)
assert LT == [[z + 14 for z in row] for row in T]
assert all(14 <= z <= 22 for row in LT for z in row)
assert all(LT[i][j] == LT[j][i] for i in range(N) for j in range(N))
assert all(LT[i][j] == 19 for i in range(A, N) for j in range(A, N))

cover_hist = Counter()
for a in range(N):
    for b in range(N):
        if a == b:
            continue
        left = {x for x in range(N) if x != b and ((MASK[a][b] >> (LT[a][x] - 14)) & 1)}
        right = {y for y in range(N) if y != a and not ((MASK[a][b] >> (LT[b][y] - 14)) & 1)}
        cover_size = len(left) + len(right)
        assert cover_size <= 10, (a, b, cover_size)
        cover_hist[cover_size] += 1
        for x in range(N):
            if x == b:
                continue
            for y in range(N):
                if y != a and LT[a][x] == LT[b][y]:
                    assert x in left or y in right, (a, b, x, y)
        direct, _ = maximum_matching(a, b)
        assert direct <= cover_size, (a, b, direct, cover_size)

assert git_blob_sha(LEAN) == "640ee6a8dd7a3b7c0382f13c0ebff35651338ca8"
assert git_blob_sha(DATA) == "549ecc20ad62c7525fabe4acc9d4f12cfc6d3e7c"
print("PASS: direct augmenting-path matching on all 253 unordered pairs")
print("class maxima:", maxima)
print("histogram:", sorted(hist.items()))
print("explicit size-10 matching for (11,13):", witness)
print("PASS: Lean table agrees with manuscript table; all 506 ordered-pair bit-mask covers valid")
print("cover sizes:", sorted(cover_hist.items()))
print("exact Lean blob:", git_blob_sha(LEAN))
