#!/usr/bin/env python3
"""Exact proof checker. Requires only the Python standard library."""
import base64
import hashlib
import json
import math
from collections import Counter
from fractions import Fraction
from pathlib import Path
import zlib

ROOT = Path(__file__).resolve().parent
DIGESTS = {
    5: "ba929d592bfaaa79f754c3d62e03d3383a1bddad3bd37a31a79d95d97c246446",
    6: "fd84e77be9c1d72ed613db19c84b43e6a2d8511c5fdf9e883711d9476f4add7d",
    7: "0876cf66071c66c9204126ab678d75ef0634a0ff81cf0d6ff3b8d8c16c7c0f8b",
}

def compositions(n, d):
    if d == 1:
        yield (n,)
    else:
        for i in range(n + 1):
            for rest in compositions(n - i, d - 1):
                yield (i, *rest)

def tails(alpha):
    return [sum(alpha[i:]) - (len(alpha) - i) for i in range(len(alpha))]

def automatic(d):
    return [[[list(a), 1, 1]] for n in range(d + 1)
            for a in compositions(n, d) if max(tails(a)) <= 0]

def load(d):
    raw = zlib.decompress(base64.b64decode((ROOT / f"groups-{d}.b64").read_text().strip(), validate=True))
    assert hashlib.sha256(raw).hexdigest() == DIGESTS[d]
    return automatic(d) + json.loads(raw)

def verify(d, groups):
    seen = set()
    sizes = Counter()
    for G in groups:
        assert G
        coeff = [Fraction(0) for _ in range(d)]
        for alpha, n, m in G:
            assert len(alpha) == d and all(type(x) is int and x >= 0 for x in alpha)
            assert type(n) is type(m) is int and n > 0 and m > 0
            alpha = tuple(alpha)
            assert alpha not in seen and sum(alpha) <= d + 1
            seen.add(alpha)
            for i, c in enumerate(tails(alpha)):
                coeff[i] += Fraction(n, m) * c
        assert all(x <= 0 for x in coeff), (G, coeff)
        sizes[len(G)] += 1
    target = 1 + sum(math.comb(2*j - 1, j) for j in range(1, d + 1))
    assert len(groups) == target
    print(f"d={d}: {len(groups)} groups, {len(seen)} distinct points; sizes {dict(sizes)}")
    return seen

if __name__ == "__main__":
    for d in DIGESTS:
        verify(d, load(d))
