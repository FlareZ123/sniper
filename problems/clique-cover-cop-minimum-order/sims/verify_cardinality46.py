#!/usr/bin/env python3
"""Exhaustively test the sequential-counter CNF on all small assignments."""
import contextlib
import io
import itertools
from local_sat_common38 import CNF
from mask_hitting_cardinality46 import atmost

for n in range(1, 9):
    for k in range(n + 1):
        F = CNF()
        xs = [F.var() for _ in range(n)]
        false = atmost(F, xs, k)
        for bits in itertools.product((False, True), repeat=n):
            assignment = {x: bit for x, bit in zip(xs, bits)}
            if false is not None:
                assignment[false] = False
            try:
                with contextlib.redirect_stdout(io.StringIO()):
                    F.evaluate(assignment)
                accepted = True
            except ValueError:
                accepted = False
            assert accepted == (sum(bits) <= k), (n, k, bits, accepted)
print("sequential-counter CNF exhaustive truth table: PASS (n<=8, all k)")
