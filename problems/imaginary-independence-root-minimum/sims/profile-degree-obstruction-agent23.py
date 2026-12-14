#!/usr/bin/env python3
"""Exact link-Turan/degree-sequence obstruction for three outside clique vectors."""
from math import comb

M, OMEGA = 13, 7
VECTORS = {
    (47, 120, 209, 245, 187, 48): (77_703, 608, 0),
    (54, 124, 209, 245, 187, 48): (30_957, 3_460, 0),
    (57, 126, 209, 245, 187, 48): (17_193, 4_310, 1),
}

def turan(d, p, t):
    if t == 0: return 1
    if p <= 0 or t > p: return 0
    q, rem = divmod(d, p)
    parts = [q + 1] * rem + [q] * (p - rem)
    dp = [0] * (t + 1); dp[0] = 1
    for z in parts:
        for j in range(t, 0, -1): dp[j] += z * dp[j - 1]
    return dp[t]

def eg(ds):
    ds = sorted(ds, reverse=True)
    if sum(ds) % 2: return False
    p = [0]
    for d in ds: p.append(p[-1] + d)
    return all(p[k] <= k*(k-1) + sum(min(d,k) for d in ds[k:])
               for k in range(1, len(ds)+1))

def degree_sequences(total):
    out = []
    def rec(prefix, remaining, maxd):
        if len(prefix) == M:
            if remaining == 0: out.append(tuple(prefix))
            return
        slots = M - len(prefix)
        for d in range(min(maxd, remaining), -1, -1):
            rest = remaining - d
            if rest <= d * (slots - 1):
                rec(prefix + [d], rest, d)
    rec([], total, M - 1)
    return out

def analyze(vec):
    c = {i+2: x for i,x in enumerate(vec)}
    seqs = degree_sequences(2*c[2])
    link, graphical = [], []
    for ds in seqs:
        if any(sum(turan(d, OMEGA-1, t) for d in ds) < (t+1)*c[t+1]
               for t in range(2, OMEGA)):
            continue
        link.append(ds)
        if eg(ds): graphical.append(ds)
    return len(seqs), link, graphical

def main():
    for vec, expected in VECTORS.items():
        total, link, graph = analyze(vec)
        assert (total, len(link), len(graph)) == expected
        if vec[:2] == (57, 126):
            forced = (13, 57, 125, 155, 111, 43, 7)
            assert graph == [(12,)*6 + (6,)*7]
            assert forced != (13,) + vec
        else:
            assert graph == []
        print(f"PASS {vec}: {total:,} degree sequences, {len(link):,} link-Turan survivors, {len(graph)} graphical")
    print("PASS: all three outside clique vectors are unrealizable")

if __name__ == "__main__":
    main()
