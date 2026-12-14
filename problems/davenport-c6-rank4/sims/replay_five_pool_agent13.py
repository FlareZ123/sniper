#!/usr/bin/env python3
"""Pinned five-pool certificate and independent literal witness verification."""
import hashlib
import itertools
import json
import os
from pathlib import Path
import subprocess

source = Path(__file__).resolve().with_name("five_pool_capacity_agent13.js")
data = source.read_bytes()
assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest() == "ce8e29d75dc2afbf220ae4e9a0a6cda6effcdf6e"
process = subprocess.run(["node", str(source), "--witnesses"], capture_output=True, text=True, timeout=120, check=True)
witnesses = json.loads(process.stdout)
cases = {
    "I": ([1,5,25,31,30], [4,6,8,10,14], 7),
    "II": ([1,5,25,106,105], [4,6,8,10,14], 7),
    "III": ([1,5,25,46,105], [4,6,8,10,14], 7),
    "IV": ([1,5,25,46,26], [4,6,8,10,12], 5),
}
seen = set()
for witness in witnesses:
    name, masses, counts = witness["case"], witness["N"], witness["counts"]
    assert name in cases and len(masses) == len(counts) == 5
    assert all(type(n) is int and 0 <= n <= 2 for n in masses)
    assert all(type(c) is int and 0 <= c <= 2*n+2 for c,n in zip(counts,masses))
    labels, binary, bound = cases[name]
    assert 0 < sum(counts) < 38 and sum(masses) > bound
    assert all(sum(c*((y//(5**j))%5) for c,y in zip(counts,labels)) % 5 == 0 for j in range(4))
    quotient = 0
    for c,g in zip(counts,binary):
        if c % 2:
            quotient ^= g//2
    assert quotient == 0
    free = any(c % 2 or 0 < c < 2*n+2 for c,n in zip(counts,masses))
    full = sum(c == 2*n+2 for c,n in zip(counts,masses))
    assert free or full % 2 == 0
    key = (name,tuple(masses))
    assert key not in seen
    seen.add(key)
expected = {(name, masses) for name,(_,_,bound) in cases.items()
            for masses in itertools.product(range(3),repeat=5) if sum(masses)>bound}
assert seen == expected and len(seen) == 159
output = Path(os.environ["SNIPER_REPLAY_OUT"])
output.mkdir(parents=True, exist_ok=True)
(output/"five-pool-witnesses.json").write_text(json.dumps(witnesses,indent=2)+"\n")
summary = {"status":"PASS","witnesses":len(seen),"per_case":{name:sum(n==name for n,_ in seen) for name in cases},"independent_python_witness_check":True}
(output/"five-pool-summary.json").write_text(json.dumps(summary,indent=2)+"\n")
print(json.dumps(summary))
