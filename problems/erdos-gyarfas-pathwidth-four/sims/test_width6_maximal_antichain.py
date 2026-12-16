#!/usr/bin/env python3
"""Full-universe differential test for the maximal rare-pivot index."""
import pathlib
import subprocess
import tempfile
from width6_signature_count import B, pcode, path_records, signatures

HERE = pathlib.Path(__file__).resolve().parent
paths = path_records()
sigs, _ = signatures(paths)
info = {
    pcode(path): (path[2] | (1 << path[0]) | (1 << path[1]), path[3] + 2)
    for path in paths
}
min_extra = [10**9] * 64
for mask, cost in info.values():
    for used in range(64):
        if not (mask & used):
            min_extra[used] = min(min_extra[used], cost)

expected = set()
for profile, count in sigs.items():
    if count == 0:
        continue
    used = cost = 0
    for code in profile:
        mask, weight = info[code]
        used |= mask
        cost += weight
    if count == 3 or min_extra[used] > B - cost:
        expected.add(profile)

assert len(sigs) == 184411
assert len(expected) == 166695
assert {k: sum(len(p) == k for p in expected) for k in (1, 2, 3)} == {
    1: 2505, 2: 125190, 3: 39000
}

payload = [str(len(sigs))]
payload.extend(str(len(p)) + (" " + " ".join(map(str, p)) if p else "")
               for p in sigs)
payload.append(str(len(expected)))
payload.extend(str(len(p)) + " " + " ".join(map(str, p))
               for p in sorted(expected))
data = "\n".join(payload) + "\n"

with tempfile.TemporaryDirectory() as tmp:
    exe = pathlib.Path(tmp) / "check"
    subprocess.run([
        "g++", "-std=c++17", "-O2", "-Wall", "-Wextra", "-Werror",
        "-pedantic", "-I", str(HERE),
        str(HERE / "test_width6_maximal_antichain.cpp"), "-o", str(exe)
    ], check=True)
    subprocess.run([str(exe)], input=data, text=True, check=True)
print("signature universe:", len(sigs), "maximal profiles:", len(expected))
