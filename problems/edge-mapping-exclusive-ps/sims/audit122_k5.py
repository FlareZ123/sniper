#!/usr/bin/env python3
"""Independent manifest case coverage and exact CNF-byte regeneration.

Run against a checkout of 8e0331dca097fe637507022f3158944cb1df0129.
This checks the archived formulas, not the LRAT proof bytes. The latter
are independently checked by the A91 proof checker in the cited runs.
"""
import argparse
import hashlib
import importlib
import json
from pathlib import Path
import re
import sys
import types

FAMILIES = {
    "five_mutual91": ("clique91-manifest.json", 38),
    "mixed3_91": ("clique91-manifest.json", 10),
    "mixed8_91_corrected": ("mixed8-91-manifest.json", 29),
}


def expected(family):
    if family == "five_mutual91":
        return {(B, n, 0 if B >= 4 else (1 if B == 0 and n <= 5 else 3))
                for B in range(6)
                for n in range(2, (8 if B <= 3 else 15-2*B)+1)}
    if family == "mixed3_91":
        # Check the proof's exact support interval independently.
        return {(B,n,3) for B in range(2) for n in range(3,9-2*B)}
    if family == "mixed8_91_corrected":
        return {(B,n,3) for B in range(6)
                for n in range(5,min(15-2*B,10+B) + 1)}
    raise ValueError(family)


def check_manifest(problem, family):
    filename,count=FAMILIES[family]
    m=json.loads((problem/"im-results"/filename).read_text())
    rows=[dict(zip(m["columns"],row,strict=True)) for row in m[family]]
    keys={(r["B"],r["n"],r["level"]) for r in rows}
    assert len(rows)==len(keys)==count
    assert keys==expected(family), (family,keys-expected(family),expected(family)-keys)
    for r in rows:
        for field in ("cnf_sha256","lrat_sha256"):
            assert re.fullmatch(r"[a-f0-9]{64}",r[field])
        for field in ("vars","clauses","steps"):
            assert r[field]>0
    return rows


def replay(problem, family):
    rows=check_manifest(problem,family)
    sys.path.insert(0,str(problem/"sims"))
    mod=importlib.import_module(family)
    for r in rows:
        q=mod.build(r["B"],r["n"],r["level"])
        data=q.dimacs()
        sha=hashlib.sha256(data).hexdigest()
        assert sha==r["cnf_sha256"],(family,r["B"],r["n"],sha,r["cnf_sha256"])
        assert len(q.ids)==r["vars"] and len(q.cs)==r["clauses"]
        print("CNF PASS",family,r["B"],r["n"],r["level"],sha,flush=True)
    print("COVERAGE AND CNF HASH PASS",family,len(rows),flush=True)


def strengthen_q8(problem, B, n, output):
    # The proof is independent of the old certificates. This smoke run
    # verifies that the helper plugs into the unmodified A91 gate API.
    source=(problem/"sims"/"mixed8_91_corrected.py").read_text()
    old="  if v==3:continue\n  wit={}\n"
    new=("  if v==3:\n"
         "   from parity122 import impose_parity\n"
         "   impose_parity(q,v,W,False,odd,G,Q,R,F,Pa,ts,ordinary,outward,blue,"
         "pure5_possible=True)\n"
         "   continue\n"
         "  wit={}\n")
    assert source.count(old)==1
    mod=types.ModuleType("mixed8_strengthened122")
    exec(compile(source.replace(old,new),str(problem/"sims"/"mixed8_91_corrected.py"),"exec"),
         mod.__dict__)
    q=mod.build(B,n,3)
    output.write_bytes(q.dimacs())
    print("STRENGTHENED",B,n,len(q.ids),len(q.cs),
          hashlib.sha256(output.read_bytes()).hexdigest(),flush=True)


def main():
    p=argparse.ArgumentParser()
    p.add_argument("--problem",type=Path,required=True)
    p.add_argument("--family",choices=FAMILIES)
    p.add_argument("--strengthen",type=Path)
    p.add_argument("--B",type=int,default=5)
    p.add_argument("--n",type=int,default=5)
    p.add_argument("--manifest-only",action="store_true")
    args=p.parse_args()
    if args.strengthen:
        strengthen_q8(args.problem,args.B,args.n,args.strengthen)
    else:
        for family in ([args.family] if args.family else FAMILIES):
            if args.manifest_only:
                print("COVERAGE PASS",family,len(check_manifest(args.problem,family)))
            else:
                replay(args.problem,family)


if __name__=="__main__":
    main()
