#!/usr/bin/env python3
"""All-rank width-14 certificate; final analytic step is in the manuscript."""
from pathlib import Path
import importlib.util
import subprocess
import tempfile

N=14
SRC=Path(__file__).resolve().with_name("rook-square-weighted-agent26.py")
spec=importlib.util.spec_from_file_location("rook_weighted",SRC)
mod=importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)

if __name__=="__main__":
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/"certificate")
        subprocess.run(["g++","-std=c++20","-O3",str(SRC.with_suffix(".cpp")),
                        "-o",exe],check=True)
        remain=mod.certify(N,400,exe)
    expected={51,64,77,90,103}
    assert len(remain)==len(expected)
    seen=set()
    for d,full,e,loss,r in remain:
        x=full[0]
        assert x in expected and x not in seen
        seen.add(x)
        assert d==(N-1)*N*(N-2)+x
        assert full==(x,*range(N*(N-3),-N-1,-N))
        assert e==1 and len(loss)==N-1 and not any(loss)
        assert 0<=r<N
    assert seen==expected
    print("PASS: only five one-anomalous-row patterns; analytic transpose lemma excludes all.")
