#!/usr/bin/env python3
"""Replay finite ordinary Kneser tail certificates, standard library only."""
import importlib.util
import json
from pathlib import Path
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location(
    "local_retention", HERE / "local-retention-kneser-agent17.py")
loc = importlib.util.module_from_spec(spec)
spec.loader.exec_module(loc)
data = json.loads((HERE / "small-rank-tail-agent17.json").read_text())
expected = {5: [13,14,15], 6: [15,16,17], 7: [18], 8: [20],
            9: [22,23], 10: [25], 11: [27]}
used = set()
for k in range(5,12):
    n0 = loc.j.threshold(k)
    assert loc.j.lower(k,n0)
    direct = new = 0
    failed = []
    for n in range(n0,5*k):
        ok,_ = loc.j.cert(loc.j.K(k,n))
        if ok:
            direct += 1
        elif f"{k},{n}" in data:
            assert loc.replay(k,n,data[f"{k},{n}"])
            used.add(f"{k},{n}")
            new += 1
        else:
            failed.append(n)
    assert failed == expected[k]
    print(k,n0,direct,new,failed)
assert used == set(data)
