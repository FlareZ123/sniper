#!/usr/bin/env python3
"""Complete unbounded-frequency shortest-return-four stratum.

Reuse Agent13's exact sparse integer Riccati recurrence and tracked rational
Buchberger finder. The new census has no frequency cutoff; proof of coverage
is in the companion manuscript. The Lean generator checks the independently
computed recurrence and census (native_decide), and every final polynomial
identity separately by ordinary kernel decide.
"""
import argparse
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import gcd, lcm
import json
from pathlib import Path
import laurent_short_returns13 as core

def canon(s):
    g = gcd(*s)
    if not g or 0 in s or len(set(s)) != 4 or min(s) >= 0 or max(s) <= 0:
        return None
    s = tuple(sorted(x//g for x in s))
    return min(s, tuple(-x for x in s[::-1]))

def cases(L=4):
    r = [m for m in core.rows(L) if max(m) < L]
    nxt = [m for m in core.rows(L+1) if max(m) < L+1]
    raw = set()
    for u,v in combinations(r,2):
        for w in r+nxt:
            s = canon(core.cross3(u,v,w))
            if s is not None:
                raw.add(s)
    shorter = [m for n in range(1,L) for m in core.rows(n)]
    return sorted(s for s in raw if not any(core.dot(s,m)==0 for m in shorter)
                  and any(core.dot(s,m)==0 for m in r))

def generate(s):
    # A lexicographic elimination order keeps the largest certificate small.
    core.key = lambda t: (t[0],t[2],t[1],t[3])
    for N in (9,11,13):
        F = core.inputs(s,N)
        C = core.find_certificate(F)
        if C is None:
            continue
        D = lcm(*(Fraction(v).denominator for p in C for v in p.values()))
        C = [{k:int(v*D) for k,v in p.items()} for p in C]
        assert core.check(F,C,D), s
        return dict(S=list(s),N=N,den=D,multipliers=[
            [[*k,v] for k,v in sorted(p.items())] for p in C])
    raise RuntimeError(f"No certificate through H_13: {s}")

def readcert(z):
    s = tuple(z["S"])
    assert all(not h for j,h in enumerate(core.means(s,z["N"])) if j%2==0)
    F = core.inputs(s,z["N"])
    C = [{tuple(t[:4]):t[4] for t in p} for p in z["multipliers"]]
    assert len(C)==len(z["multipliers"])
    assert all(len(p)==len(c) for p,c in zip(z["multipliers"],C))
    assert core.check(F,C,z["den"]), s
    return F,C

def verify(data):
    assert [tuple(x["S"]) for x in data] == cases()
    assert len(data)==178
    for z in data:
        assert z["N"] in (9,11,13)
        readcert(z)
    result = Counter(z["N"] for z in data)
    assert result == {9:2,11:171,13:5}, result
    return result

def packed(t):
    assert len(t)==4 and all(isinstance(a,int) and 0<=a<64 for a in t)
    return sum(a*64**i for i,a in enumerate(t))

def poly(p):
    return "["+",".join(f"({packed(k)},{v})"
                        for k,v in sorted(p.items(),key=lambda x:packed(x[0])))+"]"

def lean_source(data):
    base = Path(__file__).with_name("LaurentShortFour46.lean").read_text()
    out = [base, "\nopen LaurentFour46\n",
           f"theorem support_census : census 4 = {[z['S'] for z in data]} := by native_decide\n",
           "#print axioms support_census\n"]
    for i,z in enumerate(data):
        F,C = readcert(z)
        # No carries in the encoded exponent sums. The recurrence through
        # H_13 has total potential degree at most seven.
        assert all(all(a+b<64 for a,b in zip(u,v))
                   for f,c in zip(F,C) for u in f for v in c)
        out.append(f"def f{i} : List Poly := ["+",".join(poly(p) for p in F)+"]\n")
        out.append(f"def c{i} : List Poly := ["+",".join(poly(p) for p in C)+"]\n")
        out.append(f"theorem coeff_{i} : inputs {z['S']} {z['N']} = f{i} := by native_decide\n")
        out.append(f"theorem id_{i} : explicitIdentity f{i} c{i} {z['den']} = true := by decide\n")
        out.append(f"#print axioms coeff_{i}\n#print axioms id_{i}\n")
    return "".join(out)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--output",type=Path)
    p.add_argument("--verify",type=Path)
    p.add_argument("--lean",type=Path)
    a=p.parse_args()
    data=json.loads(a.verify.read_text()) if a.verify else [generate(s) for s in cases()]
    result=verify(data)
    print("All",len(data),"integer identities verified:",dict(sorted(result.items())))
    if a.output:
        a.output.write_text(json.dumps(data,separators=(",",":"))+"\n")
    if a.lean:
        a.lean.write_text(lean_source(data))
if __name__=="__main__":
    main()
