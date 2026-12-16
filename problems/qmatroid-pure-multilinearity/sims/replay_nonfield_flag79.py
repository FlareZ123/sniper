#!/usr/bin/env python3
"""Replay the complete A79 simultaneous-hyperplane census."""
import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
import subprocess

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("orbits")
    parser.add_argument("pack")
    parser.add_argument("output", type=Path)
    parser.add_argument("--workers", type=int, default=5)
    opts = parser.parse_args()
    assert opts.workers >= 1
    orbits, pack = str(Path(opts.orbits).resolve()), str(Path(opts.pack).resolve())
    opts.output.mkdir(parents=True, exist_ok=True)
    tasks = []
    hashes = [
        "49522de682edc354dcfe6ae955f4b90caa7b0d7cfc2ccbe41f6dd301ad3a1c28",
        "864728f4e3ac5af0eb7943c0318999a1456db5e7449a4c569fe6b3fd1c24caee",
    ]
    for typ, n, raw, order in [(0, 1068, 106056, 108), (1, 5850, 102024, 18)]:
        x = subprocess.run([orbits, str(typ)], capture_output=True, check=True)
        (opts.output / f"orbits-{typ}.txt").write_bytes(x.stdout)
        (opts.output / f"orbits-{typ}.err").write_bytes(x.stderr)
        assert sha256(x.stdout).hexdigest() == hashes[typ]
        rows = [list(map(int, line.split())) for line in x.stdout.splitlines()]
        assert len(rows) == n and sum(row[1] for row in rows) == raw
        for i, row in enumerate(rows):
            assert len(row) == 10 and row[0] == i and row[1]*row[2] == order
            a, b = row[3:5]
            c = next(v for v in row[5:] if v != a ^ b)
            tasks.append((typ, a, b, c))
    assert len(set(tasks)) == len(tasks) == 6918

    def run(batch):
        i, group = batch
        inp = "".join(" ".join(map(str, key)) + "\n" for key in group)
        x = subprocess.run([pack], input=inp, text=True, capture_output=True, check=True)
        (opts.output / f"pack-{i:04d}.txt").write_text(x.stdout)
        (opts.output / f"pack-{i:04d}.err").write_text(x.stderr)
        rows = [tuple(map(int, l.split()[1:])) for l in x.stdout.splitlines()
                if l.startswith("summary ")]
        assert len(rows) == len(group)
        assert all(len(r) == 10 and r[:4] == key and r[-1] == 0
                   for r, key in zip(rows, group))
        assert not any(l.startswith("survivor ") for l in x.stdout.splitlines())
        return rows

    batches = list(enumerate(tasks[i:i+50] for i in range(0, len(tasks), 50)))
    rows = []
    with ThreadPoolExecutor(max_workers=opts.workers) as pool:
        for i, result in enumerate(pool.map(run, batches)):
            rows.extend(result)
            if (i+1) % 10 == 0:
                print(f"{len(rows)}/{len(tasks)} tasks", flush=True)
    assert Counter(row[:4] for row in rows) == Counter(tasks)
    totals = [
        (429950795, 5170412, 535389, 4471440, 10154555, 0),
        (2347182844, 26328102, 2929881, 22643673, 52228709, 0),
    ]
    for typ in range(2):
        actual = tuple(map(sum, zip(*(r[4:] for r in rows if r[0] == typ))))
        assert actual == totals[typ], (typ, actual)
        print(typ, actual)
    summary = "".join("summary " + " ".join(map(str, r)) + "\n" for r in sorted(rows))
    (opts.output / "summary.txt").write_text(summary)
    assert sha256(summary.encode()).hexdigest() == (
        "54770c0e8fe148a5828ec9c92a3db5d69c2426480a7944c785e91610b9f8cf9c")
    print("All 6918 tasks; 3535098 hyperplanes; zero survivors.")

if __name__ == "__main__":
    main()
