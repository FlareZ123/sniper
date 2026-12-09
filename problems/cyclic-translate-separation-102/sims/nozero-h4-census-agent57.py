#!/usr/bin/env python3
"""Exhaust all translation-normalized four-high-point profiles with no uncovered point."""
import concurrent.futures
import itertools
import json
import pathlib
import subprocess
import sys
import time

N = 102
TOTAL = 41675
SHARDS = 48
root = pathlib.Path(__file__).resolve().parent
shard = int(sys.argv[1])
workers = int(sys.argv[2]) if len(sys.argv) > 2 else 3
if not 0 <= shard < SHARDS:
    raise ValueError("invalid shard")
cases = []
for tail in itertools.combinations(range(1, N), 3):
    H = (0,) + tail
    if H == min(tuple(sorted((x-y)%N for x in H)) for y in H):
        cases.append(H)
assert len(cases) == TOTAL
start = TOTAL * shard // SHARDS
end = TOTAL * (shard+1) // SHARDS
def run(H):
    p = subprocess.run([str(root/"highvar"), "-1", "0", *map(str,H)],
                       capture_output=True, text=True, timeout=600)
    return H, p.returncode, p.stdout, p.stderr
counts = {}
t = time.monotonic()
done = 0
with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
    for H, rc, out, err in pool.map(run, cases[start:end]):
        if rc != 0 or "RESULT UNSAT" not in out or "CAPPED" in out or "FOUND" in out:
            print("FAIL", H, rc, out, err, flush=True)
            raise SystemExit(1)
        fields = out.strip().split()[2:]
        for f in fields:
            k,v = f.split("=")
            counts[k] = counts.get(k,0)+int(v)
        done += 1
        if done % 50 == 0:
            print("PROGRESS", shard, done, counts["nodes"], round(time.monotonic()-t,1), flush=True)
assert done == end-start
record = dict(shard=shard, start=start, end=end, done=done, result="UNSAT", counts=counts)
pathlib.Path("h4-"+str(shard)+".json").write_text(json.dumps(record, sort_keys=True)+"\n")
print("COMPLETE", json.dumps(record,sort_keys=True), flush=True)
