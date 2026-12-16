#!/usr/bin/env python3
"""Independent checker of the original n=2000 literal partition statement."""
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

    # Check only the original finite statement here, not consequences of
    # auxiliary price/CRT theorems. A failed derived diagnostic must not
    # invalidate a partition of the stated problem.
    assert data["n"] == 2000
    pairs = [tuple(x) for x in data["pairs"]]
    assert len({d for a, d in pairs}) == len(pairs), "moduli are not distinct"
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
    assert len(nine) == 4, f"expected exactly four nine-hit rows, got {len(nine)}"

    ds = [d for a, d in pairs]
    high4 = [d for (a, d), k in zip(pairs, lengths) if d > 500 and k == 4]
    derived = {
        "four_nine_hit_moduli_in_201_222": all(201 <= d <= 222 for d in nine),
        "all_moduli_223_374_present": set(range(223, 375)).issubset(ds),
        "high_four_hit_count_93_or_94": len(high4) in (93, 94),
        "all_223_500_present_if_H93": len(high4) != 93 or set(range(223, 501)).issubset(ds),
        "H94_middle_and_high_restrictions": len(high4) != 94 or (
            set(range(223, 400)).issubset(ds)
            and set(range(501, 551)).issubset(ds)
            and not any(618 <= d <= 629 for d in ds)
            and sum(d not in ds for d in range(400, 501)) <= 1
        ),
        "no_moduli_630_666": not any(630 <= d <= 666 for d in ds),
        "extreme_moduli": 201 <= min(ds) <= 219 and 593 <= max(ds) <= 629,
        "extreme_ratio": 211 * max(ds) >= 555 * min(ds),
    }
    hist = {k: lengths.count(k) for k in range(4, 10) if k in lengths}
    print(json.dumps({
        "status": "independent-literal-witness-verified",
        "rows": len(pairs), "hit_histogram": hist,
        "nine_hit_moduli": sorted(nine), "high_four_hit_rows": len(high4),
        "min_modulus": min(ds), "max_modulus": max(ds),
        "derived_necessary_conditions": derived,
    }, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
