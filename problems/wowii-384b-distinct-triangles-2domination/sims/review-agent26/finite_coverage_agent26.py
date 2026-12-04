#!/usr/bin/env python3
"""Independent finite-frontier accounting against preserved Agent73 evidence.

This checks exact case coverage, receipt consistency, and transported Git blobs.
It does NOT treat receipt text as a fresh RUP execution or regenerate graph proofs.
"""
import argparse
import ast
import csv
import hashlib
import json
import re
import sys
from collections import Counter
from itertools import product
from pathlib import Path

HERE = Path(__file__).resolve().parent
TRANSPORT = None
SOURCE_ROOT = HERE.parent
R = SOURCE_ROOT / "review-agent73"
I = SOURCE_ROOT.parent
F = R / "one-marker-final"
sys.path.insert(0, str(HERE if (HERE / "independent_marker_coverage26.py").exists() else HERE / "markers_replay"))
import independent_marker_coverage26 as marker

def configure(sources=None, directory=None):
    """Select existing canonical sources, without copying their contents."""
    global TRANSPORT, SOURCE_ROOT, R, I, F
    TRANSPORT = Path(directory).resolve() if directory is not None else None
    if TRANSPORT is not None:
        R = TRANSPORT / 'finite_receipts'
        I = TRANSPORT / 'finite_inputs'
        marker.configure(directory=TRANSPORT / 'markers_replay')
    else:
        SOURCE_ROOT = Path(sources).resolve() if sources is not None else HERE.parent
        R = SOURCE_ROOT / 'review-agent73'
        I = SOURCE_ROOT.parent
        marker.configure(sources=SOURCE_ROOT)
    F = R / 'one-marker-final'

RUP_BLOB = "5553d1a3adbc4be06b10a0f73c268207c2042790"
PROOF_COMMIT = "8883fb33ca3d2ff52fc665580740c79bbd230541"
SHA = re.compile(r"[0-9a-f]{64}")
RUP = re.compile(r"PASS RUP: (\d+) variables, (\d+) input clauses, (\d+) checked learned clauses; conflict at proof line (\d+)")

def lines(path):
    return [s for s in path.read_text().splitlines() if s and not s.startswith("#")]

def js(path):
    return json.loads(path.read_text())

def jl(path):
    return [json.loads(s) for s in lines(path)]

def indexed(rows, key):
    d = {key(r): r for r in rows}
    assert len(d) == len(rows), ("duplicate keys", key)
    return d

def sha(s):
    assert isinstance(s, str) and SHA.fullmatch(s), s

def rup(s):
    m = RUP.search(s)
    assert m, s
    return tuple(map(int, m.groups()))

def literal_assignment(path, name):
    for n in ast.parse(path.read_text()).body:
        if isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id == name for t in n.targets):
            return ast.literal_eval(n.value)
    raise AssertionError(name)

def receipt(r):
    assert r["status"] == "PASS"
    assert r["checker_source_git_blob"] == RUP_BLOB
    sha(r["cnf_sha256"]); sha(r["checked_proof_sha256"])
    v, c, n, pos = rup(r["checker_output"])
    assert (v,c,n) == (r["variables"],r["input_clauses"],r["checked_learned"])
    assert pos >= n >= 0
    assert (r["near"],r["depth"]) == (1,2)

def terminal():
    frontier = []
    for line in lines(I / "sims/one-marker-agent11/frontier.txt"):
        h,p,t,k,anchors = line.split()
        frontier.append((int(h),p,t,int(k),tuple(map(int,anchors.split(",")))))
    assert len(frontier) == 60
    universe = {(row,a) for row,x in enumerate(frontier) for a in x[4]}
    assert len(universe) == 172

    grouped = {}
    for line in lines(I / "sims/one-marker-agent11/frontier-first-checkpoint.txt"):
        row, cnf, proof, learned = line.split()
        sha(cnf);sha(proof)
        assert int(row) not in grouped
        grouped[int(row)] = (cnf,proof,int(learned))
    assert set(grouped) == {0,2,3,5,6,8}
    grouped_pairs = {(r,a) for r in grouped for a in frontier[r][4]}
    assert len(grouped_pairs) == 12

    fixed = {}
    for line in lines(I / "sims/one-marker-agent11/anchor-checkpoint-manifest.txt"):
        mode, near, depth, keys = line.split()
        for key in keys.split(","):
            pair = tuple(map(int,key.split("-")))
            assert pair not in fixed
            fixed[pair] = (mode,int(near),int(depth))
    assert len(fixed) == 105 and set(fixed) <= universe
    assert not set(fixed) & grouped_pairs

    # Independently derive theorem applicability from the actual row data.
    mm = set()
    for r,(h,p,typ,k,anchors) in enumerate(frontier):
        a,u,z,b,s,t = map(int,p)
        if typ == "MM" and (a,u,z,b) == (1,0,0,1) and s > t+2:
            mm.update((r,x) for x in anchors)
    assert len(mm) == 65 and not mm & grouped_pairs
    mm_fixed = mm & set(fixed)
    old_terminal_mm = mm - set(fixed)
    assert len(mm_fixed) == 16 and len(old_terminal_mm) == 49
    assert set(map(tuple,js(F / "analytic-mm-reuse.json")["pairs"])) == mm_fixed
    required_fixed = set(fixed) - mm
    terminal6 = universe - grouped_pairs - required_fixed - mm
    ab = {(47,3),(47,7)}
    am17 = {(52,10)}
    am15 = {(35,7),(35,10),(36,7)}
    assert terminal6 == ab | am17 | am15

    expected_basis = {}
    for basis, keys in [("GROUPED_RUP",grouped_pairs),
                        ("FIXED_ANCHOR_RUP",required_fixed),
                        ("ANALYTIC_MM",mm),("ANALYTIC_AB",ab),
                        ("ANALYTIC_AM_H17",am17),("INTERVAL_AM_H15",am15)]:
        for key in keys:
            assert key not in expected_basis
            expected_basis[key] = basis
    assert set(expected_basis) == universe
    table = list(csv.DictReader((F/"full-frontier-coverage.tsv").open(),delimiter="\t"))
    tsv = indexed(table,lambda x:(int(x["row"]),int(x["anchor"])))
    assert set(tsv) == universe
    for (r,a),x in tsv.items():
        h,p,t,k,_ = frontier[r]
        assert (int(x["h"]),x["profile"],x["marker_type"],int(x["k"])) == (h,p,t,k)
        assert x["basis"] == expected_basis[r,a]

    checked = indexed(jl(F/"anchor-rup-receipts.jsonl"),lambda x:(x["row"],x["anchor"]))
    assert set(checked) == required_fixed
    for key,r in checked.items():
        receipt(r)
        assert (r["mode"],r["near"],r["depth"]) == fixed[key]
    manifest = {}
    for line in lines(F/"anchor-required-rup-manifest.txt"):
        row,anchor,mode,near,depth,v,c,cnf,proof,n = line.split()
        key=int(row),int(anchor)
        assert key not in manifest
        r = checked[key]
        assert (mode,int(near),int(depth),int(v),int(c),cnf,proof,int(n)) == (
            r["mode"],r["near"],r["depth"],r["variables"],r["input_clauses"],
            r["cnf_sha256"],r["checked_proof_sha256"],r["checked_learned"])
        manifest[key] = r
    assert set(manifest) == required_fixed

    coverage = {}
    for line in lines(F/"anchor-coverage-manifest.txt"):
        row,anchor,evidence = line.split()
        key = int(row),int(anchor)
        assert key not in coverage
        if key in checked:
            assert evidence == "RUP:"+checked[key]["cnf_sha256"]+":"+checked[key]["checked_proof_sha256"]
        else:
            assert key in mm_fixed and evidence == "ANALYTIC_MM_SECTION_3"
        coverage[key] = evidence
    assert set(coverage) == set(fixed)

    gr = indexed(jl(F/"grouped-rup-receipts.jsonl"),lambda x:x["row"])
    assert set(gr) == set(grouped)
    for row,r in gr.items():
        receipt(r)
        assert r["mode"] == "grouped-exact"
        assert (r["cnf_sha256"],r["checked_proof_sha256"],r["checked_learned"]) == grouped[row]
    fixed_learned = sum(r["checked_learned"] for r in checked.values())
    grouped_learned = sum(r["checked_learned"] for r in gr.values())
    assert (fixed_learned,grouped_learned) == (557098,51961)

    extra = indexed(jl(I/"sims/review-agent73/one-marker-final/redundant-completed-rup-receipts.jsonl"),lambda x:(x["row"],x["anchor"]))
    skipped = indexed(jl(I/"sims/review-agent73/one-marker-final/intentional-skips.jsonl"),lambda x:tuple(x["case"]))
    assert len(extra) == 5 and len(skipped) == 11
    assert not set(extra) & set(skipped) and set(extra) | set(skipped) == mm_fixed
    for r in extra.values(): receipt(r)
    for key,r in skipped.items():
        sha(r["cnf_sha256"])
        assert "SKIPPED_ANALYTIC_MM %d-%d" % key in r["solver_output"]

    summary = js(F/"certificate-summary.json")
    assert summary["status"] == "PASS" and summary["missing_required"] == []
    assert summary["full_frontier_basis"] == dict(Counter(expected_basis.values()))
    assert summary["required_anchor_learned"] == fixed_learned
    assert summary["grouped_learned"] == grouped_learned
    assert summary["total_required_learned"] == fixed_learned + grouped_learned == 609059

    # Alternative older interval evidence, now replaced by three analytic lemmas.
    intervals = {}
    for line in (R/"final-interval-replay.log").read_text().splitlines():
        if line.startswith("RESULT"):
            assert line.startswith("RESULT EXCLUDED ")
            vals = dict(re.findall(r"(\w+)=(-?\d+)",line))
            key = tuple(int(vals[k]) for k in ("row","anchor","labmode","bc","gc"))
            assert key not in intervals
            assert int(vals["mode"]) == int(vals["blocker"]) == -1
            intervals[key] = int(vals["nodes"])
    expected = {(r,a,l,-1,-1) for r,a in ab|am15 for l in (0,1)}
    expected |= {(52,10,0,b,g) for b in range(4) for g in range(5)}
    assert set(intervals) == expected
    assert len(intervals) == 30 and sum(intervals.values()) == 110873
    assert sum(n for k,n in intervals.items() if k[:2] in am15) == 53306
    return {"frontier_rows":60,"frontier_branches":172,
            "basis":dict(Counter(expected_basis.values())),
            "old_fixed_105":{"required_rup":89,"newly_analytic_mm":16},
            "mm_65":{"old_terminal":49,"old_fixed":16},
            "required_rup_certificates":95,"required_learned":609059,
            "redundant_receipts":5,"intentional_analytic_skips":11,
            "optional_intervals":{"cases":30,"nodes":110873},
            "am15_current_basis":"analytic-am-h15-agent35.md; TSV retains earlier interval label"}

def early_leaf():
    original = {}
    h=m=None
    for line in lines(marker.LEAF):
        if re.fullmatch(r"\d+ \d+",line):
            h,m=map(int,line.split());continue
        for token in line.split():
            z = re.fullmatch(r"([0-9,]+)([zc])(\d+)",token)
            assert z
            p = tuple(map(int,z[1].split(","))) if "," in z[1] else tuple(map(int,z[1]))
            key = h,m,p
            assert key not in original
            original[key] = z[2],int(z[3])
    assert len(original) == 194 and set(original) == set(marker.leaf_rows())
    required = {key for key in original if key[1]==1 or marker.two_rule(key[2])=="finite"}
    assert len(required) == 127
    assert Counter(key[1] for key in required) == {1:114,2:13}

    regenerated_differences = []
    def parse(s):
        z = re.search(r"PASS (\d+) (\d+) \(([\d, ]+)\) ([zc]) CNF ([0-9a-f]{64}) proof ([0-9a-f]{64}) original learned count (\d+) (PASS RUP:.*)",s)
        assert z, s
        h,m = map(int,(z[1],z[2]))
        p = tuple(map(int,z[3].split(",")))
        key = h,m,p
        mode,n = original[key]
        assert int(z[7]) == n
        actual = rup(z[8])[2]
        assert actual >= 0
        if (z[4],actual) != (mode,n):
            regenerated_differences.append({"key":[h,m,p],"old":[mode,n],"new":[z[4],actual]})
        return key

    local = js(R/"local-receipts.json")["leaf"]
    local_keys = [parse(s) for s in local]
    assert len(local_keys) == len(set(local_keys)) == 43
    ci = js(R/"ci-leaf-receipts.json")
    assert ci["run_id"] == 47442491118 and ci["proof_commit"] == PROOF_COMMIT
    ci_keys = []
    for job in ci["leaf_jobs"]:
        keys = [parse(s) for s in job["passes"]]
        ci_keys += keys
        assert any("PASS all requested %d profiles" % len(keys) in s for s in job["completion"])
    assert len(ci_keys) == len(set(ci_keys)) == 113
    assert not set(local_keys) & set(ci_keys)
    necessary_local = set(local_keys) & required
    assert len(necessary_local) == 14
    assert necessary_local | set(ci_keys) == required
    redundant_local = set(local_keys) - required
    assert len(redundant_local) == 29
    assert all(m==2 and marker.two_rule(p)!="finite" for h,m,p in redundant_local)
    assert regenerated_differences == [{"key":[13,2,(0,1,1,1,3,2)],"old":["z",189],"new":["c",16]}]
    return {"required":127,"one_marker":114,"two_marker":13,
            "local_required":14,"ci_required":113,"redundant_local":29,
            "valid_regeneration_differences":regenerated_differences}

def three_marker_and_h13():
    residual,_,_ = marker.residuals(3)
    finite = {(h,p) for h,p in residual if marker.three_rule(p)=="finite"}
    assert len(finite)==6
    sandwich = 13,(0,0,1,1,3,2)
    records = indexed(js(R/"m3-required-receipts.json"),lambda x:(x["h"],tuple(x["profile"])))
    assert set(records) == finite-{sandwich}
    for r in records.values():
        sha(r["cnf_sha256"]);sha(r["proof_sha256"]);rup(r["checker"])
    # The separately replayed sandwich program covers the remaining sixth case.
    source = I/"sims/strong_cut_matching_agent36.py"
    branches = literal_assignment(source,"RECORDS")
    log = (R/"h13-final-branches.log").read_text()
    assert set(branches)=={"AA","AB","MM","AM"}
    for branch,(v,c,cnf) in branches.items():
        match = re.search(r"^"+branch+" "+cnf+r" (.*)$",log,re.M)
        assert match, branch
        out = match[1]
        if branch == "AB":
            assert out == "PASS root propagation; %d vars, %d input clauses" % (v,c)
        else:
            vv,cc,n,pos=rup(out)
            assert (vv,cc)==(v,c) and n>0
    assert "PASS all requested h13 branches 4" in log
    return {"m3_finite":6,"m3_rup_receipts":5,
            "m3_sandwich":{"cases":206,"local_replay":"PASS 51 packing + 155 rank"},
            "h13_m1_final":{"rup":3,"root_propagation":1,
                           "analytic_impossible_types":["BB","BM"],
                           "AM_guard_count":"only g=1 survives analytic lemmas"}}

def even():
    modes = literal_assignment(I/"sims/strict-cut-direct-agent18/replay_even.py","MODES")
    expected = set()
    for k,tokens in modes.items():
        for token in tokens.split():
            prof,mode = token.split(":")
            p=tuple(map(int,prof))
            if mode=="split":
                expected.update(((k,p,"d",0),(k,p,"n11",1)))
            else: expected.add((k,p,mode,None))
    assert len(expected)==81
    assert len({(k,p) for k,p,mode,branch in expected})==80
    local = js(R/"local-receipts.json")["even"]
    ci = js(R/"ci-even-receipts.json")
    assert ci["run_id"]==47442491118 and ci["proof_commit"]==PROOF_COMMIT
    rows = local + ci["receipts"]
    all_rows = indexed(rows,lambda r:(r["k"],tuple(r["profile"]),r["mode"],r["branch"]))
    assert set(all_rows)==expected
    assert len(local)==74 and len(ci["receipts"])==7
    for r in rows:
        sha(r["cnf_sha256"]);sha(r["proof_sha256"])
        assert r["checker_exit"]==0 and r["checker_stderr"]==""
        rup(r["checker_stdout"])
    return {"profile_keys":80,"RUP_cases":81,"local":74,"ci":7}

def h11():
    text=(R/"h11-replay.log").read_text()
    assert "7db584d91d2eda17c21460f9ba0c08ee04f7be9e" in text
    assert "Assertions enabled. No node/time limit." in text
    last=next(s for s in text.splitlines() if s.startswith("tested="))
    counters={k:int(v) for k,v in re.findall(r"(\w+)=(\d+)",last)}
    assert counters=={"tested":960173,"label":960173,"highonly":960173,"cut":662384,
                      "marker":527870878,"distinct":438403,"exact":0,"leaf":0}
    return {"evidence":"preserved full Agent73 execution; no duplicate enumeration",
            "source_audit":"Agent26 early_bridge.md",
            "final_counters":counters}

def pins():
    p=(TRANSPORT if TRANSPORT is not None else HERE)/"finite_transport_pins.json"
    assert p.exists()
    d=js(p)
    for rel,expected in d.items():
        prefix, rest = rel.split('/',1)
        assert prefix in ('finite_receipts','finite_inputs')
        path=(R if prefix=='finite_receipts' else I)/rest
        data=path.read_bytes()
        actual=hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()
        assert actual==expected,(rel,expected,actual)
    return len(d)

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    group=parser.add_mutually_exclusive_group()
    group.add_argument('--sources',type=Path,help='Canonical problem sims directory; default: parent of this script directory')
    group.add_argument('--directory',type=Path,help='Existing review26 transport directory')
    args=parser.parse_args()
    configure(args.sources,args.directory)
    report={"scope":"Exact coverage and consistency of preserved successful receipts; not fresh RUP replay",
            "checked_transport_git_blobs":pins(),
            "terminal":terminal(),"early_leaf":early_leaf(),
            "m3_and_h13":three_marker_and_h13(),"even":even(),"h11":h11(),
            "verdict":"PASS bounded finite coverage; proof validity uses separately audited sources and preserved actual-check evidence"}
    print(json.dumps(report,indent=2))

