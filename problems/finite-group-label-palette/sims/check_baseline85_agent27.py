#!/usr/bin/env python3
"""Independent exact replay of the signed-incidence exterior baseline lemma.

For seeded connected interiors with one crossing bundle to each pole, enumerate
all physical-edge endpoint-bit assignments. The realized (x,y) response must
be exactly I(d_s) x I(d_t) restricted by the single parity gamma.
The test deliberately permits arbitrary signed physical pairs; it therefore
checks the incidence calculation beyond the passive-matching subcase.
"""
from itertools import combinations
import random

SEED = 270851
CASES_PER_BUCKET = 40
rng = random.Random(SEED)


def make_case(k, pi):
    while True:
        internal = []
        if k > 1:
            # A recursive spanning tree guarantees a connected interior.
            for v in range(1, k):
                internal.append((rng.randrange(v), v))
            have = set(internal)
            for edge in combinations(range(k), 2):
                if edge not in have and rng.random() < 0.30:
                    internal.append(edge)
        deg = [0] * k
        for u, v in internal:
            deg[u] += 1
            deg[v] += 1
        s_inc, t_inc = [], []
        for v in range(k):
            need = pi ^ (deg[v] & 1)
            choices = ((0, 0), (1, 1)) if need == 0 else ((1, 0), (0, 1))
            a, b = rng.choice(choices)
            if a:
                s_inc.append(v)
            if b:
                t_inc.append(v)
        if s_inc and t_inc:
            break
    edges = [(u, v, rng.randrange(2)) for u, v in internal]
    edges += [(-1, v, rng.randrange(2)) for v in s_inc]
    edges += [(-2, v, rng.randrange(2)) for v in t_inc]
    deg = [deg[v] + int(v in s_inc) + int(v in t_inc) for v in range(k)]
    colors = [rng.randrange(2) for _ in range(k)]
    loops = [rng.randrange(3) for _ in range(k)]  # 0 none, 1 negative, 2 positive
    return edges, colors, loops, deg, len(s_inc), len(t_inc)


def check_case(k, pi, case_no):
    edges, colors, loops, deg, ds, dt = make_case(k, pi)
    E = len(edges)
    S = 0
    for _, _, sign in edges:
        S ^= sign
    C = sum(colors)
    F = sum(x == 2 for x in loops)
    p, q = ds & 1, dt & 1
    assert (p + q + pi * k) % 2 == 0
    half = (p + q + pi * k) // 2
    gamma = (E + C + S + F - half) & 1
    I_s = {(ds // 2 + j) % 4 for j in range(ds + 1)}
    I_t = {(dt // 2 + j) % 4 for j in range(dt + 1)}
    max_assignments = 1 << E
    for h in (0, 1):
        realized = set()
        for mask in range(max_assignments):
            ibits = [0] * k
            sbits = tbits = 0
            for ei, (u, v, sign) in enumerate(edges):
                bit = (mask >> ei) & 1
                bit_u, bit_v = bit, bit ^ sign
                if u == -1:
                    sbits += bit_u
                elif u == -2:
                    tbits += bit_u
                else:
                    ibits[u] += bit_u
                ibits[v] += bit_v
            if all((((deg[v] - pi) // 2 + ibits[v] + (loops[v] == 2)) & 1)
                   == (colors[v] ^ h) for v in range(k)):
                realized.add(((ds // 2 + sbits) % 4, (dt // 2 + tbits) % 4))
        required_parity = (gamma + h * k) & 1
        expected = {(x, y) for x in I_s for y in I_t
                    if ((x + y) & 1) == required_parity}
        if realized != expected:
            raise AssertionError((k, pi, case_no, h, E, ds, dt, edges,
                                  colors, loops, realized, expected))
    return 2 * max_assignments, E


def main():
    cases = assignments = max_edges = 0
    for pi in (0, 1):
        for k in range(1, 5):
            # A one-vertex interior cannot touch both poles with odd degree.
            if k == 1 and pi == 1:
                continue
            for j in range(CASES_PER_BUCKET):
                count, edge_count = check_case(k, pi, j)
                cases += 1
                assignments += count
                max_edges = max(max_edges, edge_count)
    print(f"PASS seed={SEED} cases={cases} phases={2*cases} "
          f"exhaustive_edge_assignments={assignments} max_edges={max_edges}")


if __name__ == "__main__":
    main()
