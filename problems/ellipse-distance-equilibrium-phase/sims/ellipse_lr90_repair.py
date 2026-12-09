#!/usr/bin/env python3
"""Repair precisely the three missing dyadic ordinary LR slabs.
Base run 48000310713 accepted 181 leaves covering the rest.
The fixed target partition uses integer numerator endpoints.
"""
import argparse
import json
import math
from fractions import Fraction
from pathlib import Path
import subprocess
import sys
import time
import ellipse_lr90_cover as base

def repair(index, out, timeout):
    assert 4825 <= index < 4828
    out.mkdir(parents=True, exist_ok=True)
    source = Path(__file__).with_name(base.NAMES["minor"])
    assert base.git_blob(source.read_bytes()) == base.PINS["minor"]
    exe = (out / "minor").resolve()
    subprocess.run(["g++", *base.FLAGS, str(source), "-o", str(exe)], check=True)
    manifest = {"denominator": 32768, "index": index, "pin": base.PINS["minor"],
                "flags": base.FLAGS, "attempts": [], "accepted": None}
    path = out / ("repair-%d.json" % index)
    def save():
        path.write_text(json.dumps(manifest, indent=2)+"\n")
    for n, depth, minor_cells, minor_sub in [(1024,4,32,32),(1024,5,16,48),(2048,4,64,48)]:
        args = base.command(exe, "minor", index, index+1, n)
        args[-4:] = [str(n//128), str(depth), str(minor_cells), str(minor_sub)]
        print("attempt", index, args[1:], flush=True)
        start = time.monotonic()
        try:
            q = subprocess.run(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                               text=True, timeout=timeout)
            rc, output = q.returncode, q.stdout
        except subprocess.TimeoutExpired as e:
            rc, output = 124, (e.stdout or b"").decode("utf-8", "replace")
        success = rc == 0 and any(line.startswith("PASS ") for line in output.splitlines())
        print(output, flush=True)
        manifest["attempts"].append({"args":args[1:],"n":n,"returncode":rc,
                                     "pass":success,"output":output,
                                     "seconds":time.monotonic()-start})
        if success:
            manifest["accepted"] = len(manifest["attempts"])-1
            save()
            return True
        save()
    return False

def verify(roots):
    # Revalidate every original leaf, including its exact source pin and command.
    paths = sorted(roots.glob("**/group-*.json"))
    seen = set()
    leaves = []
    for path in paths:
        d = json.loads(path.read_text())
        g = d["group"]
        assert d["groups"] == 24 and d["denominator"] == 32768
        assert d["pins"] == base.PINS and d["flags"] == base.FLAGS
        assert 0 <= g < 24 and g not in seen
        seen.add(g)
        for k in d["leaves"]:
            a = d["attempts"][k]
            assert a["returncode"] == 0 and a["pass"] is True
            assert any(line.startswith("PASS ") for line in a["output"].splitlines())
            m,l,r,n=a["mode"],a["a"],a["b"],a["n"]
            assert n in (256,512)
            assert any(m == mm and x <= l < r <= y for mm,x,y in base.groups(24)[g])
            assert a["args"] == base.command(Path(m),m,l,r,n)[1:]
            leaves.append((l,r))
    assert seen == set(range(24)) and len(leaves) == 181
    repairs = set()
    for path in sorted(roots.glob("**/repair-*.json")):
        d=json.loads(path.read_text())
        i=d["index"]
        assert i in range(4825,4828) and i not in repairs
        assert d["denominator"] == 32768 and d["pin"] == base.PINS["minor"] and d["flags"] == base.FLAGS
        if d["accepted"] is None: continue
        a=d["attempts"][d["accepted"]]
        assert a["returncode"] == 0 and a["pass"] is True
        assert any(line.startswith("PASS ") for line in a["output"].splitlines())
        n=a["n"]
        allowed=[(1024,4,32,32),(1024,5,16,48),(2048,4,64,48)]
        cmds=[]
        for nn,depth,mc,ms in allowed:
            if nn != n: continue
            args=base.command(Path("minor"),"minor",i,i+1,n)[1:]
            args[-4:]=[str(n//128),str(depth),str(mc),str(ms)]
            cmds.append(args)
        assert a["args"] in cmds
        repairs.add(i)
        leaves.append((i,i+1))
    right=base.LOW
    gaps=[]
    for a,b in sorted(leaves):
        if a>right: gaps.append([right,a])
        right=max(right,b)
    if right<base.HIGH: gaps.append([right,base.HIGH])
    result={"base_run":48000310713,"denominator":32768,
            "required":[base.LOW,base.HIGH],"accepted_leaves":len(leaves),
            "repaired":sorted(repairs),"gaps":gaps,"complete":not gaps}
    print(json.dumps(result,indent=2))
    return not gaps

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--index",type=int)
    p.add_argument("--output",type=Path,default=Path("lr-repair"))
    p.add_argument("--timeout",type=int,default=1200)
    p.add_argument("--verify",type=Path)
    a=p.parse_args()
    sys.exit(0 if (verify(a.verify) if a.verify else repair(a.index,a.output,a.timeout)) else 1)
