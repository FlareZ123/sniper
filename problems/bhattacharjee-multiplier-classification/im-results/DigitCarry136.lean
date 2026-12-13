import Std

namespace DigitCarry136

/-- The arithmetic comparison behind the digit automaton, for a digit d,
threshold digit m, place value q, and lower residue r. -/
theorem carry_step (d m q r c : Nat) (_hq : 0 < q) (hr : r < q)
    (_hc1 : 0 < c) (hc3 : c ≤ 3) :
    ((4*m+c)*q < 4*(d*q+r)) ↔
    (m<d ∨ (d=m ∧ c*q<4*r)) := by
  rw [Nat.add_mul, Nat.mul_add, ← Nat.mul_assoc]
  have h4r : 4*r < 4*q := by omega
  have hcq : c*q ≤ 3*q := Nat.mul_le_mul_right q hc3
  by_cases hlt : d<m
  · have h : (4*d+4)*q ≤ (4*m)*q :=
      Nat.mul_le_mul_right q (by omega)
    rw [Nat.add_mul] at h
    omega
  · by_cases he : d=m
    · subst d
      omega
    · have h : (4*m+4)*q ≤ (4*d)*q :=
        Nat.mul_le_mul_right q (by omega)
      rw [Nat.add_mul] at h
      omega

/-- Positive-gap equivalence for scaling by a p-power at least 3. -/
theorem scaled_gap (s x y j : Nat) (hs : 3 ≤ s) (hj : j=1 ∨ j=3) :
    s*y+(4-j) ≤ s*x ↔ y<x := by
  constructor
  · intro h
    by_cases hn : y<x
    · exact hn
    · exfalso
      have hh := Nat.mul_le_mul_left s (show x≤y by omega)
      omega
  · intro h
    have hh := Nat.mul_le_mul_left s (show y+1≤x by omega)
    rw [Nat.mul_add, Nat.mul_one] at hh
    omega

/-- At scale one, the congruence modulo four supplies the required gap. -/
theorem gap_one (R cP : Nat) (hmod : cP%4=1) :
    cP+3 ≤ 4*R ↔ cP<4*R := by omega

theorem gap_three (R cP : Nat) : cP+1 ≤ 4*R ↔ cP<4*R := by omega

/-- Threshold digits for p=4t+3 and alternating numerators 1 and 3. -/
theorem digit_thresholds (t : Nat) :
    4*t+3 = 4*t+3 ∧ 3*(4*t+3)=4*(3*t+2)+1 := by omega

/-- A tie for the minimum of W+e1, 3W+e3 and 4W. -/
def tie (W e1 e3 : Nat) : Prop :=
    (W+e1=3*W+e3 ∧ W+e1≤4*W) ∨
    (W+e1=4*W ∧ W+e1≤3*W+e3) ∨
    (3*W+e3=4*W ∧ 3*W+e3≤W+e1)

theorem tie_low (W e1 e3 : Nat) (h : e1≤3*e3) :
    tie W e1 e3 ↔ e1=3*W := by
  unfold tie
  omega

theorem tie_high (W e1 e3 : Nat) (h : 3*e3≤e1) :
    tie W e1 e3 ↔ (W=e3 ∨ e1=e3+2*W) := by
  unfold tie
  omega

theorem tie_sparse (W e1 e3 : Nat) :
    tie W e1 e3 → (e1≤3*W ∨ e3≤W) := by
  unfold tie
  omega

/-- Distinct minimum implies its leading exponent is one of the three. -/
theorem not_tie_unique (W e1 e3 : Nat) (h : ¬tie W e1 e3) :
    (W+e1<3*W+e3 ∧ W+e1<4*W) ∨
    (3*W+e3<W+e1 ∧ 3*W+e3<4*W) ∨
    (4*W<W+e1 ∧ 4*W<3*W+e3) := by
  unfold tie at h
  omega

#print axioms carry_step
#print axioms scaled_gap
#print axioms gap_one
#print axioms gap_three
#print axioms digit_thresholds
#print axioms tie_low
#print axioms tie_high
#print axioms tie_sparse
#print axioms not_tie_unique
end DigitCarry136
