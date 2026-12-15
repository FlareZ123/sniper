#!/usr/bin/env python3
"""Agent78 replay: exact rational Dijkstra grid probe for the first orbit order beyond q+1.

This is finite evidence only. The hybrid continuous remainder is exact because
all edge lengths/costs are multiples of 1/L: Haar mean adds 1/(2L) and the
supremum adds 1/L to the maximum grid distance. The probe checks the one-missing-
residue mean correction and diameter lower bound at every parameter point.
"""
from argparse import ArgumentParser
from fractions import Fraction
from heapq import heappop, heappush
from math import gcd


def shortest(q, modulus, edges):
    infinity = 10**30
    distance = [infinity] * (q * modulus)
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
    if any(value == infinity for value in distance):
        raise AssertionError("the generated Cayley graph is not strongly connected")
    return distance


def check_missing_cell_mean_identity(q, resolution, cost_units, phase_units):
    h_units = q * cost_units
    f = shortest(1, resolution, [(0, 1, 1), (0, phase_units, h_units)])
    b1 = [h_units + f[(s - phase_units) % resolution] for s in range(resolution)]
    b2 = [2 * h_units + f[(s - 2 * phase_units) % resolution] for s in range(resolution)]
    cap = [b1[s] - f[s] for s in range(resolution)]
    assert all(value >= 0 for value in cap)
    for s in range(resolution):
        assert b2[s] - b1[s] == cap[(s - phase_units) % resolution]
    missing_cell_increase = sum(min(resolution, b2[s] - b1[s]) for s in range(resolution))
    lost_full_layer = sum(min(resolution, value) for value in cap)
    assert missing_cell_increase == lost_full_layer
    return f, cap


def scan(q, m, resolution):
    if m != q + 2 or resolution % q:
        raise ValueError("require m=q+2 and resolution divisible by q")
    modulus = m * resolution
    best_ratio = Fraction(-1)
    best_data = None
    cases = 0
    primitive_steps = [p for p in range(1, m) if gcd(p, m) == 1]
    for p in primitive_steps:
        for cost_units in range(1, modulus // q):
            cost = Fraction(cost_units, resolution)
            for phase_units in range(0, resolution, q):
                common_phase_units = phase_units // q
                f, cap = check_missing_cell_mean_identity(q, resolution, cost_units, phase_units)
                edges = [
                    (0, 1, 1),
                    (1, common_phase_units, cost_units),
                    (1, common_phase_units + p * resolution, cost_units),
                ]
                distance = shortest(q, modulus, edges)
                mean = Fraction(sum(distance), q * modulus * resolution) + Fraction(1, 2 * resolution)
                diameter = Fraction(max(distance), resolution) + Fraction(1, resolution)
                k1_units = max(f[s] + 1 + min(resolution, cap[s]) for s in range(resolution))
                r = 1 if p in (1, m - 1) else m - p
                delta_units = max(0, resolution + q * cost_units - phase_units - r * resolution)
                assert max(distance) + 1 >= q * cost_units + k1_units - min(cost_units, delta_units)
                ratio = mean / diameter
                cases += 1
                if ratio > best_ratio:
                    best_ratio = ratio
                    best_data = (p, cost, Fraction(phase_units, resolution), mean, diameter)
    target = Fraction(2, 3) - Fraction(1, 6 * q * q)
    return {
        "q": q,
        "m": m,
        "resolution": resolution,
        "cases": cases,
        "max_ratio": str(best_ratio),
        "max_decimal": float(best_ratio),
        "parameters_p_a_phi_mu_D": tuple(map(str, best_data)),
        "R_q": str(target),
        "margin": str(target - best_ratio),
    }


def main():
    parser = ArgumentParser()
    parser.add_argument("--cases", default="2:4:120,3:5:60,4:6:60,5:7:60,6:8:60,7:9:63")
    args = parser.parse_args()
    for spec in args.cases.split(","):
        q, m, resolution = map(int, spec.split(":"))
        print(scan(q, m, resolution), flush=True)


if __name__ == "__main__":
    main()
