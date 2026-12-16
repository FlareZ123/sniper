#!/usr/bin/env python3
"""Exact polynomial-time indicated-domination strategy for projective planes.

Agent45 companion implementation, 2026-12-04. The guarantee uses Agent25's
all-subset theorem, manuscript blob 374f196036ce8f08c432b759c0f4e810978ee7bc.
It does not evaluate an exponential game table. Only one-step successor ranks
and two directly decidable structural flags are used. Standard library only.

Usage:
    python projective_rank_strategy_agent45.py --orders 3 4 --output report.json
    python projective_rank_strategy_agent45.py --input incidence.json --output report.json

An input is a square 0/1 point-by-line incidence matrix in JSON, optionally
inside an object with an ``incidence`` key. Every plane axiom is checked.
The built-in generators cover q=2,3,4,5,7; the strategy requires q>=3.
"""

from __future__ import annotations

import argparse
from fractions import Fraction
from functools import lru_cache
from hashlib import sha256
from itertools import combinations, product
import json
from pathlib import Path
import random
import time


def bits(mask: int):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def bareiss_rank(rows: list[list[int]]) -> int:
    """Rectangular exact rank by fraction-free elimination and row pivoting.

    Skipped zero columns do not change the pivot-row count or previous pivot.
    Every Bareiss division is checked, so an arithmetic/implementation failure
    cannot silently turn into a modular or floating-point rank claim.
    """
    if not rows or not rows[0]:
        return 0
    a = [row[:] for row in rows]
    nr, nc = len(a), len(a[0])
    assert all(len(row) == nc for row in a)
    k, previous = 0, 1
    for col in range(nc):
        pivot_row = next((i for i in range(k, nr) if a[i][col]), None)
        if pivot_row is None:
            continue
        a[k], a[pivot_row] = a[pivot_row], a[k]
        pivot = a[k][col]
        for i in range(k + 1, nr):
            entry = a[i][col]
            for j in range(col + 1, nc):
                numerator = pivot * a[i][j] - entry * a[k][j]
                quotient, remainder = divmod(numerator, previous)
                assert remainder == 0, (k, col, previous, numerator)
                a[i][j] = quotient
            a[i][col] = 0
        previous = pivot
        k += 1
        if k == nr:
            break
    return k


def fraction_rank(rows: list[list[int]]) -> int:
    """Independent rational Gauss-Jordan reference used on bounded checks."""
    if not rows or not rows[0]:
        return 0
    a = [[Fraction(x) for x in row] for row in rows]
    nr, nc = len(a), len(a[0])
    r = 0
    for col in range(nc):
        p = next((i for i in range(r, nr) if a[i][col]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        scale = a[r][col]
        a[r] = [x / scale for x in a[r]]
        for i in range(nr):
            if i != r and a[i][col]:
                scale = a[i][col]
                a[i] = [x - scale * y for x, y in zip(a[i], a[r])]
        r += 1
        if r == nr:
            break
    return r


def generated_incidence(q: int) -> list[list[int]]:
    if q not in (2, 3, 4, 5, 7):
        raise ValueError("Built-in generator supports q=2,3,4,5,7; supply other planes as JSON")

    def add(a, b):
        return a ^ b if q == 4 else (a + b) % q

    def mul(a, b):
        if q != 4:
            return a * b % q
        out = 0
        while b:
            if b & 1:
                out ^= a
            b >>= 1
            a <<= 1
            if a & 4:
                a ^= 7  # x^2+x+1
        return out

    inverse = {a: next(b for b in range(1, q) if mul(a, b) == 1) for a in range(1, q)}
    normalized = set()
    for vector in product(range(q), repeat=3):
        if any(vector):
            factor = inverse[next(x for x in vector if x)]
            normalized.add(tuple(mul(x, factor) for x in vector))
    vectors = sorted(normalized)

    def orthogonal(a, b):
        value = 0
        for x, y in zip(a, b):
            value = add(value, mul(x, y))
        return int(value == 0)

    return [[orthogonal(point, line) for line in vectors] for point in vectors]


class PlaneStrategy:
    def __init__(self, incidence: list[list[int]]):
        self.incidence = incidence
        self.v = len(incidence)
        v = self.v
        assert v and all(len(row) == v for row in incidence)
        assert all(x in (0, 1) for row in incidence for x in row)
        self.q = sum(incidence[0]) - 1
        q = self.q
        assert q >= 3, "The all-subset strategy theorem requires q>=3"
        assert v == q * q + q + 1
        assert all(sum(row) == q + 1 for row in incidence)
        assert all(sum(incidence[p][l] for p in range(v)) == q + 1 for l in range(v))
        for p, r in combinations(range(v), 2):
            assert sum(incidence[p][l] * incidence[r][l] for l in range(v)) == 1
        for l, m in combinations(range(v), 2):
            assert sum(incidence[p][l] * incidence[p][m] for p in range(v)) == 1
        self.n = 2 * v
        self.point_mask = (1 << v) - 1
        self.full = (1 << self.n) - 1
        self.closed = []
        for p in range(v):
            self.closed.append((1 << p) | sum(1 << (v + l) for l in range(v) if incidence[p][l]))
        for l in range(v):
            self.closed.append((1 << (v + l)) | sum(1 << p for p in range(v) if incidence[p][l]))
        self.minimum_circuits = set()
        for a, b in combinations(range(v), 2):
            # Two-line and two-point difference supports, respectively.
            self.minimum_circuits.add((self.closed[v + a] ^ self.closed[v + b]))
            self.minimum_circuits.add((self.closed[a] ^ self.closed[b]))
        assert len(self.minimum_circuits) == v * (v - 1)
        assert all(mask.bit_count() == 2 * q + 2 for mask in self.minimum_circuits)
        self.rank_evaluations = 0
        self.rank_reference_checks = 0
        self.state_checks = 0
        self.transition_checks = 0
        self.rank = lru_cache(maxsize=200_000)(self._rank)
        self.singleton = lru_cache(maxsize=200_000)(self._singleton)
        self.bound = lru_cache(maxsize=200_000)(self._bound)

    def reduced_matrix(self, state: int) -> tuple[int, list[list[int]]]:
        point_part = state & self.point_mask
        lines = list(bits(state >> self.v))
        outside = list(bits(self.point_mask ^ point_part))
        # Point columns are a subset of the coordinate basis. Quotient them
        # out, then retain the outside point rows and the final all-ones row.
        matrix = [[self.incidence[p][l] for l in lines] for p in outside]
        matrix.append([1] * len(lines))
        return point_part.bit_count(), matrix

    def full_matrix(self, state: int) -> list[list[int]]:
        vertices = list(bits(state))
        return [
            [int(x == p) if x < self.v else self.incidence[p][x - self.v] for x in vertices]
            for p in range(self.v)
        ] + [[int(x >= self.v) for x in vertices]]

    def _rank(self, state: int) -> int:
        assert 0 <= state <= self.full
        self.rank_evaluations += 1
        point_rank, reduced = self.reduced_matrix(state)
        return point_rank + bareiss_rank(reduced)

    def _singleton(self, state: int) -> bool:
        covered = 0
        for neighborhood in self.closed:
            hit = state & neighborhood
            if hit and hit & (hit - 1) == 0:
                covered |= hit
        return covered == state

    def _bound(self, state: int) -> int:
        if not state:
            return 0
        rank = self.rank(state)
        independent = rank == state.bit_count()
        if (independent and self.singleton(state)) or state in self.minimum_circuits:
            return rank
        return rank - 1

    def inspect(self, state: int, check_exception=False) -> dict:
        assert state
        rank = self.rank(state)
        defect = state.bit_count() - rank
        bound = self.bound(state)
        assert not self.singleton(state) or defect == 0
        if state in self.minimum_circuits:
            assert defect == 1 and rank == 2 * self.q + 1
        replies = {}
        exceptions = []
        for j, neighborhood in enumerate(self.closed):
            removed = state & neighborhood
            if not removed:
                continue
            next_state = state & ~neighborhood
            next_rank = self.rank(next_state)
            assert next_rank <= rank - 1
            next_bound = self.bound(next_state)
            replies[j] = (next_state, next_rank, next_bound)
            self.transition_checks += 1
            if defect >= 2 and next_rank == rank - 1 and self.singleton(next_state):
                exceptions.append(j)
        worst = {
            i: 1 + max(replies[j][2] for j in bits(self.closed[i]))
            for i in bits(state)
        }
        optimum = min(worst.values())
        assert optimum <= bound, (self.q, hex(state), rank, defect, bound, optimum)
        choices = [i for i, value in worst.items() if value == optimum]
        if check_exception and defect >= 2:
            assert len(exceptions) <= 1
            if exceptions:
                exception = exceptions[0]
                assert not state & (1 << exception)
                assert 2 <= defect <= self.q
                support = sum(1 << i for i in bits(state) if self.rank(state ^ (1 << i)) == rank)
                if exception < self.v:
                    carrier_part = support >> self.v
                    other_part = support & self.point_mask
                    assert carrier_part.bit_count() == defect + 1
                    assert other_part.bit_count() == self.q * (defect + 1)
                else:
                    carrier_part = support & self.point_mask
                    other_part = support >> self.v
                    assert carrier_part.bit_count() == defect + 1
                    assert other_part.bit_count() == self.q * (defect + 1)
                assert (support & self.closed[exception]).bit_count() == defect + 1
        self.state_checks += 1
        return {"rank": rank, "defect": defect, "bound": bound,
                "worst_bound": optimum, "choices": choices,
                "replies": replies, "exceptions": exceptions}

    def play(self, seed: int, policy="worst-bound") -> dict:
        rng = random.Random(seed)
        state = self.full
        trace = []
        initial_bound = self.bound(state)
        assert initial_bound == self.v
        while state:
            analysis = self.inspect(state, check_exception=True)
            indication = rng.choice(analysis["choices"])
            legal = list(bits(self.closed[indication]))
            if policy == "point-only":
                legal = [j for j in legal if j < self.v]
                assert legal
            target = max(analysis["replies"][j][2] for j in legal)
            reply = rng.choice([j for j in legal if analysis["replies"][j][2] == target])
            next_state, next_rank, next_bound = analysis["replies"][reply]
            assert 1 + next_bound <= analysis["bound"]
            trace.append({
                "state": hex(state), "rank": analysis["rank"],
                "defect": analysis["defect"], "bound": analysis["bound"],
                "indication": indication, "reply": reply,
                "worst_legal_continuation_bound": max(analysis["replies"][j][2] for j in bits(self.closed[indication])),
                "next_state": hex(next_state), "next_rank": next_rank,
                "next_bound": next_bound,
            })
            state = next_state
            assert len(trace) + self.bound(state) <= initial_bound
        assert len(trace) <= self.v
        if policy == "point-only":
            assert len(trace) == self.v
        return {"seed": seed, "policy": policy, "moves": len(trace), "trace": trace}

    def validate(self, seed=45, random_states=40, game_seeds=(0, 1, 2)) -> dict:
        started = time.monotonic()
        rng = random.Random(seed)
        assert self.rank(self.full) == self.v + 1
        assert self.singleton(0) and self.bound(0) == 0
        assert self.rank(self.point_mask) == self.v
        assert self.rank(self.full ^ self.point_mask) == self.v
        for circuit in self.minimum_circuits:
            assert self.rank(circuit) == 2 * self.q + 1
        # Independent dense Fraction checks use the unreduced representation,
        # thereby testing both the point-column quotient and Bareiss arithmetic.
        reference_masks = [0, self.full, self.point_mask, self.full ^ self.point_mask]
        reference_masks += [rng.getrandbits(self.n) for _ in range(20)]
        for mask in reference_masks:
            assert self.rank(mask) == fraction_rank(self.full_matrix(mask))
            self.rank_reference_checks += 1

        targeted = []
        # A canonical carrier of each type, every subset of >=3 neighbors.
        # These deliberately realize the unique exceptional transition.
        for carrier in (0, self.v):
            neighbors = [i for i in bits(self.closed[carrier]) if i != carrier]
            for k in range(3, self.q + 2):
                for chosen in combinations(neighbors, k):
                    state = 0
                    for x in chosen:
                        state |= self.closed[x] & ~(1 << carrier)
                    result = self.inspect(state, check_exception=True)
                    assert result["defect"] == k - 1
                    assert result["exceptions"] == [carrier]
                    targeted.append({"carrier": carrier, "k": k, "state": hex(state),
                                     "rank": result["rank"], "exception": carrier})

        # Vary density and type balance; these are finite diagnostics only.
        random_state_records = []
        for index in range(random_states):
            probability = (1 + index % 9) / 10
            state = sum(1 << i for i in range(self.n) if rng.random() < probability)
            if not state:
                state = 1 << rng.randrange(self.n)
            result = self.inspect(state, check_exception=True)
            random_state_records.append({"state": hex(state), "rank": result["rank"],
                                         "defect": result["defect"], "bound": result["bound"],
                                         "worst_bound": result["worst_bound"],
                                         "exceptions": result["exceptions"]})
        games = [self.play(s) for s in game_seeds]
        games.append(self.play(seed, "point-only"))
        encoded = json.dumps(self.incidence, separators=(",", ":")).encode()
        return {
            "q": self.q, "v": self.v, "vertices": self.n,
            "incidence_sha256": sha256(encoded).hexdigest(),
            "incidence": self.incidence,
            "minimum_circuits_checked": len(self.minimum_circuits),
            "independent_fraction_reference_checks": self.rank_reference_checks,
            "partial_pencil_states": targeted,
            "random_states": random_state_records,
            "games": games,
            "rank_evaluations": self.rank_evaluations,
            "rank_cache": self.rank.cache_info()._asdict(),
            "states_checked": self.state_checks,
            "reply_transitions_checked": self.transition_checks,
            "seconds": time.monotonic() - started,
            "status": "PASS",
        }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--orders", nargs="+", type=int, default=[3, 4])
    parser.add_argument("--input", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--random-states", type=int, default=40)
    args = parser.parse_args()
    if args.input:
        value = json.loads(args.input.read_text())
        matrices = [value["incidence"] if isinstance(value, dict) else value]
    else:
        matrices = [generated_incidence(q) for q in args.orders]
    report = {
        "author_identity": "Agent45",
        "theorem_dependency_blob": "374f196036ce8f08c432b759c0f4e810978ee7bc",
        "scope": "Exact local strategy diagnostics; not an exhaustive game census or independent theorem proof",
        "planes": [],
    }
    for matrix in matrices:
        result = PlaneStrategy(matrix).validate(random_states=args.random_states)
        report["planes"].append(result)
        print(json.dumps({key: result[key] for key in (
            "q", "v", "minimum_circuits_checked", "independent_fraction_reference_checks",
            "states_checked", "reply_transitions_checked", "rank_evaluations", "seconds", "status"
        )}), flush=True)
        print("game lengths:", [game["moves"] for game in result["games"]], flush=True)
        args.output.write_text(json.dumps(report, indent=2) + "\n")


if __name__ == "__main__":
    main()
