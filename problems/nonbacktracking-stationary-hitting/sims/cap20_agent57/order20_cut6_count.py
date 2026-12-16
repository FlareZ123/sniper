"""Bound the exact port-core case count before launching cut-six certificates."""
from order20_balanced_ports import complements, cross_graphs, parts
import json
from pathlib import Path

profiles = tuple(parts(6, 3))
left = {}
right = {}
counts = []
for a in profiles:
    left[str(a)] = complements(a)
    print("LEFT", a, len(left[str(a)]), flush=True)
for k in (2, 4, 6):
    total = 0
    rows = []
    for q in range((6+k-8)//2+1):
        for b in parts(6-q, 3):
            key = str((k, q, b))
            right[key] = complements(b, k, q)
            print("RIGHT", k, q, b, len(right[key]), flush=True)
            for a in profiles:
                cols = b+((q,) if q else ())
                crosses = sum(1 for _ in cross_graphs(a, cols))
                cnt = len(left[str(a)])*len(right[key])*crosses
                total += cnt
                rows.append(dict(a=a, b=b, q=q, count=cnt, crosses=crosses))
    counts.append(dict(k=k, count=total, branches=rows))
    print("TOTAL", k, total, flush=True)
(Path(__file__).resolve().parent / "order20_cut6_cores.json").write_text(json.dumps(
    dict(left=left, right=right, counts=counts), separators=(",", ":")))
print("ALL", sum(x["count"] for x in counts), flush=True)
