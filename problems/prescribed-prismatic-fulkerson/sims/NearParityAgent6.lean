import Std

namespace NearParityAgent6

-- The two moved positions change parity in an odd list; all other positions do not.
theorem shift_two_fixed (i : Nat) (hi : 2 ≤ i) : (i - 2) % 2 = i % 2 := by omega

theorem shift_two_moved (n i : Nat) (hn : n % 2 = 1) (hn5 : 5 ≤ n) (hi : i < 2) :
    (n - 2 + i) % 2 = 1 - i % 2 := by
  omega

theorem reverse_preserves (n i : Nat) (hn : n % 2 = 1) (hi : i < n) :
    (n - 1 - i) % 2 = i % 2 := by omega

-- Two matchings on a homogeneous support have the same red signed total.
-- Nonwrap pairs contribute zero; a red wrap contributes +2 and a blue wrap
-- contributes 2*eps. Thus opposite parity admits no wrap pair.
theorem opposite_wrap_impossible (r b : Int) (hr : r = 0 ∨ r = 1)
    (hb : b = 0 ∨ b = 1) (he : 2*r = -2*b) : r = 0 ∧ b = 0 := by omega
theorem same_wrap_agrees (r b : Int) (he : 2*r = 2*b) : r = b := by omega

-- Four choices of cuts. If no pair has both wraps homogeneous, the two
-- complementary 2-by-2 forbidden patterns give four physical labels.
theorem four_invalid_endpoints {α : Type} (a b s t r p u q : α)
    (hat : a ≠ t) (hbs : b ≠ s) (hrp : r ≠ p) (huq : u ≠ q)
    (h00 : r = a ∨ u = b) (h01 : r = t ∨ q = b)
    (h10 : p = a ∨ u = s) (h11 : p = t ∨ q = s) :
    (r = a ∧ p = t ∧ u = s ∧ q = b) ∨
    (r = t ∧ p = a ∧ u = b ∧ q = s) := by grind

-- An interval disjoint from the two defects stays on one separator side.
theorem interval_constant (side : Nat → Bool) (n a b p d : Nat)
    (hbound : p+d < n) (ha : a < p ∨ p+d < a) (hb : b < p ∨ p+d < b)
    (hstep : ∀ i, i+1 < n → i ≠ a → i+1 ≠ a → i ≠ b → i+1 ≠ b →
       side i = side (i+1)) : side p = side (p+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have hd : p+d < n := by omega
    have had : a < p ∨ p+d < a := by omega
    have hbd : b < p ∨ p+d < b := by omega
    have e := ih hd had hbd
    have f := hstep (p+d) (by omega) (by omega) (by omega) (by omega) (by omega)
    exact e.trans f

-- The source lies strictly between the two red defect positions when both
-- red endpoints are on the sink side and the separator cannot bridge sides.
theorem between_defects (side : Nat → Bool) (n a b t : Nat)
    (hn : 0 < n) (ha : a < n) (hb : b < n) (ht : t < n)
    (hta : t ≠ a) (htb : t ≠ b)
    (h0 : side 0 = false) (h1 : side (n-1) = false) (hT : side t = true)
    (hstep : ∀ i, i+1 < n → i ≠ a → i+1 ≠ a → i ≠ b → i+1 ≠ b →
       side i = side (i+1)) : (a < t ∧ t < b) ∨ (b < t ∧ t < a) := by
  by_cases h : (a < t ∧ t < b) ∨ (b < t ∧ t < a)
  · exact h
  · have cases : (t < a ∧ t < b) ∨ (a < t ∧ b < t) := by omega
    rcases cases with hL | hR
    · have e := interval_constant side n a b 0 t (by omega) (by omega) (by omega) hstep
      simp [h0, hT] at e
    · have e := interval_constant side n a b t (n-1-t) (by omega) (by omega) (by omega) hstep
      have he : t+(n-1-t) = n-1 := by omega
      rw [he,h1,hT] at e
      contradiction

-- Once the old source is between b at position 1 and a, shifting the first
-- two red positions moves it outside the new interval between a and s.
theorem shifted_interval_excludes (n a t : Nat) (ht : 1 < t) (hta : t < a)
    (ha : a < n) : ¬ ((a-2 < t-2 ∧ t-2 < n-2) ∨
        (n-2 < t-2 ∧ t-2 < a-2)) := by omega

#print axioms shift_two_fixed
#print axioms shift_two_moved
#print axioms reverse_preserves
#print axioms opposite_wrap_impossible
#print axioms same_wrap_agrees
#print axioms four_invalid_endpoints
#print axioms interval_constant
#print axioms between_defects
#print axioms shifted_interval_excludes

end NearParityAgent6
