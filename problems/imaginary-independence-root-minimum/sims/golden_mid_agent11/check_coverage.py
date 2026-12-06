#!/usr/bin/env python3
"""Check exact stage completion record (not a substitute for C++ replay)."""
import json
from pathlib import Path
rows=json.loads(Path(__file__).with_name("coverage.json").read_text())
assert len(rows)==5
seen=0
tot=[0]*8
for row in rows:
    m=int(row["mask"],16)
    assert m.bit_count()==row["count"] and not seen&m
    seen|=m
    tot=[a+b for a,b in zip(tot,row["totals"])]
assert seen==(1<<2925)-1
assert tot==[5056573016,389679,26012305,116225319,36121576042,7209572645,9640,143639]
print("COMPLETE DISJOINT COVERAGE",seen.bit_count(),"bases; counters",tot)
