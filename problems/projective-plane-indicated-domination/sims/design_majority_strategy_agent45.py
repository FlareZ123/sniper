#!/usr/bin/env python3
"""Exact online indicated-domination policy for arbitrary symmetric designs.

Agent45 implementation of Agent48's majority-support policy (exact source
3eb627ff7d0ffd165eb9a6edb94eb94576669d15), using the Agent17 design theorem
e15b54835a129fbc8571e7891359a234dc00b4c9 and Agent25 plane theorem
374f196036ce8f08c432b759c0f4e810978ee7bc. Standard library only.

The selector does ONE current-state Fraction RREF, never successor ranking.
Diagnostic functions below separately rank successor states to challenge the
policy. Input: square 0/1 point-by-block matrix, or {"incidence": matrix}.
Run --input design.json --output report.json, or --diagnostics --output report.json.
Vertices 0..v-1 are points and v..2v-1 are blocks. A reply is legal exactly
when it lies in the closed neighborhood of the current indication.
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from fractions import Fraction
from hashlib import sha256
from itertools import combinations, product
import json
from pathlib import Path
import random
import time


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b


@dataclass(frozen=True)
class Analysis:
    rank: int
    defect: int
    support: int


class Design:
    """Validated arbitrary nontrivial symmetric 2-(v,k,lambda) design."""

    def __init__(self, incidence):
        a = incidence
        if not isinstance(a, list) or len(a) < 3:
            raise ValueError("Expected a square 0/1 matrix of order at least 3")
        v = len(a)
        if any(not isinstance(row, list) or len(row) != v for row in a):
            raise ValueError("Incidence matrix must be square")
        if any(type(x) not in (int, bool) or x not in (0, 1) for row in a for x in row):
            raise ValueError("Incidence entries must be exactly 0 or 1")
        k = sum(a[0])
        if not 1 < k < v:
            raise ValueError("The design must be nontrivial: 1 < k < v")
        if any(sum(row) != k for row in a) or any(sum(a[p][l] for p in range(v)) != k for l in range(v)):
            raise ValueError("Every point and block must have the same degree")
        lam = sum(a[0][l] * a[1][l] for l in range(v))
        if not 0 < lam < k or k * (k - 1) != lam * (v - 1):
            raise ValueError("Invalid symmetric-design parameters")
        for i, j in combinations(range(v), 2):
            if sum(a[i][l] * a[j][l] for l in range(v)) != lam:
                raise ValueError("Point-pair incidence count is not constant")
            if sum(a[p][i] * a[p][j] for p in range(v)) != lam:
                raise ValueError("Block-pair intersection count is not constant")
        if (v, k, lam) == (7, 3, 1):
            raise ValueError("Fano is the explicit exception to this policy's v-turn guarantee")
        self.a = [[int(x) for x in row] for row in a]
        self.v, self.k, self.lam, self.s = v, k, lam, k - lam
        self.n, self.point_mask, self.full = 2 * v, (1 << v) - 1, (1 << (2 * v)) - 1
        self.dense = lam >= self.s
        self.plane = lam == 1 and not self.dense
        self.closed = []
        for p in range(v):
            self.closed.append((1 << p) | sum(1 << (v + l) for l in range(v) if a[p][l]))
        for l in range(v):
            self.closed.append((1 << (v + l)) | sum(1 << p for p in range(v) if a[p][l]))
        self.rref_calls = 0

    def matrix(self, state):
        vertices = list(bits(state))
        return [[int(x == p) if x < self.v else self.a[p][x - self.v] for x in vertices]
                for p in range(self.v)] + [[int(x >= self.v) for x in vertices]]

    def analyze(self, state):
        """Rank and full relation-support union from one exact RREF.

        Each free coordinate occurs in its canonical nullspace basis vector.
        A pivot coordinate occurs iff its RREF row has a nonzero free entry.
        No column-deletion ranks or all-successor ranks are used here.
        """
        if type(state) is not int or not 0 <= state <= self.full:
            raise ValueError("State must be a vertex-subset bit mask")
        self.rref_calls += 1
        vertices = list(bits(state))
        a = [[Fraction(x) for x in row] for row in self.matrix(state)]
        nc, nr, pivots = len(vertices), self.v + 1, []
        rank = 0
        for col in range(nc):
            p = next((i for i in range(rank, nr) if a[i][col]), None)
            if p is None:
                continue
            a[rank], a[p] = a[p], a[rank]
            z = a[rank][col]
            a[rank] = [x / z for x in a[rank]]
            for i in range(nr):
                if i != rank and a[i][col]:
                    z = a[i][col]
                    a[i] = [x - z * y for x, y in zip(a[i], a[rank])]
            pivots.append(col)
            rank += 1
            if rank == nr:
                break
        free = [j for j in range(nc) if j not in set(pivots)]
        support = sum(1 << vertices[j] for j in free)
        for row, p in enumerate(pivots):
            if any(a[row][j] for j in free):
                support |= 1 << vertices[p]
        return Analysis(rank, nc - rank, support)

    def singleton_covered(self, state):
        covered = 0
        for closed in self.closed:
            hit = state & closed
            if hit and hit & (hit - 1) == 0:
                covered |= hit
        return covered

    def saving_possible(self, state, info):
        if not state:
            return False
        if info.defect == 0:
            return self.singleton_covered(state) != state
        return not (self.plane and info.defect == 1 and info.support == state
                    and state.bit_count() == 2 * self.k)

    def certified_bound(self, state, info=None):
        """Diagnostic/initial-state bound; dense proof is a full-game theorem."""
        if self.dense:
            raise ValueError("The dense policy is certified from the full state")
        info = info or self.analyze(state)
        return info.rank - int(self.saving_possible(state, info))

    def saving_indication(self, state, info):
        """Current-state selector. Returns (vertex, explicit branch label)."""
        if not state or not self.saving_possible(state, info):
            raise ValueError("No one-rank saving is certified for this state")
        if info.defect == 0:
            eligible = state & ~self.singleton_covered(state)
            return next(bits(eligible)), "independent-no-singleton"
        if not self.plane or info.defect >= 2:
            points = info.support & self.point_mask
            blocks = info.support & ~self.point_mask
            side = points if points.bit_count() >= blocks.bit_count() else blocks
            return next(bits(side)), "majority-support"
        support = info.support
        if support.bit_count() != 2 * self.k:
            return next(bits(support)), "plane-defect-one-nonminimum"
        sides = [support & self.point_mask, support & ~self.point_mask]
        defining = next(side for side in sides if side.bit_count() == 2)
        a, b = list(bits(defining))
        center_mask = self.closed[a] & self.closed[b]
        if center_mask.bit_count() != 1:
            raise AssertionError("Minimum plane circuit has no unique center")
        center = next(bits(center_mask))
        if state & center_mask:
            return a, "plane-minimum-center-present"
        type_mask = self.point_mask if a < self.v else self.full ^ self.point_mask
        extra = state & type_mask & ~support
        off_center = [j for j in bits(extra) if not self.closed[j] & center_mask]
        if off_center:
            chosen = self.closed[off_center[0]] & self.closed[a]
            assert chosen.bit_count() == 1 and chosen & support
            return next(bits(chosen)), "plane-minimum-extra-off-center"
        if extra:
            return a, "plane-minimum-extra-through-center"
        private = self.closed[a] & support & ~defining
        return next(bits(private)), "plane-minimum-extra-private-type"


class OnlinePolicy:
    """Stateful online controller. Call choose(), then respond(actual_reply).

    The adversary may choose any legal response, even an already dominated
    vertex. No stochastic or geometric-coordinate assumptions are made.
    Dense designs require the full starting state. Sparse/plane designs accept
    arbitrary states and initially target their exact certified rank bound.
    """

    def __init__(self, design, state=None):
        self.d = design
        self.state = design.full if state is None else state
        if type(self.state) is not int or not 0 <= self.state <= design.full:
            raise ValueError("Invalid state")
        self.moves, self.indication, self.reason = 0, None, None
        self.phase, self.first_type = "first", None
        self.rref_calls = 0
        if design.dense:
            if self.state != design.full:
                raise ValueError("Dense incidence-only strategy starts from the full state")
            self.info, self.saving, self.budget = None, False, design.v
        else:
            self.info = design.analyze(self.state)
            self.rref_calls += 1
            self.saving = design.saving_possible(self.state, self.info)
            self.budget = self.info.rank - int(self.saving)

    def choose(self):
        if not self.state:
            return None
        if self.indication is not None:
            return self.indication
        d = self.d
        if not d.dense:
            if self.saving:
                i, reason = d.saving_indication(self.state, self.info)
            else:
                i, reason = next(bits(self.state)), "rank-saving-complete-arbitrary"
        else:
            first_mask = d.point_mask if self.first_type == 0 else d.full ^ d.point_mask
            opposite = self.state & ~first_mask
            if self.phase in ("after-first", "sweep") and opposite:
                i, reason = next(bits(opposite)), "dense-opposite-sweep"
            elif self.phase == "third":
                i, reason = next(bits(self.state & first_mask)), "dense-third-first-type"
            else:
                i, reason = next(bits(self.state)), "dense-cardinality-finish"
        assert self.state & (1 << i)
        self.indication, self.reason = i, reason
        return i

    def respond(self, reply):
        if self.indication is None:
            raise ValueError("Call choose() before respond()")
        d = self.d
        if type(reply) is not int or not 0 <= reply < d.n or not d.closed[self.indication] & (1 << reply):
            raise ValueError("Reply is not in the indication's closed neighborhood")
        old, old_info = self.state, self.info
        self.state &= ~d.closed[reply]
        assert self.state != old
        self.moves += 1
        record = {"state": hex(old), "indication": self.indication, "branch": self.reason,
                  "reply": reply, "next_state": hex(self.state), "saving_before": self.saving}
        if d.dense:
            typ = int(reply >= d.v)
            if self.phase == "first":
                self.first_type, self.phase = typ, "after-first"
            elif self.phase == "after-first":
                self.phase = "sweep" if typ == self.first_type else "third"
            elif self.phase == "sweep" and typ != self.first_type:
                self.phase = "finish"
            elif self.phase == "third":
                self.phase = "finish"
        elif self.saving:
            self.info = d.analyze(self.state)
            self.rref_calls += 1
            drop = old_info.rank - self.info.rank
            assert drop >= 1
            record.update(rank=old_info.rank, next_rank=self.info.rank, rank_drop=drop)
            if drop >= 2:
                self.saving = False
            else:
                assert d.saving_possible(self.state, self.info), "Policy reached a nonsaving tight residual"
            assert self.moves + self.info.rank - int(self.saving) <= self.budget
        record["saving_after"] = self.saving
        self.indication = None
        if not self.state:
            assert self.moves <= self.budget
        return record


def generated_plane(q):
    if q not in (2, 3, 4, 5, 7):
        raise ValueError("Built-in plane generator supports q=2,3,4,5,7")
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
                a ^= 7
        return out
    inverse = {a: next(b for b in range(1, q) if mul(a, b) == 1) for a in range(1, q)}
    vectors = set()
    for a in product(range(q), repeat=3):
        if any(a):
            inv = inverse[next(x for x in a if x)]
            vectors.add(tuple(mul(x, inv) for x in a))
    vectors = sorted(vectors)
    def dot(a, b):
        out = 0
        for x, y in zip(a, b):
            out = add(out, mul(x, y))
        return out
    return [[int(dot(p, l) == 0) for l in vectors] for p in vectors]


def examples():
    paley = [[int((p - l) % 11 in {1, 3, 4, 5, 9}) for l in range(11)] for p in range(11)]
    def quad(z):
        return ((z & 1) * ((z >> 1) & 1) + ((z >> 2) & 1) * ((z >> 3) & 1)) % 2
    menon = [[quad(p ^ l) for l in range(16)] for p in range(16)]
    pg = [[int((p & l).bit_count() % 2 == 0) for l in range(1, 16)] for p in range(1, 16)]
    out = [("plane-q3", generated_plane(3)), ("plane-q4", generated_plane(4)),
           ("Paley-11-5-2", paley), ("Menon-16-6-2", menon), ("PG-15-7-3", pg)]
    out += [("complement-" + name, [[1 - x for x in row] for row in a])
            for name, a in out[2:]]
    out += [("crown-8", [[int(p != l) for l in range(8)] for p in range(8)]),
            ("six-cycle", [[int(p != l) for l in range(3)] for p in range(3)])]
    return out


def plane_targets(d):
    """Four defect-one geometric cases, their duals, and two pencil traps."""
    targets = []
    for offset in (0, d.v):
        a, b = offset, offset + 1
        circuit = d.closed[a] ^ d.closed[b]
        center_mask = d.closed[a] & d.closed[b]
        center = next(bits(center_mask))
        same_side = range(offset, offset + d.v)
        off = next(j for j in same_side if j not in (a, b) and not d.closed[j] & center_mask)
        through = next(j for j in same_side if j not in (a, b) and d.closed[j] & center_mask)
        other_side = range(d.v, d.n) if offset == 0 else range(d.v)
        outside = next(j for j in other_side if not (d.closed[a] | d.closed[b]) & (1 << j))
        for label, extra in (("center-present", center), ("extra-off-center", off),
                             ("extra-through-center", through), ("extra-private-type", outside)):
            targets.append(("dual-" * (offset == 0) + label, circuit | (1 << extra), "plane-minimum-" + label))
        targets.append(("minimum-circuit-" + str(offset), circuit, None))
        chosen = list(bits(d.closed[center] & ~(1 << center)))[:3]
        pencil = 0
        for j in chosen:
            pencil |= d.closed[j] & ~(1 << center)
        targets.append(("pencil-defect-two-" + str(offset), pencil, "majority-support"))
    # A quadrangle of four blocks with relation coefficients +1,+1,-1,-1.
    lines = next(c for c in combinations(range(d.v), 4)
                 if all(sum(d.a[p][l] for l in c) <= 2 for p in range(d.v)))
    state = sum(1 << (d.v + l) for l in lines)
    state |= sum(1 << p for p in range(d.v)
                 if d.a[p][lines[0]] + d.a[p][lines[1]] != d.a[p][lines[2]] + d.a[p][lines[3]])
    targets.append(("four-line-signed-relation", state, "plane-defect-one-nonminimum"))
    return targets


def check_selected_transition(d, label, state, expected=None):
    """Bounded diagnostic; the tested selector never sees these successors."""
    info = d.analyze(state)
    possible = d.saving_possible(state, info)
    if possible:
        indication, branch = d.saving_indication(state, info)
    else:
        indication, branch = next(bits(state)), "nonsaving-rank-bound"
    if expected is not None:
        assert branch == expected, (label, branch, expected)
    bound = d.certified_bound(state, info)
    successors = []
    for reply in bits(d.closed[indication]):
        nxt = state & ~d.closed[reply]
        nxt_info = d.analyze(nxt)
        b = d.certified_bound(nxt, nxt_info)
        assert info.rank - nxt_info.rank >= 1
        assert 1 + b <= bound, (label, indication, reply, bound, b)
        successors.append({"reply": reply, "rank_drop": info.rank - nxt_info.rank,
                           "next_bound": b, "next_defect": nxt_info.defect})
    return {"label": label, "state": hex(state), "rank": info.rank, "defect": info.defect,
            "support": hex(info.support), "branch": branch, "indication": indication,
            "bound": bound, "successors": successors}


def play(d, mode, seed=45, first_type=0, second_same=True, switch_at=None):
    rng, policy, trace = random.Random(seed), OnlinePolicy(d), []
    while policy.state:
        i = policy.choose()
        legal = list(bits(d.closed[i]))
        if d.dense:
            if policy.moves == 0:
                legal = [j for j in legal if int(j >= d.v) == first_type]
            elif policy.moves == 1:
                target = first_type if second_same else 1 - first_type
                legal = [j for j in legal if int(j >= d.v) == target]
            elif policy.phase == "sweep":
                target = 1 - first_type if switch_at == policy.moves else first_type
                subset = [j for j in legal if int(j >= d.v) == target]
                if subset:
                    legal = subset
            score = lambda j: (policy.state & ~d.closed[j]).bit_count()
        elif mode == "point-only":
            legal = [j for j in legal if j < d.v]
            score = lambda j: (policy.state & ~d.closed[j]).bit_count()
        else:
            # Adversarial test harness only: the online selector has already
            # committed its indication without any of these successor ranks.
            score = lambda j: d.certified_bound(policy.state & ~d.closed[j])
        scored = [(score(j), j) for j in legal]
        worst = max(x for x, j in scored)
        reply = rng.choice([j for x, j in scored if x == worst])
        trace.append(policy.respond(reply))
    assert policy.moves <= d.v
    if mode == "point-only":
        assert policy.moves == d.v
    return {"mode": mode, "first_type": first_type, "second_same": second_same,
            "switch_at": switch_at, "moves": policy.moves,
            "policy_rref_calls": policy.rref_calls, "trace": trace}


def diagnose(name, matrix):
    started = time.monotonic()
    d = Design(matrix)
    targets = []
    if not d.dense:
        raw = [("full-state", d.full, "majority-support"),
               ("independent-point-star", d.closed[0], "independent-no-singleton"),
               ("independent-block-star", d.closed[d.v], "independent-no-singleton")]
        if d.plane:
            raw += plane_targets(d)
        else:
            raw += [("two-block-relation", d.closed[d.v] ^ d.closed[d.v + 1], "majority-support"),
                    ("two-point-relation", d.closed[0] ^ d.closed[1], "majority-support")]
        targets = [check_selected_transition(d, *target) for target in raw]
        games = [play(d, "worst-certified", seed=45), play(d, "point-only", seed=46)]
    else:
        games = [play(d, "dense-branch", first_type=side, second_same=same, switch_at=switch)
                 for side in (0, 1) for same, switch in ((False, None), (True, 2), (True, None))]
    encoded = json.dumps(matrix, separators=(",", ":")).encode()
    return {"name": name, "parameters": {"v": d.v, "k": d.k, "lambda": d.lam},
            "branch": "dense-incidence" if d.dense else "plane" if d.plane else "sparse-majority",
            "incidence": matrix, "incidence_sha256": sha256(encoded).hexdigest(),
            "targets": targets, "games": games, "all_rref_calls_including_diagnostics": d.rref_calls,
            "seconds": time.monotonic() - started, "status": "PASS"}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path)
    parser.add_argument("--diagnostics", action="store_true")
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    if args.input:
        value = json.loads(args.input.read_text())
        matrices = [(args.input.stem, value["incidence"] if isinstance(value, dict) else value)]
    elif args.diagnostics:
        matrices = examples()
    else:
        parser.error("Specify --input or --diagnostics")
    report = {"scope": "Bounded diagnostics of a new online policy, not a game census or a theorem proof",
              "author_identity": "Agent45", "policy_source_blob": "3eb627ff7d0ffd165eb9a6edb94eb94576669d15",
              "design_theorem_blob": "e15b54835a129fbc8571e7891359a234dc00b4c9",
              "plane_theorem_blob": "374f196036ce8f08c432b759c0f4e810978ee7bc", "designs": []}
    for name, matrix in matrices:
        result = diagnose(name, matrix)
        report["designs"].append(result)
        args.output.write_text(json.dumps(report, indent=2) + "\n")
        print(json.dumps({"name": name, "parameters": result["parameters"], "targets": len(result["targets"]),
                          "game_lengths": [g["moves"] for g in result["games"]],
                          "seconds": result["seconds"], "status": result["status"]}), flush=True)


if __name__ == "__main__":
    main()
