"""Literal exact replay of A95 rank-seven/eight two-blade lower bounds."""
import itertools as it
import json
from pathlib import Path
from math import comb

data = json.loads(Path(__file__).with_name("rank7-rank8-certs-agent95.json").read_text())
assert data["format"] == "numeric-increasing-bitmask-base36"

def mask(xs):
    return sum(1 << x for x in xs)

def verify(base):
    q, r, dm = base["q"], base["r"], base["dm"]
    contexts = sorted(mask(S) for S in it.combinations(range(1, q), r-1))
    digits = base["table"]
    assert len(digits) == len(contexts) == comb(q-1, r-1)
    g = {S: int(a, 36) for S, a in zip(contexts, digits)}
    assert all(0 < a < q and not (S >> a & 1) for S, a in g.items())
    D = {d for d in range(1, q//2+1) if dm >> (d-1) & 1}
    assert D and dm == sum(1 << (d-1) for d in D)
    tests = 0
    for d in sorted(D):
        for T in it.combinations([a for a in range(q) if a not in (0,d)],r):
            A = mask(T)
            B = mask((a-d) % q for a in T)
            assert any(g[A ^ (1 << a)] == a or
                       g[B ^ (1 << ((a-d)%q))] == (a-d)%q for a in T)
            tests += 1
    assert tests == len(D)*comb(q-2,r)
    print("PASS",q,r,len(contexts),sorted(D),tests)
    return q,r,D

q,r,D = verify(data["rank7"]["base"])
assert (q,r,D) == (17,7,{1,2,4,8})
scales = data["rank7"]["scales"]
assert scales == [1,3]
assert all(__import__("math").gcd(a,q)==1 for a in scales)
covered = {min(a*d%q,(-a*d)%q) for a in scales for d in D}
assert covered == set(range(1,q//2+1))
b,c = [verify(x) for x in data["rank8"]["bases"]]
assert b[:2] == c[:2] == (19,8)
assert b[2] == {1,3,4,5} and c[2] == {2,6,7,8,9}
assert b[2] | c[2] == set(range(1,10))
print("PASS: complete difference covers and exact literal strategies")
