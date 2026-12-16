"""Exact finite witness checker; no solver or random search."""
from pathlib import Path
from collections import Counter
from itertools import product, combinations

def check(rows, n, offset, marked, chain_expected, R_expected, counts):
    assert len(rows) == n and all(len(r) == n for r in rows)
    a = [[offset + int(c) for c in r] for r in rows]
    assert all(offset <= t < n for row in a for t in row)
    assert all(a[i][j] == a[j][i] for i, j in product(range(n), repeat=2))
    assert all((a[i][j] == n-1) == (i in marked and j in marked)
               for i, j in product(range(n), repeat=2))
    assert all(a[a[i][j]][a[k][l]] == a[a[i][k]][a[j][l]]
               for i, j, k, l in product(range(n), repeat=4))
    image = set(range(n))
    chain = [tuple(sorted(image))]
    while True:
        new = {a[i][j] for i, j in product(image, repeat=2)}
        if new == image:
            break
        assert new < image
        image = new
        chain.append(tuple(sorted(image)))
    assert chain == chain_expected
    h = [Counter(r) for r in a]
    pairs = []
    for i, j in combinations(range(n), 2):
        overlap = sum((h[i] & h[j]).values())
        left = Counter(a[i][k] for k in range(n) if k != j)
        right = Counter(a[j][k] for k in range(n) if k != i)
        assert sum((left & right).values()) == overlap - 1
        pairs.append(overlap)
    assert Counter(pairs) == dict(enumerate(counts, 1))
    R = max(pairs)
    assert R == R_expected and R < (n+1)//2
    print(f"PASS n={n}: image sizes {[len(t) for t in chain]}, R={R}, excluded maximum={R-1}, pairs={len(pairs)}, quadruples={n**4}")

if __name__ == "__main__":
    import re
    proof = Path(__file__).resolve().parents[1] / "im-results/noncollapse-witnesses-agent83.md"
    blocks = re.findall(r"```text\n([0-9\n]+)```", proof.read_text())
    assert len(blocks) == 2
    check(blocks[0].splitlines(), 25, 15, {0, 1, 24},
          [tuple(range(25)), tuple(range(15, 25)), (15, 24)], 12,
          [1,5,17,22,19,21,19,16,14,21,31,114])
    check(blocks[1].splitlines(), 27, 17, {0},
          [tuple(range(27)), tuple(range(17, 27)), (17,18), (17,)], 13,
          [3,3,13,19,27,21,22,22,10,24,24,52,111])
