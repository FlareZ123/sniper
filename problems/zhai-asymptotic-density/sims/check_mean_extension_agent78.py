#!/usr/bin/env python3
"""Exact-rational replay of the Zhai mean bound for every m <= 2q+1.

The full-grid comparator uses all k>=1 cycles. The actual graph may miss
anchors in the first extra-cycle word; the script checks that their exact
Dijkstra mean never exceeds the untruncated inverse-orbit mean formula.
It also checks the combinatorial tail-layer identity
  sum_{n<q,ell} d_{n+q}(ell)
    = sum_{j,ell} max(t_j(ell)-q,0).
This is finite evidence, not a proof of the all-real theorem.
"""
from fractions import Fraction as F
from heapq import heappop, heappush
from math import gcd


def shortest(q, modulus, edges):
    inf = 10**30
    distance = [inf] * (q * modulus)
    distance[0] = 0
    heap = [(0, 0)]
    while heap:
        cost, index = heappop(heap)
        if cost != distance[index]:
            continue
        component, position = divmod(index, modulus)
        for component_step, phase_step, weight in edges:
            target = ((component + component_step) % q) * modulus + (position + phase_step) % modulus
            candidate = cost + weight
            if candidate < distance[target]:
                distance[target] = candidate
                heappush(heap, (candidate, target))
    if any(value == inf for value in distance):
        raise AssertionError("generated Cayley graph is not strongly connected")
    return distance


def gap_moment(m, points):
    points = sorted(set(points))
    if len(points) == 1:
        gaps = [m]
    else:
        gaps = [(points[(i + 1) % len(points)] - points[i]) % m for i in range(len(points))]
    return sum(gap * (gap - 1) // 2 for gap in gaps)


def anchor_distance(m, p, k, ell):
    anchors = {(j * p) % m for j in range(k + 1)}
    return min((ell - anchor) % m for anchor in anchors)


def check(q, m, resolution, cost_units, phase_units, p):
    assert q < m <= 2 * q + 1
    assert resolution % q == 0 and phase_units % q == 0
    modulus = m * resolution
    common_phase_units = phase_units // q
    h_units = q * cost_units

    # f(s)=min_{k>=0}(kh+{s-k phi}) and b(s)=min_{k>=1}(...).
    f = shortest(1, resolution, [(0, 1, 1), (0, phase_units, h_units)])
    b = [h_units + f[(s - phase_units) % resolution] for s in range(resolution)]
    cap = [b[s] - f[s] for s in range(resolution)]
    assert all(value >= 0 for value in cap)

    edges = [
        (0, 1, 1),
        (1, common_phase_units, cost_units),
        (1, common_phase_units + p * resolution, cost_units),
    ]
    actual = shortest(q, modulus, edges)

    comparator = []
    tail_sum = 0
    for n in range(q):
        for ell in range(m):
            d = anchor_distance(m, p, n, ell)
            tail_sum += anchor_distance(m, p, n + q, ell)
            for s in range(resolution):
                comparator.append(n * cost_units + min(d * resolution + s, b[s]))

    mean_actual = F(sum(actual), q * modulus * resolution) + F(1, 2 * resolution)
    mean_comparator = F(sum(comparator), q * modulus * resolution) + F(1, 2 * resolution)

    inverse = pow(p, -1, m)
    Q = []
    tail_loss = 0
    for j in range(1, m + 1):
        points = {(i * inverse) % m for i in range(j)}
        Q.append(gap_moment(m, points))
        if j < m:
            for ell in range(m):
                arrival = min(((ell - i) * inverse) % m for i in range(j))
                tail_loss += max(0, arrival - q)
    assert tail_sum == tail_loss, (q, m, p, tail_sum, tail_loss)

    Fj = [
        F(sum(min(j * resolution, cap[s]) for s in range(resolution)), resolution * resolution)
        for j in range(1, m)
    ]
    C = sum(Fj[j - 1] * (Q[j - 1] - Q[j]) for j in range(1, m))
    mean_full = F(1, 2) + F((q - 1) * cost_units, 2 * resolution) + C / (q * m)

    loss = mean_full - mean_comparator
    correction = mean_actual - mean_comparator
    assert loss >= 0, (q, m, p, loss)
    assert correction <= loss, (q, m, p, correction, loss)
    assert mean_actual <= mean_full, (q, m, p, mean_actual, mean_full)
    return mean_actual, mean_full


def main():
    cases = 0
    for q in range(1, 5):
        resolution = 12 * q
        for m in range(2, 2 * q + 2):
            for p in range(1, m):
                if gcd(p, m) != 1:
                    continue
                costs = sorted({1, max(1, resolution // (2 * q)),
                                max(1, resolution // q), max(1, 2 * resolution // q)})
                for cost_units in costs:
                    if cost_units >= m * resolution // q:
                        continue
                    for phase_units in range(0, resolution, q):
                        check(q, m, resolution, cost_units, phase_units, p)
                        cases += 1
    print({"status": "PASS", "cases": cases, "q_range": "1..4",
           "orbit_orders": "2..2q+1", "checks": [
               "exact Dijkstra mean <= full inverse-orbit mean",
               "exact missing-cell correction <= truncated-moment loss",
               "tail-layer count identity"]})


if __name__ == "__main__":
    main()
