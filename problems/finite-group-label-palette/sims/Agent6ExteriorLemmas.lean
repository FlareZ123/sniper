import Std

namespace Agent6Exterior

abbrev mod4 (n : Nat) := n % 4

/-- The exact local properness test for the even C-relay tester.
    x is the pre-existing branch contribution at the root; e is the
    center's negative-loop indicator; u,v,w,z are the four edge bits.
    The passive ab edge has no comparison, while ra, bc, cr are genuine. -/
abbrev cTester (x e u v w z : Nat) : Prop :=
  let y := mod4 (1 + u + w)
  mod4 (x + y + 2 * (1 + e)) ≠ mod4 (1 + u + v + 2 * e) ∧
  mod4 (2 - v + z) ≠ mod4 (1 + z + w) ∧
  mod4 (1 + z + w) ≠ mod4 (x + y + 2 * (1 + e))

/-- The tester admits a proper extension exactly when the old branch
    contributes an odd residue. This is exhaustive over all 128 choices
    of x, e and the four edge bits, checked by Lean's kernel reduction. -/
theorem cTester_exact : ∀ (x : Fin 4) (e : Fin 2),
    (∃ u v w z : Fin 2, cTester x.val e.val u.val v.val w.val z.val) ↔ x.val ≠ 2 := by
  decide

/-- Charge data for the root-matching case omitted by the written L-tester
    branch of the even articulation reduction. All fields are mod 2. -/
structure BranchCharge where
  k : Nat
  d : Nat
  edgeCount : Nat
  colorSum : Nat
  passiveSign : Nat
  negativeLoops : Nat
  positiveLoops : Nat
  passiveAtRoot : Bool
  deriving DecidableEq, Repr

abbrev alpha (b : BranchCharge) := (b.colorSum + b.passiveSign + b.negativeLoops) % 2
abbrev beta (b : BranchCharge) := (b.edgeCount + b.colorSum + b.passiveSign + b.positiveLoops) % 2

def oddBranch : BranchCharge :=
  { k := 3, d := 2, edgeCount := 4, colorSum := 0, passiveSign := 1,
    negativeLoops := 1, positiveLoops := 0, passiveAtRoot := true }

def evenBranch : BranchCharge :=
  { k := 2, d := 2, edgeCount := 3, colorSum := 0, passiveSign := 1,
    negativeLoops := 1, positiveLoops := 0, passiveAtRoot := false }

theorem root_matching_charge_witness :
    oddBranch.k % 2 = 1 ∧ evenBranch.k % 2 = 0 ∧
    oddBranch.d = 2 ∧ evenBranch.d = 2 ∧
    alpha oddBranch = 0 ∧ beta oddBranch = 1 ∧
    alpha evenBranch = 0 ∧ beta evenBranch = 0 ∧
    oddBranch.passiveAtRoot = true ∧ evenBranch.passiveAtRoot = false ∧
    (alpha oddBranch + alpha evenBranch) % 2 = 0 ∧
    (beta oddBranch + beta evenBranch) % 2 = 1 := by
  decide

/-- The support is a 4-cycle and a triangle sharing only r=0. -/
def supportEdges : List (Nat × Nat) :=
  [(0,1), (1,2), (2,3), (0,3), (0,4), (0,5), (4,5)]

def bags : List (List Nat) := [[0,1,2], [0,2,3], [0,4,5]]

def bagContains (i v : Nat) : Prop := v ∈ (bags.getD i [])

def bagIndices (v : Nat) : List Nat :=
  (List.range 3).filter (fun i => decide (bagContains i v))

def covered (e : Nat × Nat) : Prop :=
  ∃ i ∈ List.range 3, e.1 ∈ (bags.getD i []) ∧ e.2 ∈ (bags.getD i [])

def connectedStar (xs : List Nat) : Prop :=
  ∀ i ∈ xs, ∀ j ∈ xs, i = j ∨ i = 0 ∨ j = 0

theorem support_edges_covered : ∀ e ∈ supportEdges, covered e := by
  decide

theorem bag_running_intersection : ∀ v < 6, connectedStar (bagIndices v) := by
  decide

theorem bag_width_two : ∀ i ∈ List.range 3, (bags.getD i []).length ≤ 3 := by
  decide

theorem root_matching_edges_are_disjoint :
    (0 : Nat) ≠ 4 ∧ 0 ≠ 5 ∧ 3 ≠ 4 ∧ 3 ≠ 5 := by
  decide

end Agent6Exterior
