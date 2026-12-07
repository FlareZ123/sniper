#!/usr/bin/env python3
"""Exact local GF(8) carrier obstruction for binary AU head shape (2,1).

No third-party dependencies.  Run with Python 3.  The certificate generation
uses only field arithmetic, finite binary spans, and projective collision tests.
It checks 567 representatives of distinct parameter-line pairs; the same-line
case is covered separately by the dimension argument and the fixed orbit.
"""
from collections import Counter
from itertools import product
import argparse
import json
from pathlib import Path

Q = 8
ALPHA = 2
MOD = 0b1011

def mul(a, b):
    z = 0
    for _ in range(3):
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a & 8:
            a ^= MOD
    return z


MUL = [[mul(a, b) for b in range(8)] for a in range(8)]
INV = [0] + [next(b for b in range(1, 8) if MUL[a][b] == 1) for a in range(1, 8)]
SC = [[MUL[a][v & 7] | (MUL[a][(v >> 3) & 7] << 3) | (MUL[a][v >> 6] << 6)
       for v in range(512)] for a in range(8)]
H = (0, INV[ALPHA], INV[ALPHA ^ 1], INV[ALPHA] ^ INV[ALPHA ^ 1])
TAU = next(a for a in range(8) if a not in H)
assert H == (0, 5, 6, 3) and TAU == 1


def proj(v):
    if v == 0:
        return 0
    a = next((v >> i) & 7 for i in (0, 3, 6) if (v >> i) & 7)
    return SC[INV[a]][v]


PROJ = [proj(v) for v in range(512)]

def pair(x, y):
    return x | (y << 9)


def cols(M):
    return M & 511, M >> 9


def rank_one(M):
    x, y = cols(M)
    return M != 0 and (x == 0 or y == 0 or PROJ[x] == PROJ[y])


def orbit_points(t, v):
    return [t ^ SC[u][v] for u in H]


def generators(a, t, v):
    result = []
    for u, x in zip(H, orbit_points(t, v)):
        b = a ^ u
        result.extend((pair(x, SC[b][x]), pair(SC[ALPHA][x], SC[MUL[ALPHA][b] ^ 1][x])))
    return result


def expected_rank_one(a, t, v):
    g = generators(a, t, v)
    return {z for i in range(0, 8, 2) for z in (g[i], g[i + 1], g[i] ^ g[i + 1])}


def binary_span(gs):
    """Return each vector with a witness mask in the original generator list."""
    out = {0: 0}
    for i, g in enumerate(gs):
        if g in out:
            continue
        out.update((x ^ g, mask | (1 << i)) for x, mask in list(out.items()))
    return out


def mix(gs, mask):
    r = 0
    for i, g in enumerate(gs):
        if (mask >> i) & 1:
            r ^= g
    return r


G0 = generators(0, 1, 8)
P0 = {PROJ[x] for x in orbit_points(1, 8)}
E0 = expected_rank_one(0, 1, 8)
S0 = binary_span(G0)
assert len(S0) == 32 and {x for x in S0 if rank_one(x)} == E0
assert len(E0) == 12


def normalized_pairs():
    # First plane L0 = span(e1,e2).  For a different second plane, either
    # its t is outside L0 (normalize t=e3), or t is in L0 and v outside
    # (normalize v=e3), by a map fixing e1,e2 pointwise.
    yield from ((64, v) for v in range(1, 512) if PROJ[v] != PROJ[64])
    yield from ((t, 64) for t in range(1, 64))


def verify_case(t, v):
    points = P0 | {PROJ[x] for x in orbit_points(t, v)}
    if len(points) != 8:
        return (0, 0, 0, 0), "unit collision"
    gs = G0 + generators(TAU, t, v)
    S = binary_span(gs)
    E = E0 | expected_rank_one(TAU, t, v)
    assert len(S) == 1024  # distinct output planes, no rank-one intersection
    # A nonzero matrix with first column zero lies in the socle fiber.
    # It determines the actual socle generator up to the three indicated scalars.
    s = next(x for x in S if x != 0 and (x & 511) == 0)
    socle = s >> 9
    smask = S[s]
    witnesses = []
    for w in (socle, SC[INV[ALPHA]][socle], SC[INV[ALPHA ^ 1]][socle]):
        if PROJ[w] in points:
            witnesses.append(65536 * 4)  # collision sentinel, outside 18-bit masks
            continue
        g = gs + [pair(0, w), pair(0, SC[ALPHA][w])]
        expected = E | {g[-2], g[-1], g[-2] ^ g[-1]}
        Splus = binary_span(g)
        witness = next((x for x in Splus if rank_one(x) and x not in expected), None)
        assert witness is not None, (t, v, w)
        mask = Splus[witness]
        assert mix(g, mask) == witness and mask < 2**18
        witnesses.append(mask)
    assert mix(gs, smask) == s
    return (smask, *witnesses), "rank-one contradiction"


def check_certificate(t, v, data):
    smask, *witnesses = data
    points = P0 | {PROJ[x] for x in orbit_points(t, v)}
    if len(points) != 8:
        return True
    gs = G0 + generators(TAU, t, v)
    E = E0 | expected_rank_one(TAU, t, v)
    s = mix(gs, smask)
    if s == 0 or s & 511:
        return False
    socle = s >> 9
    for w, mask in zip((socle, SC[INV[ALPHA]][socle], SC[INV[ALPHA ^ 1]][socle]), witnesses):
        if PROJ[w] in points:
            continue
        g = gs + [pair(0, w), pair(0, SC[ALPHA][w])]
        x = mix(g, mask)
        if not rank_one(x) or x in E | {g[-2], g[-1], g[-2] ^ g[-1]}:
            return False
    return True


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--json", type=Path, help="write literal contradiction witnesses")
    args = ap.parse_args()
    records = []
    counts = Counter()
    for t, v in normalized_pairs():
        data, reason = verify_case(t, v)
        assert check_certificate(t, v, data)
        records.append([t, v, *data])
        counts[reason] += 1
    assert len(records) == 567
    print("fixed orbit: binary span dimension 5; rank-one count 12")
    print("normalized distinct-plane pairs:", len(records))
    print("contradiction categories:", dict(counts))
    print("same-plane case: second orbit contradicts the dimension-5 restricted trace dual")
    if args.json:
        args.json.write_text(json.dumps(records, separators=(",", ":")) + "\n")
    print("PASS: no local GF(8) carrier with two distinct or coincident parameter orbit planes")

if __name__ == "__main__":
    main()
