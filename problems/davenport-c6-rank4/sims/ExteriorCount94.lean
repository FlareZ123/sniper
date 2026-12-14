import Std.Tactic

/-! Independent degree-two count-grid obstruction for the mixed-row critical
triple. This file checks the binary gap table, the exact integer dual rows,
and the resulting generic field contradictions. The finite-characteristic
symmetrization and Fourier interpretation are proved in the manuscript. -/
namespace ExteriorCount94
set_option linter.unusedVariables false

def types : List Nat := List.range' 4 12
def dot (g w : Nat) : Bool := ((List.range 4).countP (fun i => g.testBit i && w.testBit i)) % 2 == 1
def gap (E : List Nat) (w : Nat) : Int :=
  (types.filter (fun g => !E.contains g && dot g w)).foldl
    (fun s g => s + (if [6,7].contains g then -1 else 1)) 0
def mask (E : List Nat) (w : Nat) : Nat :=
  ((E.zipIdx).filter (fun (g,_) => dot g w)).foldl (fun s (_,i) => s + 2^i) 0
def minGaps (E : List Nat) : List Int :=
  (List.range 8).map (fun m => ((List.range 16).filter (fun w => mask E w == m)).foldl
    (fun s w => min s (gap E w)) 100)

theorem gapTable : minGaps [4,5,8] = [0,3,3,2,1,2,2,1] ∧
    minGaps [4,8,5] = [0,3,1,2,3,2,2,1] := by decide

open Lean.Grind
variable {F : Type} [Field F]

-- The three groups of possibly unavailable grid rows are mutually exclusive.
theorem missingGroups (a : F) (h2 : (2:F) ≠ 0) (h3 : (3:F) ≠ 0) (h4 : (4:F) ≠ 0)
    (ha : a ≠ 0) (hb : a ≠ 1) :
    ¬ ((a = -1 ∨ 3*a = 2) ∧ (2*a = 1)) ∧
    ¬ ((a = -1 ∨ 3*a = 2) ∧ (3*a = 1 ∨ a = 2)) ∧
    ¬ ((2*a = 1) ∧ (3*a = 1 ∨ a = 2)) := by grind

-- columns: [(0, 0, 0), (0, 0, 2), (0, 1, 1), (0, 2, 0), (3, 0, 0), (4, 0, 1), (4, 1, 0), (5, 0, 0), (6, 0, 0), (7, 0, 1), (7, 1, 0)]

-- case5_1: weighted RHS = 1; exact integer dual of the 11 columns.
theorem case5_1 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : F)
    (h2 : (2:F) ≠ 0) (h3 : (3:F) ≠ 0)
    (h4 : (1 : F) * x0 + (9 : F) * x1 + (9 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (-3 : F) * x5 + (-3 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (-3 : F) * x9 + (-3 : F) * x10 = 1)
    (h5 : (1 : F) * x0 + (1 : F) * x1 + (-3 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (1 : F) * x5 + (-3 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (1 : F) * x9 + (-3 : F) * x10 = 0)
    (h6 : (1 : F) * x0 + (9 : F) * x1 + (3 : F) * x2 + (1 : F) * x3 + (-1 : F) * x4 + (-3 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (3 : F) * x9 + (1 : F) * x10 = 0)
    (h7 : (1 : F) * x0 + (9 : F) * x1 + (3 : F) * x2 + (1 : F) * x3 + (-1 : F) * x4 + (3 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (-3 : F) * x9 + (-1 : F) * x10 = 0)
    (h8 : (1 : F) * x0 + (1 : F) * x1 + (1 : F) * x2 + (1 : F) * x3 + (1 : F) * x4 + (-1 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (-1 : F) * x8 + (-1 : F) * x9 + (-1 : F) * x10 = 0)
    (h9 : (1 : F) * x0 + (1 : F) * x1 + (-1 : F) * x2 + (1 : F) * x3 + (-1 : F) * x4 + (1 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (-1 : F) * x9 + (1 : F) * x10 = 0)
    (h10 : (1 : F) * x0 + (1 : F) * x1 + (-1 : F) * x2 + (1 : F) * x3 + (-1 : F) * x4 + (-1 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (1 : F) * x9 + (-1 : F) * x10 = 0)
    (h11 : (1 : F) * x0 + (9 : F) * x1 + (-3 : F) * x2 + (1 : F) * x3 + (1 : F) * x4 + (3 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (-1 : F) * x8 + (3 : F) * x9 + (-1 : F) * x10 = 0)
    : False := by
  grind

-- case5_2: weighted RHS = -2; exact integer dual of the 11 columns.
theorem case5_2 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : F)
    (h2 : (2:F) ≠ 0) (h3 : (3:F) ≠ 0)
    (h4 : (1 : F) * x0 + (9 : F) * x1 + (9 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (-3 : F) * x5 + (-3 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (-3 : F) * x9 + (-3 : F) * x10 = 1)
    (h5 : (1 : F) * x0 + (9 : F) * x1 + (9 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (3 : F) * x5 + (3 : F) * x6 + (-1 : F) * x7 + (-1 : F) * x8 + (3 : F) * x9 + (3 : F) * x10 = 0)
    (h6 : (1 : F) * x0 + (1 : F) * x1 + (3 : F) * x2 + (9 : F) * x3 + (-1 : F) * x4 + (-1 : F) * x5 + (-3 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (1 : F) * x9 + (3 : F) * x10 = 0)
    (h7 : (1 : F) * x0 + (1 : F) * x1 + (3 : F) * x2 + (9 : F) * x3 + (-1 : F) * x4 + (1 : F) * x5 + (3 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (-1 : F) * x9 + (-3 : F) * x10 = 0)
    (h8 : (1 : F) * x0 + (1 : F) * x1 + (-3 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (1 : F) * x5 + (-3 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (1 : F) * x9 + (-3 : F) * x10 = 0)
    (h9 : (1 : F) * x0 + (9 : F) * x1 + (-9 : F) * x2 + (9 : F) * x3 + (-1 : F) * x4 + (3 : F) * x5 + (-3 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (-3 : F) * x9 + (3 : F) * x10 = 0)
    (h10 : (1 : F) * x0 + (9 : F) * x1 + (-9 : F) * x2 + (9 : F) * x3 + (-1 : F) * x4 + (-3 : F) * x5 + (3 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (3 : F) * x9 + (-3 : F) * x10 = 0)
    (h11 : (1 : F) * x0 + (9 : F) * x1 + (3 : F) * x2 + (1 : F) * x3 + (-1 : F) * x4 + (-3 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (3 : F) * x9 + (1 : F) * x10 = 0)
    (h12 : (1 : F) * x0 + (9 : F) * x1 + (3 : F) * x2 + (1 : F) * x3 + (-1 : F) * x4 + (3 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (-3 : F) * x9 + (-1 : F) * x10 = 0)
    (h13 : (1 : F) * x0 + (1 : F) * x1 + (1 : F) * x2 + (1 : F) * x3 + (1 : F) * x4 + (-1 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (-1 : F) * x8 + (-1 : F) * x9 + (-1 : F) * x10 = 0)
    (h14 : (1 : F) * x0 + (1 : F) * x1 + (-1 : F) * x2 + (1 : F) * x3 + (-1 : F) * x4 + (1 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (-1 : F) * x9 + (1 : F) * x10 = 0)
    (h15 : (1 : F) * x0 + (9 : F) * x1 + (-3 : F) * x2 + (1 : F) * x3 + (1 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (-3 : F) * x9 + (1 : F) * x10 = 0)
    : False := by
  grind

-- case5_3: weighted RHS = -1; exact integer dual of the 11 columns.
theorem case5_3 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : F)
    (h2 : (2:F) ≠ 0) (h3 : (3:F) ≠ 0)
    (h4 : (1 : F) * x0 + (9 : F) * x1 + (9 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (-3 : F) * x5 + (-3 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (-3 : F) * x9 + (-3 : F) * x10 = 1)
    (h5 : (1 : F) * x0 + (1 : F) * x1 + (3 : F) * x2 + (9 : F) * x3 + (-1 : F) * x4 + (-1 : F) * x5 + (-3 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (1 : F) * x9 + (3 : F) * x10 = 0)
    (h6 : (1 : F) * x0 + (1 : F) * x1 + (3 : F) * x2 + (9 : F) * x3 + (-1 : F) * x4 + (1 : F) * x5 + (3 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (-1 : F) * x9 + (-3 : F) * x10 = 0)
    (h7 : (1 : F) * x0 + (1 : F) * x1 + (-3 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (-1 : F) * x5 + (3 : F) * x6 + (-1 : F) * x7 + (-1 : F) * x8 + (-1 : F) * x9 + (3 : F) * x10 = 0)
    (h8 : (1 : F) * x0 + (1 : F) * x1 + (1 : F) * x2 + (1 : F) * x3 + (1 : F) * x4 + (-1 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (-1 : F) * x8 + (-1 : F) * x9 + (-1 : F) * x10 = 0)
    (h9 : (1 : F) * x0 + (1 : F) * x1 + (-1 : F) * x2 + (1 : F) * x3 + (-1 : F) * x4 + (1 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (-1 : F) * x9 + (1 : F) * x10 = 0)
    (h10 : (1 : F) * x0 + (1 : F) * x1 + (-1 : F) * x2 + (1 : F) * x3 + (-1 : F) * x4 + (-1 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (1 : F) * x9 + (-1 : F) * x10 = 0)
    (h11 : (1 : F) * x0 + (9 : F) * x1 + (-3 : F) * x2 + (1 : F) * x3 + (1 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (-3 : F) * x9 + (1 : F) * x10 = 0)
    : False := by
  grind
-- columns: [(0, 0, 0), (0, 0, 2), (0, 1, 1), (0, 2, 0), (2, 0, 1), (2, 1, 0), (3, 0, 0), (5, 0, 0), (6, 0, 0), (7, 0, 1), (7, 1, 0)]

-- case8_1: weighted RHS = 1; exact integer dual of the 11 columns.
theorem case8_1 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : F)
    (h2 : (2:F) ≠ 0) (h3 : (3:F) ≠ 0)
    (h4 : (1 : F) * x0 + (9 : F) * x1 + (9 : F) * x2 + (9 : F) * x3 + (-3 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (-3 : F) * x9 + (-3 : F) * x10 = 1)
    (h5 : (1 : F) * x0 + (9 : F) * x1 + (9 : F) * x2 + (9 : F) * x3 + (-3 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (-1 : F) * x7 + (-1 : F) * x8 + (3 : F) * x9 + (3 : F) * x10 = 0)
    (h6 : (1 : F) * x0 + (1 : F) * x1 + (-3 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (1 : F) * x9 + (-3 : F) * x10 = 0)
    (h7 : (1 : F) * x0 + (1 : F) * x1 + (-3 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (-1 : F) * x7 + (-1 : F) * x8 + (-1 : F) * x9 + (3 : F) * x10 = 0)
    (h8 : (1 : F) * x0 + (9 : F) * x1 + (3 : F) * x2 + (1 : F) * x3 + (-3 : F) * x4 + (-1 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (3 : F) * x9 + (1 : F) * x10 = 0)
    (h9 : (1 : F) * x0 + (9 : F) * x1 + (3 : F) * x2 + (1 : F) * x3 + (-3 : F) * x4 + (-1 : F) * x5 + (-1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (-3 : F) * x9 + (-1 : F) * x10 = 0)
    (h10 : (1 : F) * x0 + (1 : F) * x1 + (-1 : F) * x2 + (1 : F) * x3 + (1 : F) * x4 + (-1 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (-1 : F) * x9 + (1 : F) * x10 = 0)
    (h11 : (1 : F) * x0 + (1 : F) * x1 + (-1 : F) * x2 + (1 : F) * x3 + (1 : F) * x4 + (-1 : F) * x5 + (-1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (1 : F) * x9 + (-1 : F) * x10 = 0)
    : False := by
  grind

-- case8_2: weighted RHS = 2; exact integer dual of the 11 columns.
theorem case8_2 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : F)
    (h2 : (2:F) ≠ 0) (h3 : (3:F) ≠ 0)
    (h4 : (1 : F) * x0 + (9 : F) * x1 + (9 : F) * x2 + (9 : F) * x3 + (-3 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (-3 : F) * x9 + (-3 : F) * x10 = 1)
    (h5 : (1 : F) * x0 + (1 : F) * x1 + (3 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (3 : F) * x5 + (-1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (1 : F) * x9 + (3 : F) * x10 = 0)
    (h6 : (1 : F) * x0 + (1 : F) * x1 + (-3 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (1 : F) * x9 + (-3 : F) * x10 = 0)
    (h7 : (1 : F) * x0 + (9 : F) * x1 + (-9 : F) * x2 + (9 : F) * x3 + (-3 : F) * x4 + (3 : F) * x5 + (-1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (-3 : F) * x9 + (3 : F) * x10 = 0)
    (h8 : (1 : F) * x0 + (9 : F) * x1 + (3 : F) * x2 + (1 : F) * x3 + (-3 : F) * x4 + (-1 : F) * x5 + (-1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (-3 : F) * x9 + (-1 : F) * x10 = 0)
    (h9 : (1 : F) * x0 + (1 : F) * x1 + (-1 : F) * x2 + (1 : F) * x3 + (1 : F) * x4 + (-1 : F) * x5 + (-1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (1 : F) * x9 + (-1 : F) * x10 = 0)
    : False := by
  grind

-- case8_3: weighted RHS = 3; exact integer dual of the 11 columns.
theorem case8_3 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : F)
    (h2 : (2:F) ≠ 0) (h3 : (3:F) ≠ 0)
    (h4 : (1 : F) * x0 + (9 : F) * x1 + (9 : F) * x2 + (9 : F) * x3 + (-3 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (-3 : F) * x9 + (-3 : F) * x10 = 1)
    (h5 : (1 : F) * x0 + (9 : F) * x1 + (9 : F) * x2 + (9 : F) * x3 + (-3 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (-1 : F) * x7 + (-1 : F) * x8 + (3 : F) * x9 + (3 : F) * x10 = 0)
    (h6 : (1 : F) * x0 + (1 : F) * x1 + (3 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (3 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (-1 : F) * x9 + (-3 : F) * x10 = 0)
    (h7 : (1 : F) * x0 + (1 : F) * x1 + (-3 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (1 : F) * x7 + (1 : F) * x8 + (1 : F) * x9 + (-3 : F) * x10 = 0)
    (h8 : (1 : F) * x0 + (1 : F) * x1 + (-3 : F) * x2 + (9 : F) * x3 + (1 : F) * x4 + (-3 : F) * x5 + (1 : F) * x6 + (-1 : F) * x7 + (-1 : F) * x8 + (-1 : F) * x9 + (3 : F) * x10 = 0)
    (h9 : (1 : F) * x0 + (9 : F) * x1 + (-9 : F) * x2 + (9 : F) * x3 + (-3 : F) * x4 + (3 : F) * x5 + (-1 : F) * x6 + (-1 : F) * x7 + (1 : F) * x8 + (3 : F) * x9 + (-3 : F) * x10 = 0)
    (h10 : (1 : F) * x0 + (9 : F) * x1 + (3 : F) * x2 + (1 : F) * x3 + (-3 : F) * x4 + (-1 : F) * x5 + (-1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (-3 : F) * x9 + (-1 : F) * x10 = 0)
    (h11 : (1 : F) * x0 + (1 : F) * x1 + (-1 : F) * x2 + (1 : F) * x3 + (1 : F) * x4 + (-1 : F) * x5 + (-1 : F) * x6 + (1 : F) * x7 + (-1 : F) * x8 + (1 : F) * x9 + (-1 : F) * x10 = 0)
    : False := by
  grind

#print axioms gapTable
#print axioms missingGroups
#print axioms case5_1
#print axioms case5_2
#print axioms case5_3
#print axioms case8_1
#print axioms case8_2
#print axioms case8_3

end ExteriorCount94
