#!/usr/bin/env python3
"""Diagnostic check of the new d>=2 contact construction; not a proof.

Pure Python, no downloads or external dependencies.  Exact integer labels are
checked independently of floating point containment residuals.
"""

import json
import math
from pathlib import Path


def dot(u, v):
    return sum(a * b for a, b in zip(u, v))


def solve4(matrix, rhs):
    a = [list(row) + [value] for row, value in zip(matrix, rhs)]
    for j in range(4):
        pivot = max(range(j, 4), key=lambda k: abs(a[k][j]))
        a[j], a[pivot] = a[pivot], a[j]
        assert abs(a[j][j]) > 1e-14
        divisor = a[j][j]
        a[j] = [v / divisor for v in a[j]]
        for k in range(4):
            if k != j:
                factor = a[k][j]
                a[k] = [v - factor * w for v, w in zip(a[k], a[j])]
    return tuple(row[-1] for row in a)


def row(n, m, k, h):
    theta = math.tau * k / n
    phi = theta - math.tau * h / m
    return (math.cos(theta), math.sin(theta), math.cos(phi), math.sin(phi))


def certificate(n, m):
    d = math.gcd(n, m)
    a, b = n // d, m // d
    assert d >= 2 and a >= 2 and b >= 2
    choices = [(i, j, b * j - a * i)
               for i in range(1, b // 2 + 1)
               for j in range(1, a // 2 + 1)
               if abs(b * j - a * i) == 1]
    assert len(choices) == 1, (n, m, choices)
    i, j, sign = choices[0]
    if a >= 3 and b >= 3:
        assert 2 * i < b and 2 * j < a
    ell = d * a * b
    alpha, beta, gamma = math.pi / d, math.pi / d - math.tau * j / n, math.tau / ell
    denominator = math.cos(beta) - math.cos(alpha) * math.cos(gamma)
    t = (1 - math.cos(gamma)) / denominator
    r = (math.cos(beta) - math.cos(alpha)) / denominator
    assert t > 0 and r > 0
    x = (t * math.cos(alpha), t * math.sin(alpha), r, 0.0)
    labels = [(0, 0), (j, i), (a, b), (a - j, b - i)]
    rows = {(k, h): row(n, m, k, h) for k in range(n) for h in range(m)}
    expected = set(labels)
    slack = {label: 1 - dot(p, x) for label, p in rows.items()}
    assert max(abs(slack[label]) for label in labels) < 1e-12
    inactive_min = min(s for label, s in slack.items() if label not in expected)
    assert inactive_min > 1e-10, (n, m, inactive_min)
    if a >= 3 and b >= 3:
        assert len({k for k, h in labels}) == len({h for k, h in labels}) == 4
    else:
        # Drop v, retaining exactly three labels distinct in each coordinate.
        delta = solve4([rows[label] for label in labels], [0, -1, 0, 0])
        caps = [1.0]
        for part in (slice(0, 2), slice(2, 4)):
            norm_delta = math.hypot(*delta[part])
            if norm_delta:
                caps.append(math.hypot(*x[part]) / (2 * norm_delta))
        caps.extend(s / (2 * dot(rows[label], delta))
                    for label, s in slack.items()
                    if label not in expected and dot(rows[label], delta) > 0)
        epsilon = min(caps) / 10
        y = tuple(u + epsilon * v for u, v in zip(x, delta))
        retained = labels[:1] + labels[2:]
        assert len({k for k, h in retained}) == len({h for k, h in retained}) == 3
        assert math.hypot(*y[:2]) > 0 and math.hypot(*y[2:]) > 0
        assert max(abs(1 - dot(rows[label], y)) for label in retained) < 1e-12
        assert min(1 - dot(p, y) for label, p in rows.items() if label not in retained) > 1e-13
    return {"n": n, "m": m, "d": d, "a": a, "b": b, "i": i, "j": j,
            "sigma": sign, "contacts": min(4, a + 1, b + 1),
            "smallest_inactive_slack": inactive_min}


def main():
    checked = []
    for n in range(3, 81):
        for m in range(3, 81):
            d = math.gcd(n, m)
            if d >= 2 and n // d >= 2 and m // d >= 2:
                checked.append(certificate(n, m))
    report = {"status": "PASS", "scope": "diagnostic only; not a proof dependency",
              "range": "3 <= n,m <= 80; gcd >= 2; neither side count divides the other",
              "pairs": len(checked), "three_contact_pairs": sum(c["contacts"] == 3 for c in checked),
              "four_contact_pairs": sum(c["contacts"] == 4 for c in checked),
              "smallest_inactive_slack": min(c["smallest_inactive_slack"] for c in checked),
              "cases": checked}
    path = Path(__file__).with_suffix(".json")
    path.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k != "cases"}, indent=2))


if __name__ == "__main__":
    main()
