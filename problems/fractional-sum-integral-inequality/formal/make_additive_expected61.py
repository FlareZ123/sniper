#!/usr/bin/env python3
"""Independent expanded statement specification for AdditiveWindow61.

No Lean source is read. Logical contracts are written independently below;
arithmetic contracts come from the already frozen Python scalar checker.
Every chained comparison is expanded into all constituent comparisons.
"""
import ast
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SCALAR = ROOT / "additive_onset_constants61.py"
if not SCALAR.exists():
    SCALAR = ROOT.parent / "sims" / "additive_onset_constants61.py"
tree = ast.parse(SCALAR.read_text())
assignment = next(n for n in tree.body if isinstance(n, ast.Assign)
                  and any(isinstance(t, ast.Name) and t.id == "checks"
                          for t in n.targets))
checks = {key.value: value for key, value in
          zip(assignment.value.keys, assignment.value.values)}


def expr(node, nat=False):
    if isinstance(node, ast.Constant) and isinstance(node.value, int):
        return str(node.value) if nat else f"({node.value} : Rat)"
    if isinstance(node, ast.Call) and isinstance(node.func, ast.Name) and node.func.id == "F":
        assert len(node.args) == 2
        return f"({expr(node.args[0])} / {expr(node.args[1])})"
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
        return f"(-{expr(node.operand)})"
    if isinstance(node, ast.BinOp):
        op = {ast.Add: "+", ast.Sub: "-", ast.Mult: "*", ast.Div: "/", ast.Pow: "^"}[type(node.op)]
        return f"({expr(node.left)} {op} {expr(node.right, isinstance(node.op, ast.Pow))})"
    raise TypeError(ast.dump(node))


def propositions(node):
    assert isinstance(node, ast.Compare)
    operands = [node.left, *node.comparators]
    return [f"({expr(left)} { {ast.Eq: '=', ast.Lt: '<', ast.Gt: '>'}[type(op)] } {expr(right)})"
            for left, op, right in zip(operands, node.ops, operands[1:])]


groups = {
    "broad_coefficients": ["broad_Delta", "broad_B", "broad_W", "broad_C"],
    "broad_slope_and_root": ["broad_slope", "broad_slope_margin", "broad_X", "sqrt_twenty"],
    "early_sign": ["early_S", "early_V", "early_Q_factor", "early_Z"],
    "broad_endpoints": ["broad_g20", "broad_strong_slope", "broad_left", "broad_left_margin"],
    "small_coefficients": ["small_Delta", "small_C", "small_W", "small_slope", "small_X"],
    "moments": ["broad_Gamma", "broad_Sigma", "small_Gamma", "small_Sigma"],
    "left_kernel": ["sqrt_two", "log_two", "left_power", "left_kernel"],
    "right_kernel": ["sqrt_right_base", "right_log", "right_power"],
    "broad_remainder": ["broad_V", "broad_remainder"],
    "small_remainder": ["small_left_V", "small_right_V", "small_total_V", "small_remainder"],
    "small_endpoints": ["small_g20", "small_left"],
}
coverage = [key for keys in groups.values() for key in keys]
assert len(coverage) == 40 and len(set(coverage)) == 40 and set(coverage) == set(checks)

contracts = {
    "first_exists_window": """∀ (Bad : Nat → Prop) [DecidablePred Bad] (L U : Nat),
2 ≤ U → (∀ n : Nat, 2 ≤ n → n < L → ¬ Bad n) → Bad U →
∃ N : Nat, (2 ≤ N ∧ Bad N ∧ ∀ n : Nat, 2 ≤ n → n < N → ¬ Bad n) ∧ L ≤ N ∧ N ≤ U""",
    "candidate_indices": """∀ (J h epsilon : Nat), h ≤ J → epsilon ≤ 1 →
(∀ n : Nat, n ∈ List.range' (J - h + 1) (h + 1 + epsilon) ↔ J - h + 1 ≤ n ∧ n ≤ J + 1 + epsilon) ∧
(List.range' (J - h + 1) (h + 1 + epsilon)).Nodup ∧
(List.range' (J - h + 1) (h + 1 + epsilon)).length = h + 1 + epsilon ∧
(List.range' (J - h + 1) (h + 1 + epsilon)).length ≤ h + 2 ∧
(epsilon = 0 → (List.range' (J - h + 1) (h + 1 + epsilon)).length = h + 1) ∧
(epsilon = 1 → (List.range' (J - h + 1) (h + 1 + epsilon)).length = h + 2)""",
    "floor_cut_first_window": """∀ (Bad : Nat → Prop) [DecidablePred Bad] (Below : Nat → Prop) (J h epsilon : Nat),
h ≤ J → epsilon ≤ 1 → 2 ≤ J + 1 + epsilon →
(∀ n : Nat, 2 ≤ n → (Below n ↔ n ≤ J - h)) →
(∀ n : Nat, 2 ≤ n → Below n → ¬ Bad n) → Bad (J + 1 + epsilon) →
∃ N : Nat, (2 ≤ N ∧ Bad N ∧ ∀ n : Nat, 2 ≤ n → n < N → ¬ Bad n) ∧
J - h + 1 ≤ N ∧ N ≤ J + 1 + epsilon ∧
N ∈ List.range' (J - h + 1) (h + 1 + epsilon) ∧
(List.range' (J - h + 1) (h + 1 + epsilon)).length ≤ h + 2""",
}
for group, keys in groups.items():
    contracts[group] = " ∧ ".join(p for key in keys for p in propositions(checks[key]))
expected = {"AdditiveWindow61." + name: {"universes": [], "proposition": prop}
            for name, prop in contracts.items()}
assert len(expected) == 14
(ROOT / "AdditiveWindow61.expected.json").write_text(json.dumps(expected, indent=2, ensure_ascii=False) + "\n")
correspondence = {
    "analytic_source": "additive_onset_window61.md",
    "analytic_blob": "da1dfe5acdf34d86b01266060412ed17825d308d",
    "scalar_source": "additive_onset_constants61.py",
    "scalar_blob": "95c322b2fe08c3485c7adbe4330bcf8bd1b8ad2b",
    "formal_source": "AdditiveWindow61.lean",
    "expected_source": "AdditiveWindow61.expected.json",
    "construction": "Logical contracts are independently specified with FirstStrictFailure expanded. Scalar contracts are derived from Python AST, never from Lean source; all chained comparisons are expanded.",
    "logical_interpretation": {
        "Bad n": "The original strict failure L_n(a) > R_n(a).",
        "Below n": "n <= X(a)-h.",
        "J": "floor X(a), with h <= J.",
        "epsilon": "0 if X(a) is an integer; 1 otherwise. Thus ceil(X(a)+1)=J+1+epsilon.",
        "hfloor": "The exact integer-floor characterization Below n iff n <= J-h.",
        "candidate_list": "The duplicate-free inclusive integer interval [J-h+1,J+1+epsilon], with exact length h+1+epsilon <= h+2.",
    },
    "analytic_obligations_not_formalized": [
        "The original integrals and their exact discrepancy normalization.",
        "The one-sided remainder estimates and coefficient bounds.",
        "The convex comparison g and its real-valued endpoint signs.",
        "Real floor/ceiling construction, represented by the explicit abstract characterization.",
    ],
    "declaration_count": len(expected),
    "scalar_checks": len(coverage),
    "scalar_atomic_propositions": sum(len(propositions(checks[key])) for key in coverage),
    "groups": groups,
}
(ROOT / "AdditiveWindow61.correspondence.json").write_text(json.dumps(correspondence, indent=2, ensure_ascii=False) + "\n")
print(f"wrote {len(expected)} expanded contracts, covering all {len(coverage)} checks and {correspondence['scalar_atomic_propositions']} atomic scalar propositions")
