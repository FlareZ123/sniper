#!/usr/bin/env python3
"""Independent check that the W6/q=8 DIMACS and witness file encode the same formula."""
from collections import Counter
from pathlib import Path
import sys

Q, N = 8, 6
NV = N * Q**4

def varid(i, h, a, b, x):
    return ((((i * Q + h) * Q + a) * Q + b) * Q + x) + 1

def fail(message):
    raise SystemExit("FAIL: " + message)

def expected_clause(fields):
    kind, *ns = fields
    ns = [int(x) for x in ns]
    if kind == "w" and len(ns) == 3:
        h, k, n = ns
        if not (0 <= h < k < Q and 0 <= n < Q**N):
            fail(f"invalid world witness {fields}")
        w = [(n >> (3*i)) & 7 for i in range(N)]
        if any(w[i] == w[(i+1) % N] for i in range(N)):
            fail(f"improper word in witness {fields}")
        if h in w or k in w:
            fail(f"hub colour occurs in word {fields}")
        lits = []
        for i in range(N):
            a, b, x = w[(i-1) % N], w[(i+1) % N], w[i]
            lits.extend((varid(i,h,a,b,x), varid(i,k,a,b,x)))
        return sorted(set(lits)), (kind,h,k,n)
    if kind == "d" and len(ns) == 4:
        i,h,a,b = ns
        if not (0 <= i < N and 0 <= h < Q and 0 <= a < Q and 0 <= b < Q and a != h and b != h):
            fail(f"invalid domain witness {fields}")
        xs = [x for x in range(Q) if x not in (h,a,b)]
        return sorted(varid(i,h,a,b,x) for x in xs), (kind,i,h,a,b)
    if kind == "m" and len(ns) == 6:
        i,h,a,b,x,y = ns
        if not (0 <= i < N and 0 <= h < Q and 0 <= a < Q and 0 <= b < Q and a != h and b != h and x < y and x not in (h,a,b) and y not in (h,a,b)):
            fail(f"invalid mutex witness {fields}")
        return sorted((-varid(i,h,a,b,x), -varid(i,h,a,b,y))), (kind,i,h,a,b,x,y)
    fail(f"unknown witness {fields}")

if len(sys.argv) != 2:
    fail("usage: verify_cnf.py STEM")
stem = Path(sys.argv[1])
cnf_lines = Path(str(stem) + ".cnf").read_text().splitlines()
wit_lines = Path(str(stem) + ".wit").read_text().splitlines()
if not cnf_lines or cnf_lines[0].split()[:3] != ["p", "cnf", str(NV)]:
    fail("wrong DIMACS header")
header = cnf_lines[0].split()
if len(header) != 4:
    fail("malformed DIMACS header")
expected_count = int(header[3])
if len(cnf_lines) - 1 != expected_count or len(wit_lines) != expected_count:
    fail(f"line-count mismatch: cnf={len(cnf_lines)-1}, wit={len(wit_lines)}, header={expected_count}")

worlds = Counter()
world_keys = set()
domain_keys = set()
mutex_keys = set()
for j, (line, witness) in enumerate(zip(cnf_lines[1:], wit_lines), 1):
    lits = [int(x) for x in line.split()]
    if not lits or lits[-1] != 0:
        fail(f"missing zero terminator on clause {j}")
    actual = lits[:-1]
    if 0 in actual or actual != sorted(actual) or len(actual) != len(set(actual)):
        fail(f"noncanonical clause {j}")
    fields = witness.split()
    expected, key = expected_clause(fields)
    if actual != expected:
        fail(f"CNF/witness mismatch at clause {j}: {fields}")
    if key[0] == "w":
        _,h,k,n = key
        worlds[(h,k)] += 1
        if (h,k,n) in world_keys: fail(f"duplicate world witness {key}")
        world_keys.add((h,k,n))
    elif key[0] == "d":
        if key in domain_keys: fail(f"duplicate domain witness {key}")
        domain_keys.add(key)
    else:
        if key in mutex_keys: fail(f"duplicate mutex witness {key}")
        mutex_keys.add(key)

expected_world_pairs = {(h,k) for h in range(Q) for k in range(h+1,Q)}
if set(worlds) != expected_world_pairs or any(worlds[p] != 15630 for p in expected_world_pairs):
    fail(f"world witness coverage mismatch: {dict(worlds)}")
expected_domains = {(i,h,a,b) for i in range(N) for h in range(Q)
                    for a in range(Q) if a != h for b in range(Q) if b != h}
if domain_keys != {("d",*x) for x in expected_domains}:
    fail(f"domain witness coverage mismatch: {len(domain_keys)}")
expected_mutexes = {(i,h,a,b,x,y) for i in range(N) for h in range(Q)
                    for a in range(Q) if a != h for b in range(Q) if b != h
                    for x in range(Q) if x not in (h,a,b)
                    for y in range(x+1,Q) if y not in (h,a,b)}
if mutex_keys != {("m",*x) for x in expected_mutexes}:
    fail(f"mutex witness coverage mismatch: {len(mutex_keys)}")
if expected_count != 465192:
    fail(f"unexpected clause count {expected_count}")
print(f"PASS: {expected_count} clauses exactly match witnesses; {NV} variables; "
      f"437640 pair-word, 2352 domain, and 25200 mutex witnesses")
