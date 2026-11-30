"""Independent count-only audit; no graph or orientation enumeration."""
from functools import lru_cache
import json
from pathlib import Path


@lru_cache(None)
def partition_count(total, bound):
    if total == 0:
        return 1
    if total < 0 or bound <= 0:
        return 0
    bound = min(total, bound)
    return (
        partition_count(total, bound - 1)
        + partition_count(total - bound, bound)
    )


expected50 = [590, 1675, 3941, 8617, 17790, 10708, 13241, 15784,
              18339, 20909, 23497, 26107, 28744, 31413]
counts50 = {}
largest_order = 0
for k in range(4, 18):
    C = k * (k - 1)
    count = 0
    for r in range((2 * k if k <= 8 else 9) + 1):
        for B in range(1, 2 * k + 2 - r):
            lower = max(B, k * k - B - 2 * r)
            count += max(0, C - lower) * partition_count(r, B)
            if lower < C:
                largest_order = max(largest_order, C - 1 + B + r)
    counts50[k] = count
assert list(counts50.values()) == expected50

counts4 = {}
for k in (3, 4, 5):
    C = k * (k - 1)
    count = 0
    if k == 3:
        d = 4
        for P in range(1, C):
            count += partition_count(d, min(P, P + 2 * d - k * k))
    for d in range(k + 2, 2 * k + 2):
        upper = min(C - 1, (d * (k - 1) - 1) // (d - k))
        for P in range(1, upper + 1):
            count += partition_count(d, min(P, P + 2 * d - k * k))
    counts4[k] = count
assert list(counts4.values()) == [53, 153, 64]

result = {
    "method": "Restricted partition-number recurrence; no individual graph, score vector, or orientation was generated.",
    "agent50_counts": counts50,
    "agent50_total": sum(counts50.values()),
    "agent50_largest_order": largest_order,
    "agent4_counts": counts4,
    "agent4_total": sum(counts4.values()),
    "historical_agent15_reported_count_sum_only": sum([201, 1799, 15483, 117899, 845066]),
}
Path("/workspace/scratch/546933faaf60/multipartite-certificate-count-audit.json").write_text(
    json.dumps(result, indent=2) + "\n"
)
print(json.dumps(result, indent=2))
