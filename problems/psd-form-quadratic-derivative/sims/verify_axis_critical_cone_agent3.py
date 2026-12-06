#!/usr/bin/env python3
"""Exact rank and positive-weight check for the critical PSD/SOS cone."""
from verify_axis_extension_agent3 import basis, evaluate, bareiss_solve
from verify_axis_quartic_agent3 import CERTS
from pathlib import Path
import json

def check(k, profiles):
    H=basis(k,k+13)
    omit={(1,)*k,(3,)+(1,)*(k-3)}
    assert omit <= H.keys()
    fs=[f for f in H if f not in omit]
    assert len(fs)==len(profiles) and fs[0]==(k,)
    def ev(f,v):
        return sum(c*evaluate(p,tuple(v)) for p,c in H[f].items())
    A=[[ev(f,v) for v in profiles] for f in fs]
    assert all(ev(f,v)==0 for f in omit for v in profiles)
    w=bareiss_solve(A,[-1]+[0]*(len(fs)-1))
    assert all(x>0 for x in w)
    print("PASS",k,"invertible rank",len(fs),"positive weights",len(w))

if __name__=="__main__":
    raw=json.loads(Path(__file__).with_name("axis-extension-profiles-agent3.json").read_text())
    for k in range(4,16):
        profiles=CERTS[k][1] if k in CERTS else raw[str(k)]
        check(k,profiles)
        evaluate.cache_clear()
