#!/usr/bin/env python3
"""Generate one literal Std-only Erdős matrix certificate for Agent43.

Reads, but never changes, the independent exact checker and the previously
audited semantic Lean source.  A return-profile hook captures the checker's
literal construction after all its assertions have passed.  Generated Lean
proofs use kernel-reduced `decide`, never an executable-only decision tactic.
Run this file without arguments from any working directory.
"""
from __future__ import annotations

from fractions import Fraction
from hashlib import sha256
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations
from math import lcm
from pathlib import Path
import json
import sys


ROOT = Path(__file__).resolve().parent
CHECKER = ROOT / "continuant_independent_review43.py"
SEMANTIC = ROOT / "ErdosSemantic43.lean"
SEMANTIC_SHA256 = "85a280e3bdd62d5bbcd57e5b7b3abb500e19f54fdc72372cb8062cc3de62b6b0"


def rat(a: Fraction) -> str:
    return f"({a.numerator} / {a.denominator} : Rat)"


def match_table(name: str, values: list[str], result: str) -> str:
    lines = [f"def {name} (i : Fin 39) : {result} :=", "  match i.val with"]
    lines += [f"  | {i} => {value}" for i, value in enumerate(values)]
    lines.append("  | _ => 0")
    return "\n".join(lines) + "\n"


def main() -> None:
    checker_bytes = CHECKER.read_bytes()
    semantic_bytes = SEMANTIC.read_bytes()
    assert sha256(semantic_bytes).hexdigest() == SEMANTIC_SHA256
    spec = spec_from_file_location("independent_replay43_for_witness", CHECKER)
    assert spec is not None and spec.loader is not None
    checker = module_from_spec(spec)
    spec.loader.exec_module(checker)
    capture: dict = {}

    def profile(frame, event, result):
        if event == "return" and frame.f_code is checker.check.__code__:
            capture.update(frame.f_locals)

    previous_profile = sys.getprofile()
    sys.setprofile(profile)
    try:
        result = checker.check(3, [1, 1, 1], "single", alphabet=1)
    finally:
        sys.setprofile(previous_profile)

    assert CHECKER.read_bytes() == checker_bytes
    assert SEMANTIC.read_bytes() == semantic_bytes
    assert result["order"] == 39
    assert capture["word"] == [16, 16, 16]
    rowpot = capture["rowpot"]
    colpot = capture["colpot"]
    support = [sorted(row) for row in capture["support"]]
    sigma = capture["explicit"]
    rows = capture["rows"]
    denominator = capture["denominator"]
    assert denominator == 167646992351207040
    assert sum(map(len, support)) == 640
    witness_coordinates = [(13, 13), (17, 28), (38, 23)]
    witness_denominators = [rows[i][j].denominator for i, j in witness_coordinates]
    assert lcm(*witness_denominators) == denominator
    assert not any(v.denominator == denominator for row in rows for v in row.values())
    assert rows[22][0] - rows[19][0] == Fraction(1, 12192)
    assert rows[26][0] - rows[24][0] == -Fraction(1, 765)

    appendix = """

/-!
One literal instance of Agent43's single-edge construction: m=3, q=1,
digit word [1,1,1], continuant word [16,16,16], and matrix order 39.
The definitions below contain only literal tables and ordinary rational
arithmetic. Every finite check is proved by kernel-reduced `decide`.
The preceding semantic source is included byte-for-byte unchanged.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ErdosWitness43

open ErdosSemantic43

"""
    appendix += match_table("rowPotential", [rat(v) for v in rowpot], "Rat") + "\n"
    appendix += match_table("columnPotential", [rat(v) for v in colpot], "Rat") + "\n"
    appendix += "def support (i j : Fin 39) : Bool :=\n  match i.val with\n"
    for i, neighbors in enumerate(support):
        labels = ", ".join(map(str, neighbors))
        appendix += f"  | {i} => ([{labels}] : List Nat).contains j.val\n"
    appendix += "  | _ => false\n\n"
    appendix += """def matrix (i j : Fin 39) : Rat :=
  if support i j then rowPotential i + columnPotential j else 0

"""
    appendix += match_table("permutation", [str(v) for v in sigma], "Fin 39") + "\n"
    appendix += f"def denominator : Nat := {denominator}\n\n"
    appendix += """theorem row_potentials_positive :
    ∀ i : Fin 39, 0 < rowPotential i := by decide +kernel

theorem column_potentials_positive :
    ∀ j : Fin 39, 0 < columnPotential j := by decide +kernel

theorem positive_extension :
    ∀ i j : Fin 39, 0 < rowPotential i + columnPotential j := by
  intro i j
  have hr := row_potentials_positive i
  have hc := column_potentials_positive j
  grind

theorem rows_one :
    ∀ i : Fin 39, sumFin (fun j => matrix i j) = 1 := by decide +kernel

theorem columns_one :
    ∀ j : Fin 39, sumFin (fun i => matrix i j) = 1 := by decide +kernel

theorem supported_permutation : Permutes permutation := by
  unfold Permutes
  decide +kernel

theorem permutation_supported :
    ∀ i : Fin 39, matrix i (permutation i) ≠ 0 := by decide +kernel

theorem entry_shape :
    ∀ i j : Fin 39, matrix i j = 0 ∨
      matrix i j = rowPotential i + columnPotential j := by
  intro i j
  unfold matrix
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- No matrix hypotheses are assumed: all finite data are literal and every
certificate premise was proved above. The universal diagonal bound follows
from the previously audited theorem, without enumerating permutations. -/
theorem literal_matrix_isErdos :
    IsErdos matrix ∧ FrobeniusSq matrix = Diagonal matrix permutation :=
  additive_potential_isErdos matrix rowPotential columnPotential
    rows_one columns_one positive_extension entry_shape
    permutation supported_permutation permutation_supported

/-- Literal continuant witnesses taken from unchanged anchor-column entries. -/
theorem continuant_entry_witnesses :
    matrix 22 0 - matrix 19 0 = (1 / 12192 : Rat) ∧
    matrix 26 0 - matrix 24 0 = -(1 / 765 : Rat) := by decide +kernel

theorem common_denominator :
    ∀ i j : Fin 39, (matrix i j).den ∣ denominator := by decide +kernel

/-- No individual entry has the entire matrix lcd. These three actual entry
denominators have exactly that lcm and therefore witness minimality. -/
theorem three_entry_denominators :
    Nat.lcm (Nat.lcm (matrix 13 13).den (matrix 17 28).den)
      (matrix 38 23).den = denominator := by decide +kernel

/-- The literal integer is a positive common multiple of every reduced entry
denominator and divides every other common multiple: it is the actual lcd. -/
theorem exact_lcd :
    0 < denominator ∧
    (∀ i j : Fin 39, (matrix i j).den ∣ denominator) ∧
    (∀ d : Nat, (∀ i j : Fin 39, (matrix i j).den ∣ d) → denominator ∣ d) := by
  refine ⟨by decide +kernel, common_denominator, ?_⟩
  intro d hd
  rw [← three_entry_denominators]
  exact Nat.lcm_dvd (Nat.lcm_dvd (hd 13 13) (hd 17 28)) (hd 38 23)

#print axioms literal_matrix_isErdos
#print axioms continuant_entry_witnesses
#print axioms exact_lcd

end ErdosWitness43
"""
    output = semantic_bytes + appendix.encode()
    lean_path = ROOT / "ErdosWitness43.lean"
    lean_path.write_bytes(output)
    assert lean_path.read_bytes().startswith(semantic_bytes)

    E = "ErdosWitness43.matrix"
    S = "ErdosSemantic43.sumFin"
    P = "ErdosWitness43.permutation"
    F = f"{S} (fun i => {S} (fun j => {E} i j * {E} i j))"
    def diagonal(p):
        return f"{S} (fun i => {E} i ({p} i))"
    def perm(p):
        return f"((List.finRange 39).map {p}).Perm (List.finRange 39)"
    ds = (f"((∀ i j : Fin 39, 0 ≤ {E} i j) ∧ "
          f"(∀ i : Fin 39, {S} (fun j => {E} i j) = 1) ∧ "
          f"(∀ j : Fin 39, {S} (fun i => {E} i j) = 1))")
    upper = f"(∀ tau : Fin 39 → Fin 39, {perm('tau')} → {diagonal('tau')} ≤ {F})"
    attained = f"(∃ tau : Fin 39 → Fin 39, {perm('tau')} ∧ {diagonal('tau')} = {F})"
    expected = {
        "ErdosWitness43.literal_matrix_isErdos":
            f"({ds} ∧ {upper} ∧ {attained}) ∧ {F} = {diagonal(P)}",
        "ErdosWitness43.continuant_entry_witnesses":
            f"{E} 22 0 - {E} 19 0 = (1 / 12192 : Rat) ∧ {E} 26 0 - {E} 24 0 = -(1 / 765 : Rat)",
        "ErdosWitness43.exact_lcd":
            f"0 < ({denominator} : Nat) ∧ (∀ i j : Fin 39, ({E} i j).den ∣ {denominator}) ∧ (∀ d : Nat, (∀ i j : Fin 39, ({E} i j).den ∣ d) → {denominator} ∣ d)",
    }
    (ROOT / "ErdosWitness43-expected.json").write_text(json.dumps(expected, indent=2, ensure_ascii=False)+"\n")
    payload = {
        "construction": result,
        "continuant_word": capture["word"],
        "row_potentials": [str(v) for v in rowpot],
        "column_potentials": [str(v) for v in colpot],
        "support": support,
        "permutation": sigma,
        "least_common_denominator": denominator,
        "lcd_witness_coordinates": witness_coordinates,
        "lcd_witness_denominators": witness_denominators,
        "literal_rows": [{str(j): str(value) for j, value in sorted(row.items())} for row in rows],
        "independent_checker_sha256": sha256(checker_bytes).hexdigest(),
        "unchanged_semantic_sha256": SEMANTIC_SHA256,
        "generated_lean_sha256": sha256(output).hexdigest(),
        "formal_status": "Generated; independent audit is recorded separately in ErdosWitness43-audit-summary.json.",
    }
    (ROOT / "ErdosWitness43-data.json").write_text(json.dumps(payload, indent=2)+"\n")
    print(json.dumps({
        "order": 39, "edges": 640, "lcd": denominator,
        "lcd_witness_coordinates": witness_coordinates,
        "lcd_witness_denominators": witness_denominators,
        "lean_bytes": len(output),
        "lean_sha256": sha256(output).hexdigest(),
        "checker_unchanged": True, "semantic_unchanged": True,
        "formal_status": "Generated; see the separately recorded exact-source audit."
    }, indent=2))


if __name__ == "__main__":
    main()
