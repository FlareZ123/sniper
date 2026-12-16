#!/usr/bin/env python3
"""Replay a selected complete stabilizer-order stratum from relative83 output.
Usage: replay_relative83.py PACK_EXEC RELATIVE_LOG RELATIVE_DIR OUTPUT_DIR WORKERS
All per-class rows are checked before printing the aggregate.
"""
import concurrent.futures
import pathlib
import subprocess
import sys
import time

pack, census, relative, output, workers = sys.argv[1:]
pack = str(pathlib.Path(pack).resolve())
relative = pathlib.Path(relative)
output = pathlib.Path(output)
output.mkdir(parents=True, exist_ok=True)
rows = [line.split() for line in open(census) if line.startswith("B ")]
rows.sort(key=lambda row: -int(row[4]))
expected = [line.split() for line in open(census) if line.startswith("TOTAL ")]
assert len(expected) == 1
assert len(rows) == int(expected[0][1])
assert len({row[1] for row in rows}) == len(rows)
assert sum(int(row[11]) for row in rows) == int(expected[0][2])
assert sum(int(row[12]) for row in rows) == int(expected[0][3])

def run(row):
    idx, b, n = row[1], row[6:11], int(row[12])
    start = time.monotonic()
    path = output / (idx + ".log")
    with path.open("w") as f, (output / (idx + ".err")).open("w") as e:
        proc = subprocess.run([pack, "pack", *b, str(relative / (idx + ".tsv")),
                               "0", str(n)], stdout=f, stderr=e)
    assert proc.returncode == 0
    lines = path.read_text().splitlines()
    rr = [line.split() for line in lines if line and line[0].isdigit()]
    wit = [line for line in lines if line.startswith("WITNESS")]
    assert len(rr) == n and [int(z[0]) for z in rr] == list(range(n))
    assert all(len(z) == 10 or (len(z) == 2 and z[1] == "COLLISION") for z in rr)
    sums = [sum(int(z[i]) for z in rr if len(z) == 10) for i in range(1,10)]
    collisions = sum(z[-1] == "COLLISION" for z in rr)
    print(idx, " ".join(row[2:]), "collision", collisions, "sums", *sums,
          "witnesses", len(wit), "sec", round(time.monotonic()-start,2), flush=True)
    return int(row[3]), int(row[11]), n, collisions, sums, len(wit)

with concurrent.futures.ThreadPoolExecutor(max_workers=int(workers)) as executor:
    results = list(executor.map(run, rows))
for k in range(3):
    chosen = [z for z in results if z[0] == k]
    print("AGGREGATE", k, len(chosen), sum(z[1] for z in chosen),
          sum(z[2] for z in chosen), sum(z[3] for z in chosen),
          *[sum(z[4][i] for z in chosen) for i in range(9)],
          sum(z[5] for z in chosen), flush=True)
