import Std

namespace CheegerActiveStar27

/- Exact integer columns for the continuous weighted core of the active-Q
   star construction. The analytic passage from these half-grid columns to
   arbitrary real weights is explained in the companion note. This module
   does not introduce graph definitions or claim a formal graph theorem. -/

def incidenceTwice (a j : Nat) : Int :=
  min (6 * (a : Int))
    (min (2 * (j : Int)) ((j : Int) + (a : Int) * ((a : Int) - 1)))

def sizeTwice (a z j : Nat) : Int :=
  4 * (a : Int) + (j : Int) + 2 * (z : Int)

def cutTwice (a z j : Nat) : Int :=
  6 * (a : Int) + 3 * (j : Int) + 12 * (z : Int)
    - 2 * incidenceTwice a j - 2 * (z : Int) * (j : Int)

def CoreColumn (a : Fin 5) (z : Fin 2) (j : Fin 13) : Prop :=
  let w := sizeTwice a.val z.val j.val
  let d := cutTwice a.val z.val j.val
  min w (30 - w) ≤ d ∧
    (z.val = 1 → 12 ≤ d + max (w - 15) 0)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem all_130_core_columns :
    ∀ a : Fin 5, ∀ z : Fin 2, ∀ j : Fin 13, CoreColumn a z j := by
  unfold CoreColumn
  decide

theorem core_column_expansion (a : Fin 5) (z : Fin 2) (j : Fin 13) :
    min (sizeTwice a.val z.val j.val)
        (30 - sizeTwice a.val z.val j.val) ≤
      cutTwice a.val z.val j.val := by
  exact (all_130_core_columns a z j).1

theorem core_column_mass (a : Fin 5) (z : Fin 2) (j : Fin 13)
    (hz : z.val = 1) :
    12 ≤ cutTwice a.val z.val j.val +
      max (sizeTwice a.val z.val j.val - 15) 0 := by
  exact (all_130_core_columns a z j).2 hz

/- After multiplication by r, the error in ideal size is at most
   (k-r)J+rL. Multiplication of the extra cut J+L by k pays this error
   whenever r≤k, which is exactly the range h=r/k≤1. -/
theorem active_star_error_budget (k r j l : Nat) (hrk : r ≤ k) :
    (k - r) * j + r * l ≤ k * (j + l) := by
  calc
    (k - r) * j + r * l ≤ k * j + k * l :=
      Nat.add_le_add
        (Nat.mul_le_mul_right j (Nat.sub_le k r))
        (Nat.mul_le_mul_right l hrk)
    _ = k * (j + l) := by rw [Nat.mul_add]

/- Both transfer lemmas are homogeneous in an arbitrary integer scale.
   In the graph application:
     actual=r|S|, ideal=k*w, total=r*n,
     error=(k-r)J+rL, extra=k(J+L),
     baseCut=k*Dext, cut=k*c(S), mass=6*k*m.
   The product identities and graph-cut inequalities supplying these
   variables are analytic assumptions, not hidden axioms. -/
theorem expansion_error_transfer
    (actual ideal total error extra baseCut cut : Int)
    (hlower : ideal - error ≤ actual)
    (hupper : actual ≤ ideal + error)
    (hcore : min ideal (total - ideal) ≤ baseCut)
    (hbudget : error ≤ extra)
    (hcut : cut = baseCut + extra) :
    min actual (total - actual) ≤ cut := by
  omega

theorem mass_error_transfer
    (actual ideal total error extra baseCut cut mass : Int)
    (hsmall : 2 * actual ≤ total)
    (hupper : ideal ≤ actual + error)
    (herror : 0 ≤ error)
    (hbudget : error ≤ extra)
    (hcore : 2 * mass ≤ 2 * baseCut + max (2 * ideal - total) 0)
    (hcut : cut = baseCut + extra) :
    mass ≤ cut := by
  omega

theorem active_star_both_transfers
    (actual ideal total error extra baseCut cut mass : Int)
    (hlower : ideal - error ≤ actual)
    (hupper : actual ≤ ideal + error)
    (herror : 0 ≤ error)
    (hbudget : error ≤ extra)
    (hexp : min ideal (total - ideal) ≤ baseCut)
    (hmass : 2 * mass ≤ 2 * baseCut + max (2 * ideal - total) 0)
    (hcut : cut = baseCut + extra) :
    min actual (total - actual) ≤ cut ∧
      (2 * actual ≤ total → mass ≤ cut) := by
  constructor
  · exact expansion_error_transfer actual ideal total error extra baseCut cut
      hlower hupper hexp hbudget hcut
  · intro hsmall
    exact mass_error_transfer actual ideal total error extra baseCut cut mass
      hsmall (by omega) herror hbudget hmass hcut

#print axioms all_130_core_columns
#print axioms core_column_expansion
#print axioms core_column_mass
#print axioms active_star_error_budget
#print axioms expansion_error_transfer
#print axioms mass_error_transfer
#print axioms active_star_both_transfers

end CheegerActiveStar27
