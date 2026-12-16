import Std

set_option warningAsError true

namespace SphericalD7Parity

/-- The arithmetic matrix E has zero row sum for a 14-regular graph on 37 vertices. -/
theorem row_sum (rowA rowA2 : Int) (hA : rowA = 14) (hA2 : rowA2 = 196) :
    rowA2 + 5 * rowA - 7 - 7 * 37 = 0 := by omega

/-- E has exactly the advertised values in the three phase regimes.
    e=0/1 is the adjacency indicator, and r=0/1/2 is far/middle/close. -/
theorem classified_entry (e r C : Int)
    (he : e = 0 ∨ e = 1)
    (hr : r = 0 ∨ r = 1 ∨ r = 2)
    (hC : (r = 0 → C = 8 - 7*e) ∧
          (r = 1 → C = 7 - 5*e) ∧
          (r = 2 → C = 6 - 3*e)) :
    let E := C + 5*e - 7
    (E = -1 ∨ E = 0 ∨ E = 1) ∧ (E = 0 ↔ r = 1) := by
  rcases he with h|h <;> rcases hr with k|k|k <;> simp_all <;> omega

/-- Signed entries with zero sum have even nonzero support.  This proves the
    finite-row parity step for an arbitrary list rather than just for 37. -/
def supportCount (xs : List Int) : Nat := (xs.filter (· != 0)).length

theorem support_sum_parity (xs : List Int)
    (h : ∀ x ∈ xs, x = -1 ∨ x = 0 ∨ x = 1) :
    (Int.ofNat (supportCount xs) - xs.sum) % 2 = 0 := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    have ht : ∀ x ∈ xs, x = -1 ∨ x = 0 ∨ x = 1 := by
      intro x hx
      exact h x (List.mem_cons_of_mem a hx)
    have ha := h a (by simp)
    have hi := ih ht
    rcases ha with ha|ha|ha <;> subst a <;>
      simp [supportCount, List.filter, List.sum_cons] at hi ⊢ <;> omega

theorem balanced_even_support (xs : List Int)
    (h : ∀ x ∈ xs, x = -1 ∨ x = 0 ∨ x = 1) (hs : xs.sum = 0) :
    supportCount xs % 2 = 0 := by
  have hp := support_sum_parity xs h
  rw [hs, Int.sub_zero] at hp
  have hcast : ((supportCount xs % 2 : Nat) : Int) = 0 := by
    rw [Int.natCast_emod]
    exact hp
  exact Int.ofNat.inj hcast

/-- Two nonempty axis classes cannot partition an odd cardinality when a row
    has nonzero support exactly at the other members of its own class. -/
theorem two_axis_parity (a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (hs : a + b = 37) (pa : (a-1) % 2 = 0) (pb : (b-1) % 2 = 0) : False := by omega

/-- Exact rational comparisons for the elementary projective-circle argument. -/
theorem separation_constants :
    (0 : Int) < 31 ∧ 2*31 < 100 ∧
    (2*(83 : Int)^2-100^2 > 31*100) ∧
    (12*(31 : Int)^2 < 3*100^2) := by decide

end SphericalD7Parity

#print axioms SphericalD7Parity.row_sum
#print axioms SphericalD7Parity.classified_entry
#print axioms SphericalD7Parity.support_sum_parity
#print axioms SphericalD7Parity.balanced_even_support
#print axioms SphericalD7Parity.two_axis_parity
#print axioms SphericalD7Parity.separation_constants
