#!/usr/bin/env python3
"""Sparse-form reconstruction of the new all-order quotient certificates.

Uses Agent 120's independent order-30 reconstruction, never the discovery
generator or its verifier. Integer elimination certifies rank over Q. This
is a second implementation by the same author identity, not a nonauthor review.
"""
import argparse
import json
import re
from hashlib import sha256
from pathlib import Path
import review_order30_agent120 as r


def decision_paths(source):
    tokens = iter(json.loads(re.search(r"def preorder : List Int := (\[[^\n]+\])", source.decode())[1]))
    paths = {}
    def visit(path):
        token = next(tokens)
        if token < 0:
            paths[-token-1] = path
        else:
            visit(path+[r.selected(token)])
            visit(path+[r.selected(r.FULL-token)])
    visit([])
    r.require(next(tokens, None) is None, "complete decision paths")
    return paths


def admissible(cells, leaf, chamber, paths):
    if not cells or len(cells) == 15:
        return False
    if any(cells <= known for known in r.KNOWN+paths[leaf]):
        return True
    fixed_size = sum(4 if a.bit_count() == 1 else 2 if a.bit_count() == 2 else 0 for a in cells)
    selected_high = cells.intersection(r.HIGH)
    if fixed_size <= 12:
        return True
    return fixed_size == 14 and (len(selected_high) <= 1 if chamber == "balanced" else chamber not in selected_high)


def inequality(descriptor, leaf, chamber, paths):
    kind, argument = descriptor
    if type(kind) is int:
        r.require(kind in (0,1,2) and type(argument) is int and 0 < argument < r.FULL,
                  "cut descriptor")
        r.require(admissible(r.selected(argument), leaf, chamber, paths), "whole-chamber cut admissibility")
        return r.cut_row(kind, argument)
    r.require(argument in r.HIGH, "chamber cell")
    if kind == "heavy":
        r.require(chamber == argument, "heavy row matches chamber")
        return r.combine([(30, {("u",argument):1}),(-1,r.N)])
    r.require(kind == "light" and chamber == "balanced", "light row matches chamber")
    return r.combine([(1,r.N),(-30,{("u",argument):1})])


def equations(face, empty_h=False):
    rows = list(face)
    rhs = [0]*len(rows)
    for a in r.CELLS:
        if a.bit_count() <= 2:
            rows.append({("u",a):1})
            rhs.append(4 if a.bit_count() == 1 else 2)
    rows.append(r.size_form(r.HIGH)); rhs.append(2)
    if empty_h:
        for variable in r.CANON:
            if variable[0] in ("u","m") and variable[1] == 15 or variable[0] == "w" and 15 in variable[1:]:
                rows.append({variable:1}); rhs.append(0)
    return rows, rhs


def check_new_dual(certificate, leaf, chamber, faces, paths, empty_h=False, target=None):
    denominator = certificate["denominator"]
    r.require(type(denominator) is int and denominator > 0, "positive integer denominator")
    rows, rhs = equations(faces[leaf], empty_h)
    positive = []
    for descriptor, weight in certificate["inequalities"]:
        r.require(type(weight) is int and weight > 0, "positive integer inequality weight")
        positive.append((weight, inequality(descriptor, leaf, chamber, paths)))
    lhs = r.combine(positive+[(1,r.indexed_combination(rows, certificate["equalities"]))])
    constant = sum(weight*rhs[index] for index,weight in certificate["equalities"])
    if target is None:
        r.require(constant > 0 and all(value <= 0 for value in lhs.values()), "new contradiction")
    else:
        residual = r.combine([(denominator,target),(-1,lhs)])
        r.require(constant == 0 and all(value >= 0 for value in residual.values()), "new zero bound")


def verify(base):
    source = (base/"formal/CheegerFourSharpDirector.lean").read_bytes()
    prior = (base/"sims/cheeger-equality-duals-agent57.json").read_bytes()
    raw = (base/"sims/general-quotient120.json").read_bytes()
    data = json.loads(raw)
    r.require(sha256(source).hexdigest() == "b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14", "inherited source pin")
    r.require(sha256(prior).hexdigest() == "78ee164982e32140cf67f5336e3bd0fcca299769d803525b94017df276148401", "inherited dual pin")
    r.require(data["source_sha256"] == sha256(source).hexdigest() and data["prior_duals_sha256"] == sha256(prior).hexdigest(), "input linkage")
    r.require(data["version"] == 1 and data["normalization"] == 30, "normalization")
    faces, report = r.reconstruct(source, json.loads(prior))
    paths = decision_paths(source)
    r.require([entry["leaf"] for entry in data["shape"]] == sorted(faces), "shape coverage")
    shape_count = 0
    for entry in data["shape"]:
        targets = [(str(a),r.combine([(15,{("u",a):1}),(-(2 if a.bit_count()==1 else 1),r.N)]))
                   for a in r.CELLS if a.bit_count() <= 2]
        targets.append(("high",r.combine([(15,r.size_form(r.HIGH)),(-1,r.N)])))
        r.require(len(entry["certificates"]) == len(targets), "shape count")
        for certificate,(name,target) in zip(entry["certificates"],targets):
            d=certificate["denominator"]
            r.require(certificate["target"] == name and type(d) is int and d > 0, "shape label")
            r.require(r.indexed_combination(faces[entry["leaf"]],certificate["equalities"]) == r.combine([(d,target)]), "shape equality")
            shape_count += 1
    expected=[(leaf,chamber) for leaf in sorted(faces) for chamber in ("balanced",)+r.HIGH]
    r.require([(entry["leaf"],entry["chamber"]) for entry in data["cases"]] == expected, "24 continuous chambers")
    counts={"excluded":0,"empty-h":0,"canonical":0}
    duals=0
    for case in data["cases"]:
        leaf,chamber=case["leaf"],case["chamber"]
        kind=case["kind"]
        if kind == "excluded":
            check_new_dual(case["certificate"],leaf,chamber,faces,paths)
            duals+=1
        elif kind == "empty-h":
            r.require(chamber in r.HIGH and chamber != 15, "empty hub chamber")
            check_new_dual(case["zero_h"],leaf,chamber,faces,paths,target={("u",15):-1})
            check_new_dual(case["physical_exclusion"],leaf,chamber,faces,paths,empty_h=True)
            duals+=2
        else:
            r.require(kind == "canonical" and leaf == 48 and chamber == 15, "unique canonical chamber")
            check_new_dual(case["zero_triples"],leaf,chamber,faces,paths,
                           target={("u",a):-1 for a in r.HIGH if a != 15})
            duals+=1
        counts[kind]+=1
    r.require(counts == {"excluded":19,"empty-h":4,"canonical":1} and duals == 28, "exact outcome count")
    quotient=data["quotient"]
    r.require(quotient["leaf"] == 48 and quotient["high"] == [15,15] and quotient["kind"] == "quotient", "canonical quotient")
    rows, eqs, rhs, sizes=r.physical(faces[48],[15,15])
    free=[("w",9,15),("w",10,15),("w",12,15)]
    r.require([(tuple(c["variable"]),c["sign"]) for c in quotient["certificates"]] ==
              [((2,v[1],v[2]),sign) for v in free for sign in (1,-1)], "six signed bounds")
    for certificate,(v,sign) in zip(quotient["certificates"],[(v,s) for v in free for s in (1,-1)]):
        r.dual(certificate["certificate"],rows,eqs,rhs,{v:sign},2*sign)
    rank=r.rational_rank(eqs+[{v:1} for v in free])
    r.require(rank == 135, "rank over Q")
    report.update(shape_identities=shape_count,continuous_chambers=24,new_integer_duals=duals,
                  case_counts=counts,signed_quotient_bounds=6,rational_rank=rank,
                  certificate_sha256=sha256(raw).hexdigest())
    return report


if __name__ == "__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--base",type=Path,default=Path(__file__).resolve().parents[1])
    parser.add_argument("--output",type=Path)
    args=parser.parse_args()
    report=verify(args.base)
    print("PASS",json.dumps(report,sort_keys=True))
    if args.output:
        args.output.write_text(json.dumps(report,indent=2,sort_keys=True)+"\n")
