#!/usr/bin/env python3
"""Exact finite diagnostics for short-cycle factor-four (not the proof).
Requires NetworkX >=3.2; all charges in integer sixths.
"""
from collections import Counter
from itertools import product
import networkx as nx

PAY = {'X': 2, 'H': 0, 'S': 0, '2': 12, '1': 6, 'T': 9,
       'F': 2, 'Z': 0, 'V': 12}
B = set('21TFZV')

def face_checks():
    count = Counter()
    for ell in (3, 4, 5, 6):
        for w in product(PAY, repeat=ell):
            if any(w[i] in B and w[(i+1) % ell] in B for i in range(ell)):
                continue
            boundary = 'S' in w
            if boundary and all(v == 'S' for v in w):
                continue
            cross = sum((w[i] == 'S') != (w[(i+1) % ell] == 'S')
                        for i in range(ell))
            # Exceptional degree-three other corner has a boundary endpoint.
            if any(v == 'V' and w[i-1] != 'S' and w[(i+1) % ell] != 'S'
                   for i, v in enumerate(w)):
                continue
            if ell == 3:
                if w.count('S') != 2 or '2' in w or 'V' in w:
                    continue
                cost = sum(6 if v == 'T' else PAY[v] for v in w)
                assert cost <= 3 * cross, (w, cost, cross)
                count['virtual_triangle'] += 1
                continue
            if ell == 4 and not any(w[i] == w[(i+1) % ell] == 'S'
                                    for i in range(ell)):
                continue
            if not boundary and ell in (5, 6):
                if any(w[i] == 'X' and w[i-1] == w[(i+1) % ell] == '2'
                       for i in range(ell)):
                    continue
            cost = sum(PAY[v] for v in w)
            supply = 12 * ell - 36
            if boundary:
                assert cost < supply + 3 * cross, (w, cost, supply, cross)
                count['boundary_short_face'] += 1
                continue
            if ell == 5:
                a = w.count('2') == 2
                c = w.count('2') == 1 and w.count('T') == 1
                assert cost <= supply + (4 if a else 3 if c else 0), (w, cost)
                count['real_pentagon'] += 1
                if cost > supply:
                    count['pentagon_positive_deficit'] += 1
                continue
            assert ell == 6
            h = w.count('2') == 2 and w.count('T') == 1
            assert cost <= supply + (1 if h else 0), (w, cost)
            if h:
                i = w.index('T')
                if w[i-1] != 'X' or w[(i+1) % ell] != 'X':
                    assert cost <= supply, (w, cost)
                    count['hexagon_no_pentagon_witness'] += 1
            else:
                assert cost <= supply
            count['real_hexagon'] += 1
            if cost > supply:
                count['hexagon_positive_deficit'] += 1
    assert 12*8-36 >= 7*8
    assert 12*7-36 >= 3*12+4*2
    return count

def atlas_checks():
    count = Counter()
    for g in nx.graph_atlas_g():
        n = len(g)
        if not n or not nx.check_planarity(g)[0]:
            continue
        closed = [(1 << v) | sum(1 << u for u in g[v]) for v in range(n)]
        conf = [sum(1 << w for w in range(n) if closed[v] & closed[w])
                for v in range(n)]
        N = 1 << n
        gam = [0] + [n+1] * (N-1)
        rho = [0] * N
        for x in range(1, N):
            v = (x & -x).bit_length() - 1
            gam[x] = 1 + min(gam[x & ~c] for c in closed if c & (1 << v))
            rho[x] = max(rho[x & ~(1 << v)], 1 + rho[x & ~conf[v]])
        cycles = {4: [], 5: []}
        for c in nx.simple_cycles(g, length_bound=5):
            if len(c) in cycles:
                cycles[len(c)].append([(1 << c[i-1]) | (1 << c[i])
                                       for i in range(len(c))])
        for x in range(1, N):
            if any(all(x & e for e in cy) for cy in cycles[4]):
                continue
            count['C4_free_markings'] += 1
            if any(all(x & e for e in cy) for cy in cycles[5]):
                continue
            assert gam[x] <= 4*rho[x]-2, (g.edges(), x, gam[x], rho[x])
            count['C4_C5_free_markings'] += 1
            if rho[x] == 1:
                assert gam[x] <= 2
                count['packing_one'] += 1
            if any(x & (1 << u) and x & (1 << v) for u, v in g.edges()):
                count['with_target_edge'] += 1
    return count

if __name__ == '__main__':
    print('face model:', dict(face_checks()))
    print('planar atlas:', dict(atlas_checks()))
