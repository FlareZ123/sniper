#!/usr/bin/env python3
"""Complete width-13 square rook rank certificate, using the width-12 DP."""
from itertools import combinations_with_replacement
from pathlib import Path
import importlib.util
import subprocess
import tempfile

N=13
HERE=Path(__file__).resolve().parent
SRC=HERE/"rook-square-weighted-agent26.py"
spec=importlib.util.spec_from_file_location("rook_weighted",SRC)
mod=importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)

def residue_check(w):
    T,b=divmod(w,N)
    T+=1
    baseline=sum(max(0,T-i+(i>=N-b)) for i in range(N))
    count=feasible=0
    best=-1
    for r in range(N):
        vals=[v for v in range(-N,N+1) if v%N==r]
        for p in combinations_with_replacement(vals,N-1):
            x=b-sum(p)
            if not -N<=x<=N:
                continue
            a=sorted((*p,x))
            count+=1
            if any(2*N*sum(a[-s:])>2*s*b+(2*N-1)*s*(N-s)+1
                   for s in range(1,N+1)):
                continue
            feasible+=1
            best=max(best,sum(max(0,v-i+T) for i,v in enumerate(a)))
    assert best==baseline
    return count,feasible,best

if __name__=="__main__":
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/"certificate")
        subprocess.run(["g++","-std=c++20","-O3",str(SRC.with_suffix(".cpp")),
                        "-o",exe],check=True)
        remain=mod.certify(N,300,exe)
    expected={47:(38,11,10),59:(38,13,15),71:(38,13,21),83:(38,11,28)}
    assert len(remain)==4
    seen=set()
    for d,full,e,loss,r in remain:
        x=full[0]
        assert x in expected and x not in seen
        seen.add(x)
        assert d==1716+x
        assert full==(x,*range(130,-14,-13))
        assert e==1 and len(loss)==12 and not any(loss)
        assert 0<=r<N
    assert seen==set(expected)
    # The paper proves that any actual violation forces all high rows
    # constant, and that column residue multiplicities are class invariants.
    # A simultaneous transposed exception therefore needs 12 congruent
    # entries in the anomalous row; exhaust those rows exactly.
    for w,result in expected.items():
        got=residue_check(w)
        assert got==result,(w,got,result)
        print("transpose residue",w,got)
    print("PASS: all width-13 rank bounds, including transpose exceptions.")
