"""Audit full d=10 replay, or audit the committed canonical certificate."""
import pathlib
import re
import sys
PAT = re.compile(r"PASS d=10 t=(\d+) nonreal=(\d+) (sturm|grid)")
expected = {t: (4, "sturm") if t <= 5 else (2, "grid") for t in range(3,894,2)}
seen = {}
for path in sys.argv[1:]:
    for line in pathlib.Path(path).read_text().splitlines():
        m = PAT.fullmatch(line)
        if m:
            t, n, kind = int(m[1]), int(m[2]), m[3]
            assert t not in seen, ("duplicate", t)
            seen[t] = n, kind
assert seen == expected, ("coverage mismatch", sorted(expected.keys() - seen.keys()), sorted(seen.keys() - expected.keys()))
print("PASS: 446 distinct exact cases, 444 grid and 2 Sturm")
