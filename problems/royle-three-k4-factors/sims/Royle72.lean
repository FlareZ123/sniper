import Std

namespace Royle72

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def symbol (r c : Fin 4) : Fin 4 := if r = 3 then c + 1 else c

def Proper (k : Nat) (f : Fin 4 → Fin 4 → Fin k) : Prop :=
  (∀ r c d, c ≠ d → f r c ≠ f r d) ∧
  (∀ r s c, r ≠ s → f r c ≠ f s c) ∧
  (∀ r s c d, (r ≠ s ∨ c ≠ d) → symbol r c = symbol s d → f r c ≠ f s d)

theorem extra5 : ∀ a b c d : Fin 5, ∃ x : Fin 5, x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ x ≠ d := by decide

theorem exhaust5 (a b c d e x : Fin 5)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (had : a ≠ d) (hae : a ≠ e) (hbd : b ≠ d) (hbe : b ≠ e)
    (hcd : c ≠ d) (hce : c ≠ e) (hde : d ≠ e)
    (hxd : x ≠ d) (hxe : x ≠ e) : x = a ∨ x = b ∨ x = c := by
  omega

theorem predecessor : ∀ j : Fin 4, symbol 3 (j+3) = j ∧ j ≠ j+3 := by decide

theorem baseline_symbol : ∀ r j : Fin 4, r ≠ 3 → symbol r j = j := by decide

theorem every_column_has_extra (f : Fin 4 → Fin 4 → Fin 5) (h : Proper 5 f)
    (x : Fin 5) (hx : ∀ j : Fin 4, x ≠ f 3 j) (j : Fin 4) :
    x = f 0 j ∨ x = f 1 j ∨ x = f 2 j := by
  apply exhaust5 (f 0 j) (f 1 j) (f 2 j) (f 3 j) (f 3 (j+3)) x
  · exact h.2.1 0 1 j (by decide)
  · exact h.2.1 0 2 j (by decide)
  · exact h.2.1 1 2 j (by decide)
  · exact h.2.1 0 3 j (by decide)
  · exact h.2.2 0 3 j (j+3) (Or.inl (by decide)) ((baseline_symbol 0 j (by decide)).trans (predecessor j).1.symm)
  · exact h.2.1 1 3 j (by decide)
  · exact h.2.2 1 3 j (j+3) (Or.inl (by decide)) ((baseline_symbol 1 j (by decide)).trans (predecessor j).1.symm)
  · exact h.2.1 2 3 j (by decide)
  · exact h.2.2 2 3 j (j+3) (Or.inl (by decide)) ((baseline_symbol 2 j (by decide)).trans (predecessor j).1.symm)
  · exact h.1 3 j (j+3) (predecessor j).2
  · exact hx j
  · exact hx (j+3)

theorem fin4_cases (j : Fin 4) : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega

theorem no_proper5 (f : Fin 4 → Fin 4 → Fin 5) : ¬ Proper 5 f := by
  intro h
  obtain ⟨x, hx0,hx1,hx2,hx3⟩ := extra5 (f 3 0) (f 3 1) (f 3 2) (f 3 3)
  have hx (j : Fin 4) : x ≠ f 3 j := by
    rcases fin4_cases j with h0|h1|h2|h3
    · simpa [h0] using hx0
    · simpa [h1] using hx1
    · simpa [h2] using hx2
    · simpa [h3] using hx3
  have p0 := every_column_has_extra f h x hx 0
  have p1 := every_column_has_extra f h x hx 1
  have p2 := every_column_has_extra f h x hx 2
  have p3 := every_column_has_extra f h x hx 3
  have h01 (r : Fin 4) := h.1 r 0 1 (by decide)
  have h02 (r : Fin 4) := h.1 r 0 2 (by decide)
  have h03 (r : Fin 4) := h.1 r 0 3 (by decide)
  have h12 (r : Fin 4) := h.1 r 1 2 (by decide)
  have h13 (r : Fin 4) := h.1 r 1 3 (by decide)
  have h23 (r : Fin 4) := h.1 r 2 3 (by decide)
  rcases p0 with p0|p0|p0 <;> rcases p1 with p1|p1|p1 <;>
    rcases p2 with p2|p2|p2 <;> rcases p3 with p3|p3|p3 <;>
    first | exact h01 0 (p0.symm.trans p1) | exact h01 1 (p0.symm.trans p1) | exact h01 2 (p0.symm.trans p1)
          | exact h02 0 (p0.symm.trans p2) | exact h02 1 (p0.symm.trans p2) | exact h02 2 (p0.symm.trans p2)
          | exact h03 0 (p0.symm.trans p3) | exact h03 1 (p0.symm.trans p3) | exact h03 2 (p0.symm.trans p3)
          | exact h12 0 (p1.symm.trans p2) | exact h12 1 (p1.symm.trans p2) | exact h12 2 (p1.symm.trans p2)
          | exact h13 0 (p1.symm.trans p3) | exact h13 1 (p1.symm.trans p3) | exact h13 2 (p1.symm.trans p3)
          | exact h23 0 (p2.symm.trans p3) | exact h23 1 (p2.symm.trans p3) | exact h23 2 (p2.symm.trans p3)

def bit (b : Bool) : Nat := if b then 1 else 0

theorem bit_le_one (b : Bool) : bit b ≤ 1 := by cases b <;> decide

def colCount (f : Fin 4 → Fin 4 → Bool) (j : Fin 4) : Nat := bit (f 0 j) + bit (f 1 j) + bit (f 2 j) + bit (f 3 j)
def symCount (f : Fin 4 → Fin 4 → Bool) (j : Fin 4) : Nat := bit (f 0 j) + bit (f 1 j) + bit (f 2 j) + bit (f 3 (j+3))
def rowCount (f : Fin 4 → Fin 4 → Bool) (r : Fin 4) : Nat := bit (f r 0) + bit (f r 1) + bit (f r 2) + bit (f r 3)

theorem no_balanced_split (f : Fin 4 → Fin 4 → Bool)
    (hc : ∀ j, colCount f j = 2) (hs : ∀ j, symCount f j = 2) (hr : rowCount f 3 = 2) : False := by
  have eq (j : Fin 4) : bit (f 3 j) = bit (f 3 (j+3)) := by
    have a := hc j
    have b := hs j
    unfold colCount at a
    unfold symCount at b
    omega
  have e0 := eq 0
  have e1 := eq 1
  have e2 := eq 2
  have e3 := eq 3
  have h0 : (0 : Fin 4) + 3 = 3 := by decide
  have h1 : (1 : Fin 4) + 3 = 0 := by decide
  have h2 : (2 : Fin 4) + 3 = 1 := by decide
  have h3 : (3 : Fin 4) + 3 = 2 := by decide
  rw [h0] at e0
  rw [h1] at e1
  rw [h2] at e2
  rw [h3] at e3
  unfold rowCount at hr
  have hb := bit_le_one (f 3 0)
  omega

def color6 (r c : Fin 4) : Fin 6 :=
  match r.val, c.val with
  | 0, 0 => 1 | 0, 1 => 2 | 0, 2 => 3 | 0, _ => 0
  | 1, 0 => 2 | 1, 1 => 4 | 1, 2 => 0 | 1, _ => 5
  | 2, 0 => 4 | 2, 1 => 3 | 2, 2 => 5 | 2, _ => 1
  | _, 0 => 0 | _, 1 => 1 | _, 2 => 2 | _, _ => 3

theorem proper6 : Proper 6 color6 := by unfold Proper; decide

-- The numerical comparison in the first-moment bound; all arithmetic exact.
theorem ratio_lt_one : 114680595 < 117440512 := by decide

theorem exponent_bound : 64 * 14^64 < 15^64 := by decide

#print axioms proper6
#print axioms ratio_lt_one
#print axioms exponent_bound
#print axioms no_proper5
#print axioms no_balanced_split
#print axioms extra5

end Royle72
