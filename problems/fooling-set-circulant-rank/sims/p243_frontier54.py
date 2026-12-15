#!/usr/bin/env python3
"""Reproduce the exact X=256, P=243, q=257 strict-support frontier.

This is a finite diagnostic, not by itself a proof of the unrestricted lower
bound: the JSON retains every support surviving the inherited A49/A62 tests
and Agent 38's one-functional predicate. Source pins are in the workflow.
"""
import json
import sys
from dyadic8_frontier38 import solve

def phi_prime_power(p, e):
    return 1 if e == 0 else (p - 1) * p ** (e - 1)

def support_weight(support):
    return sum(phi_prime_power(2, i) * phi_prime_power(3, j) *
               phi_prime_power(257, k) for i, j, k in support)

if len(sys.argv) != 2:
    raise SystemExit("usage: p243_frontier54.py PATH_TO_COMPILED_COVER_ENGINE")

result = solve(sys.argv[1], 3, 5)
assert result["profile"] == [8, 3, 5, 257, 62438], result["profile"]
assert result["nodes"] > 0
assert result["masks"] == sum(result["counts"].values())
assert sum(multiplicity for multiplicity, _ in result["residual"]) == result["counts"].get("surviving", 0)
assert all(support_weight(support) < 62438 for _, support in result["residual"])
assert all(len(support) == len(set(map(tuple, support))) for _, support in result["residual"])
with open("agent54-p243-frontier-summary.json", "w") as stream:
    json.dump(result, stream, sort_keys=True, indent=2)
print("P243 strict-support partition verified")
print("frontier source: 8df250b2afaba052b43d4d22cfdf426050268208")
print("frozen evaluator: e7bd7e0dbcc1dbb20e4f2e98b33eb3eeda1cf9a7")
print("search nodes:", result["nodes"])
print("minimal masks:", result["minima"])
print("strict masks:", result["masks"])
print("exclusion counts:", result["counts"])
print("unresolved residual supports:", len(result["residual"]))
for multiplicity, support in result["residual"][:12]:
    print("RESIDUAL", multiplicity, "weight", support_weight(support), support)
if result["residual"]:
    print("The finite frontier is not a complete lower proof; inspect the artifact.")
else:
    print("No residual survives these exact inherited and one-functional tests.")
