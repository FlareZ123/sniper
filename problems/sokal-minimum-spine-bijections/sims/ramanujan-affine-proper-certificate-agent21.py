#!/usr/bin/env python3
"""Replay the affine linear-a symbolic certificate, retaining proper derivative."""
import argparse
import collections
import concurrent.futures
import hashlib
import importlib.util
import math
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
CPP = "ramanujan-affine-symmetric-certificate-agent5.cpp"
ADAPT = "ramanujan-affine-adaptive-agent5.py"
PINS = {
    CPP: "6ca13f12654c3cab94cc8d13da5ca7ccb96e8ae3",
    ADAPT: "b8f9f63a31626382eb62f14dd115126300188dcf",
}

def pinned(name):
    data = (ROOT / name).read_bytes()
    blob = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    assert blob == PINS[name], (name, blob, PINS[name])
    return data.decode()

def patch(src):
    # The new term is binom(r,2) M_L. Increase the l1 majorant too.
    for a, b in [
        ("return b;\n }", "return b+all*r*(r-1)/2;\n }"),
        ("Vec F;vector<Cut>cuts;", "Vec F;Z proper;vector<Cut>cuts;"),
        ("F=prod(aconst);", "F=prod(aconst);proper=V*FL*r*(r-1)/2;"),
        ("tuples++;Z N=0;", "tuples++;Z N=proper*ff;"),
    ]:
        assert src.count(a) == 1, a
        src = src.replace(a, b)
    return src

def run_one(exe, r, Q, L):
    p = subprocess.run([str(exe), str(r), str(Q), *map(str,L)],
                       capture_output=True, text=True)
    m = re.search(r"tuples=(\d+) coeffs=(\d+) neg=(\d+) bits=(\d+)", p.stdout)
    assert p.returncode in (0,1) and m, (p.returncode, p.stdout, p.stderr)
    n,c,k,b = map(int,m.groups())
    assert n == math.comb(Q+r,r-len(L)) and (k>0)==(p.returncode==1)
    return n,c,k,b

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rank", type=int, nargs="?", default=8)
    parser.add_argument("--workers", type=int, default=1)
    args = parser.parse_args()
    assert args.rank>=2 and args.workers>=1
    r = args.rank
    source = pinned(CPP)
    pinned(ADAPT)
    spec = importlib.util.spec_from_file_location("affine_adaptive", ROOT/ADAPT)
    adaptive = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(adaptive)
    leaves = adaptive.leaves(r)
    assert len(set(leaves))==len(leaves)
    cases = [(Q,L) for Q,L in leaves if len(L)>=2]
    assert all(len(L)<r for Q,L in cases), "all-low leaf needs separate univariate proof"
    with tempfile.TemporaryDirectory() as d:
        d=Path(d)
        for tag, text in [("raw",source),("proper",patch(source))]:
            f=d/(tag+".cpp")
            f.write_text(text)
            subprocess.run(["g++","-O3","-std=c++17",str(f),"-lgmpxx","-lgmp","-o",str(d/tag)],check=True)
        def run(case):
            Q,L=case
            raw=run_one(d/"raw",r,Q,L)
            repaired=run_one(d/"proper",r,Q,L) if raw[2] else None
            if repaired is not None:
                assert repaired[2]==0, (Q,L,raw,repaired)
            return Q,L,raw,repaired
        totals=collections.defaultdict(collections.Counter)
        repairs=[]
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as pool:
            for i,(Q,L,raw,fixed) in enumerate(pool.map(run,cases)):
                n,c,k,b=raw
                print(i,Q,L,raw,fixed,flush=True)
                for key in (0,len(L)):
                    totals[key].update(cases=1,tuples=n,coeffs=c,neg=k,negative_cases=int(k>0))
                if fixed is not None: repairs.append((Q,L,raw,fixed))
        if r==8:
            assert len(leaves)==484 and len(cases)==472
            assert totals[0]==dict(cases=472,tuples=2005953,coeffs=84522183,neg=34,negative_cases=2)
            assert [(Q,L,raw[2],fixed[1]) for Q,L,raw,fixed in repairs] == [
                (10,(6,9),7,893928),(11,(9,10),27,1500012)]
        print("PASS",r,len(leaves),dict(totals),"repairs",repairs,flush=True)

if __name__=="__main__":
    main()
