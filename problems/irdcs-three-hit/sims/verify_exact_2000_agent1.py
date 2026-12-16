#!/usr/bin/env python3
"""Independent literal-row checker for an Agent1 n=2000 SAT witness."""
import argparse
import json
from pathlib import Path


def main():
    p = argparse.ArgumentParser()
    p.add_argument("report")
    args = p.parse_args()
    data = json.loads(Path(args.report).read_text())
    if data.get("status") != "literal-witness-verified":
        print("No literal witness was produced; this is not an UNSAT or nonexistence conclusion.")
        return 2
    assert data["n"] == 2000
    pairs = [tuple(x) for x in data["pairs"]]
    assert len({d for a, d in pairs}) == len(pairs)
    cover = [0] * 2001
    lengths = []
    for a, d in pairs:
        assert d > 1 and 1 <= a <= d
        xs = list(range(a, 2001, d))
        assert 4 <= len(xs) <= 9
        lengths.append(len(xs))
        for x in xs:
            cover[x] += 1
    bad = [x for x in range(1, 2001) if cover[x] != 1]
    assert not bad, f"exact partition fails at {bad[:20]}"
    nine = [d for (a, d), k in zip(pairs, lengths) if k == 9]
    high4 = [d for (a, d), k in zip(pairs, lengths) if d > 500 and k == 4]
    ds = [d for a, d in pairs]
    assert len(nine) == 4 and all(201 <= d <= 222 for d in nine)
    assert set(range(223, 375)).issubset(ds)
    assert len(high4) in (93, 94)
    if len(high4) == 93:
        assert set(range(223, 501)).issubset(ds)
    else:
        assert set(range(223, 400)).issubset(ds)
        assert set(range(501, 551)).issubset(ds)
        assert not any(618 <= d <= 629 for d in ds)
        assert sum(d not in ds for d in range(400, 501)) <= 1
    assert not any(630 <= d <= 666 for d in ds)
    assert 201 <= min(ds) <= 219 and 593 <= max(ds) <= 629
    assert 211 * max(ds) >= 555 * min(ds)
    hist = {k: lengths.count(k) for k in range(4, 10) if k in lengths}
    assert hist.get(9, 0) == 4
    print(json.dumps({
        "status": "independent-literal-witness-verified",
        "rows": len(pairs), "hit_histogram": hist,
        "nine_hit_moduli": sorted(nine), "high_four_hit_rows": len(high4),
        "min_modulus": min(ds), "max_modulus": max(ds),
        "ratio_check": f"211*{max(ds)} >= 555*{min(ds)}",
    }, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
