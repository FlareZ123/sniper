#!/usr/bin/env python3
"""Independent regression for all 18 projective directions in PR #6603."""
from __future__ import annotations

import ast
import sys
from pathlib import Path

source_path = Path(sys.argv[1])
source = source_path.read_text(encoding="utf-8")
tree = ast.parse(source, filename=str(source_path))

support_node = next(
    node.value
    for node in tree.body
    if isinstance(node, ast.Assign)
    and any(isinstance(target, ast.Name) and target.id == "X" for target in node.targets)
)
support = ast.literal_eval(support_node)
assert len(support) == 21 and len(set(support)) == 21
points_on_y7 = sorted((x, y) for x, y in support if y == 7)
assert points_on_y7 == [
    (1, 7), (2, 7), (4, 7), (7, 7), (8, 7),
    (9, 7), (10, 7), (14, 7), (16, 7),
]

projection_node = next(
    node for node in tree.body
    if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef)) and node.name == "proj"
)
namespace = {"p": 17}
module = ast.Module(body=[projection_node], type_ignores=[])
exec(compile(module, str(source_path), "exec"), namespace)
project = namespace["proj"]

max_line = max_origin = max_top6 = max_pair_energy = 0
for direction in range(18):
    bins = [sum(project(direction, point) == t for point in support) for t in range(17)]
    max_line = max(max_line, max(bins))
    max_origin = max(max_origin, bins[0])
    gains = []
    for t, multiplicity in enumerate(bins):
        for _ in range(3):
            value = multiplicity if t == 0 else multiplicity - 1
            while value > 0:
                gains.append(value)
                value -= 2
    max_top6 = max(max_top6, sum(sorted(gains, reverse=True)[:6]))
    energy = sum(
        (multiplicity + (t == 0)) * (multiplicity + (t == 0) - 1) // 2
        for t, multiplicity in enumerate(bins)
    )
    max_pair_energy = max(max_pair_energy, energy)

observed = (max_line, max_origin, max_top6, max_pair_energy)
expected = (9, 3, 42, 48)
vertical_probe = project(17, (10, 7))
print(f"support_size={len(support)} points_on_y_eq_7={points_on_y7}")
print(f"project(17, (10, 7))={vertical_probe}; expected=7")
print(f"observed_(max_line,origin,top6,pair_energy)={observed}; expected={expected}")

failures = []
if vertical_probe != 7:
    failures.append("direction 17 must be the y projection; returning x duplicates direction 0")
if observed != expected:
    failures.append("the all-direction profile statistics do not match the exact 18-direction values")
if failures:
    raise SystemExit("\n".join(failures))
