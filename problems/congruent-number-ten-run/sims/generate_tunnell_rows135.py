#!/usr/bin/env python3
"""Generate untrusted row-value hints and Lean proofs that recompute every row.

No generated value is assumed: each row theorem uses decide +kernel on the
actual signed-triple LIST defined in CongruentTunnellDefinitions135.lean.
"""
from pathlib import Path
from math import isqrt
import hashlib, json

ROOT = Path(__file__).resolve().parent
CASES = [(8783193,8,6048,"A"),(8783193,32,2888,"B"),
         (2195801,8,8528,"A"),(2195801,32,4204,"B")]

def git_blob(data):
    return hashlib.sha1(f"blob {len(data)}\0".encode()+data).hexdigest()

def one_row(n,c,z):
    result=0
    for x in range(isqrt(n//2)+1):
        rem=n-2*x*x-c*z*z
        if rem<0:
            break
        y=isqrt(rem)
        if 2*x*x+y*y+c*z*z==n:
            result+=(1 if x==0 else 2)*(1 if y==0 else 2)*(1 if z==0 else 2)
    return result

manifest={"description":"Expected values are hints; every row is kernel-recomputed.",
          "cases":[]}
for n,c,want,letter in CASES:
    bound=isqrt(n//c)+1
    values=[one_row(n,c,z) for z in range(bound)]
    assert sum(values)==want
    stem=f"CongruentTunnell{n}{letter}135"
    tag=f"n{n}_c{c}"
    lines=[
      "import CongruentTunnellDefinitions135","",
      "set_option autoImplicit false","set_option maxRecDepth 100000",
      "set_option maxHeartbeats 0","","namespace CongruentTunnell135","",
      f"theorem {tag}_prefix0 : (solutionPrefix {n} {c} 0).length=0 := rfl",""]
    total=0
    for z,value in enumerate(values):
        lines += [
          f"theorem {tag}_row{z} : (rowSolutions {n} {c} {z}).length={value} := by decide +kernel",
          f"theorem {tag}_prefix{z+1} : (solutionPrefix {n} {c} {z+1}).length={total+value} :=",
          f"  prefix_length_next {n} {c} {z} {total} {value} {tag}_prefix{z} {tag}_row{z}",""]
        if z in (0,15,31,63,127,255,511,1023):
            lines += [f"#print axioms {tag}_prefix{z+1}",""]
        total += value
    lines += [
      f"theorem count{n}_{c} : (solutionList {n} {c}).length={want} := by",
      f"  exact solutionList_length_of_prefix {n} {c} {bound} {want}",
      f"    (by decide +kernel) {tag}_prefix{bound}","",
      f"#print axioms count{n}_{c}","","end CongruentTunnell135",""]
    text="\n".join(lines)
    p=ROOT/(stem+".lean")
    p.write_text(text)
    split_metadata=None
    if (n,c)==(8783193,8):
        split_at=524
        first_stem="CongruentTunnell8783193AFirst135"
        marker=f"theorem {tag}_row{split_at} :"
        offset=text.index(marker)
        first_text=(text[:offset]+f"#print axioms {tag}_prefix{split_at}\n\n"
                    "end CongruentTunnell135\n")
        second_header=(f"import {first_stem}\n\n"
                       "set_option autoImplicit false\n"
                       "set_option maxRecDepth 100000\n"
                       "set_option maxHeartbeats 0\n\n"
                       "namespace CongruentTunnell135\n\n")
        first_path=ROOT/(first_stem+".lean")
        first_path.write_text(first_text)
        p.write_text(second_header+text[offset:])
        first_data=first_path.read_bytes()
        split_metadata={"split_z":split_at,"prefix_count":sum(values[:split_at]),
          "first_module":first_stem,"first_bytes":len(first_data),
          "first_git_blob":git_blob(first_data),
          "first_sha256":hashlib.sha256(first_data).hexdigest(),
          "second_module":stem}
    data=p.read_bytes()
    entry={"n":n,"coefficient":c,"x_bound":isqrt(n//2),
      "z_count":bound,"signed_count":want,"row_counts":values,
      "module":stem,"bytes":len(data),"git_blob":git_blob(data),
      "sha256":hashlib.sha256(data).hexdigest()}
    if split_metadata is not None:
        entry["split"]=split_metadata
    manifest["cases"].append(entry)
(ROOT/"tunnell-row-hints.json").write_text(json.dumps(manifest,indent=2)+"\n")
print(json.dumps(manifest))
