#!/usr/bin/env python3
"""Exact checks supporting the analytic critical4/5 dominance obstruction.

No finite computation is used to infer the graph theorem or the unrestricted
path frontier. Source P3 word: arXiv:2612.02800v1 Table3.
"""
from itertools import combinations
import json


def walk(word, observer, target):
    last = max(t for t, v in enumerate(word) if v == target)
    h = 0
    out = []
    for t, v in enumerate(word):
        h += -1 if v == observer else int(v == target and t != last)
        out.append(h)
    return out


def defect(word, observer, target):
    hs = walk(word, observer, target)
    mx = hs[-1]
    result = 0
    for t in range(len(word) - 1, -1, -1):
        mx = max(mx, hs[t])
        result += hs[t] if word[t] in (observer, target) else mx
    return result


def compressed_defect(word, observer, target):
    """Independent gap-count evaluation of the same exact identity."""
    ev = [(t + 1, v) for t, v in enumerate(word) if v in (observer, target)]
    target_last = max(t for t, v in ev if v == target)
    heights, h = [], 0
    for t, v in ev:
        h += -1 if v == observer else int(t != target_last)
        heights.append(h)
    suffix = heights[:]
    for k in range(len(ev) - 2, -1, -1):
        suffix[k] = max(suffix[k], suffix[k + 1])
    value = sum(heights) + (ev[0][0] - 1) * max(0, suffix[0])
    for k in range(len(ev) - 1):
        value += (ev[k + 1][0] - ev[k][0] - 1) * suffix[k]
    value += (len(word) - ev[-1][0]) * heights[-1]
    return value


def main():
    source = tuple(map(int, "12312323213311"))
    assert [source.count(i) for i in (1, 2, 3)] == [5, 4, 5]
    source_defects = {}
    for i, j in ((1, 2), (2, 1), (2, 3), (3, 2)):
        value = defect(source, i, j)
        assert value == compressed_defect(source, i, j)
        assert value <= 0
        source_defects[f"{i}->{j}"] = value
    source_reversals = {
        f"2->{j}": [t + 1 for t, h in enumerate(walk(source, 2, j)) if h > 0]
        for j in (1, 3)
    }
    assert any(source_reversals.values())
    assert max(t for ts in source_reversals.values() for t in ts) <= 15

    sharp = []
    for p in range(2, 21):
        word = (0,) * (p - 1) + (1,) * p + (2,) * (p * (p - 2)) + (0, 1)
        d01, d10 = defect(word, 0, 1), defect(word, 1, 0)
        assert (d01, d10) == (0, -3)
        assert d01 == compressed_defect(word, 0, 1)
        assert d10 == compressed_defect(word, 1, 0)
        t = max(t + 1 for t, h in enumerate(walk(word, 0, 1)) if h > 0)
        assert t == p * p - 1
        sharp.append({"p": p, "length": len(word), "last_positive_time": t})

    cases = events = 0
    for p in range(1, 9):
        for plus in combinations(range(2 * p), p):
            positive = set(plus)
            # The deleted target turn must occur after all retained target turns.
            for zero_slot in range(max(plus) + 1, 2 * p + 1):
                steps = [1 if k in positive else -1 for k in range(2 * p)]
                steps.insert(zero_slot, 0)
                hs, positives, h, x = [], [], 0, 0
                for step in steps:
                    h += step
                    x += int(step == 1)
                    hs.append(h)
                    positives.append(x)
                area = sum(hs)
                cases += 1
                for k, height in enumerate(hs, 1):
                    if height > 0:
                        events += 1
                        assert area - k >= 1 - p * p
                        x = positives[k - 1]
                        assert area - height * k >= height * height - p * p + 2 * x * (p - x)
                        assert area >= 2 * height * p - p * p
    print(json.dumps({
        "source_p3_defects": source_defects,
        "source_p3_positive_times": source_reversals,
        "sharp_edge_families": sharp,
        "compressed_edge_patterns": cases,
        "positive_event_checks": events,
        "quantitative_height_checks": events,
        "status": "PASS"
    }, indent=2))


if __name__ == "__main__":
    main()
