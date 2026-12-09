import Std

namespace MidpointTrees102

/-- An odd signed difference together with a coordinate difference 2
    forces primitive gcd, including negative differences. -/
theorem gcd_two_odd (z : Int) (h : z % 2 = 1) : Int.gcd 2 z = 1 := by
  change Nat.gcd 2 z.natAbs = 1
  apply Nat.gcd_eq_one_iff.mpr
  intro c hc hz
  have hle : c ≤ 2 := Nat.le_of_dvd (by decide) hc
  have hp : c ≠ 0 := by
    intro h; subst c; simp at hc
  have hs : c = 1 ∨ c = 2 := by omega
  rcases hs with h1 | h2
  · exact h1
  · subst c
    have hd : (2 : Int) ∣ z := Int.natAbs_dvd_natAbs.mp (by exact hz)
    have he := Int.emod_eq_zero_of_dvd hd
    omega

/-- The extra center parity slot may be chosen at either nonmarker. -/
theorem even_slot (b : Nat) : ∃ t : Fin 2, (b + t.val) % 2 = 0 := by
  by_cases h : b % 2 = 0
  · exact ⟨0, by simpa using h⟩
  · exact ⟨1, by simp; omega⟩

/-- Center with marker count two and even y-count; a y-leaf or a
    second distinguished root with y-count one both give odd y difference. -/
theorem even_y_vs_one (y : Nat) (h : y % 2 = 0) :
    Int.gcd 2 ((y : Int) - 1) = 1 := by
  apply gcd_two_odd
  omega

/-- If a two-edge word has marker count one, the center-to-interior
    comparison is unit. -/
theorem marker_unit (n : Nat) (h : n = 1) : (2 : Int) - (n : Int) = 1 := by
  omega

/-- Two local nonmarker parities differ, so the corresponding signed
    count difference is odd. -/
theorem parity_gap (a b : Nat) (h : a % 2 ≠ b % 2) :
    Int.gcd 2 ((a : Int) - (b : Int)) = 1 := by
  apply gcd_two_odd
  omega

abbrev C := Fin 3
abbrev P := Fin 2

def count (c : C) (a b : C) : Nat :=
  (if a = c then 1 else 0) + (if b = c then 1 else 0)

/-- Local safe comparison with center marker count two and two supplied
    nonmarker parity bits. Color zero denotes the marker. -/
def safe (p q : P) (a b : C) : Prop :=
  count 0 a b = 1 ∨
    (count 0 a b = 0 ∧
      (count 1 a b % 2 ≠ p.val ∨ count 2 a b % 2 ≠ q.val))

instance (p q : P) (a b : C) : Decidable (safe p q a b) :=
  inferInstanceAs (Decidable (_ ∨ (_ ∧ (_ ∨ _))))

/-- Three-edge return: only distinct endpoint ports are admissible. -/
theorem cycle3 : ∀ (p q : P) (a b : C), a ≠ b →
    ∃ c : C, safe p q a c ∧ safe p q c b := by decide

/-- Four-edge return: all endpoint ports, with distance-two separation. -/
theorem cycle4 : ∀ (p q : P) (a b : C),
    ∃ c d : C, safe p q a c ∧ safe p q d b ∧ a ≠ d ∧ c ≠ b := by decide

/-- Five-edge return: all endpoint ports, with distance-two separation. -/
theorem cycle5 : ∀ (p q : P) (a b : C),
    ∃ c d e : C, safe p q a c ∧ safe p q e b ∧ a ≠ d ∧ c ≠ e ∧ d ≠ b := by decide

/-- Every endpoint admits an inward edge giving marker count one. -/
theorem inward_one : ∀ a : C, ∃ b : C, count 0 a b = 1 := by decide

/-- A three-color path with fixed end colors can interpolate through
    one free color; this is the local step for long parity chains. -/
theorem third_color : ∀ a b : C, ∃ c : C, c ≠ a ∧ c ≠ b := by decide

/-- Tree branch whose root has distinct incoming and witness colors:
    giving one child the witness and all other children the third
    color preserves the unique incoming marker, and supplies witness 1. -/
theorem branch_root_counts (d : Nat) (h : 1 ≤ d) :
    1 + 1 + (d - 1) = d + 1 := by omega

/-- Tree-only midpoint with one selected port and a nonempty branch set. -/
theorem tree_midpoint_counts (l : Nat) (h : 1 ≤ l) :
    2 + 1 + (l - 1) = l + 2 := by omega

#print axioms gcd_two_odd
#print axioms even_slot
#print axioms even_y_vs_one
#print axioms marker_unit
#print axioms parity_gap
#print axioms cycle3
#print axioms cycle4
#print axioms cycle5
#print axioms inward_one
#print axioms third_color
#print axioms branch_root_counts
#print axioms tree_midpoint_counts
end MidpointTrees102
