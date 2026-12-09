import Std

namespace SizeClassSlackAgent1

/-- The first upper size cutoff, with the terminal class as fallback. -/
theorem chooseClass (k s : Nat) (cutoff : Nat → Nat) :
    ∃ j, j ≤ k ∧ (j < k → s ≤ cutoff j) ∧
      (0 < j → cutoff (j - 1) < s) := by
  induction k with
  | zero => exact ⟨0, by omega, by omega, by omega⟩
  | succ k ih =>
    obtain ⟨j, hj, hu, hl⟩ := ih
    by_cases h : j < k
    · exact ⟨j, by omega, fun _ => hu h, hl⟩
    · have he : j = k := by omega
      subst j
      by_cases hs : s ≤ cutoff k
      · exact ⟨k, by omega, fun _ => hs, hl⟩
      · refine ⟨k+1, by omega, by omega, ?_⟩
        intro _
        simp only [Nat.add_sub_cancel]
        omega

/-- A reversed geometric tail: every next entry is at most 1/16 of its predecessor. -/
def Geom16 : Nat → List Nat → Prop
  | _, [] => True
  | h, x :: xs => 16*x ≤ h ∧ Geom16 x xs

theorem geometricTail (h : Nat) (xs : List Nat) (hh : Geom16 h xs) :
    15 * xs.sum ≤ h := by
  induction xs generalizing h with
  | nil => simp
  | cons x xs ih =>
    change 16*x ≤ h ∧ Geom16 x xs at hh
    have ht := ih x hh.2
    simp only [List.sum_cons]
    omega

theorem geometricFull (h : Nat) (xs : List Nat) (hh : Geom16 h xs) :
    15 * (h :: xs).sum ≤ 16*h := by
  have ht := geometricTail h xs hh
  simp only [List.sum_cons]
  omega

/-- The per-generator size-class slack inequality after scaling all masses
    to a common denominator; C is the geometric contact charge. -/
theorem slackPaysEarlier (A E main later early C : Nat)
    (hm : main + 4*E ≤ 4*A)
    (hl : later ≤ 2*E)
    (he : early ≤ E + C) :
    main + later + early ≤ 4*A + C := by omega

/-- Dyadic coefficient mass and first moment in a repeated-squaring schedule. -/
def mass : Nat → Nat
  | 0 => 0
  | k+1 => 2 * mass k + 1

def moment : Nat → Nat
  | 0 => 0
  | k+1 => 2 * moment k + k

theorem momentIdentity (k : Nat) : moment k + k = mass k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [moment, mass]
    omega

theorem massIdentity (k : Nat) : mass k + 1 = 2^k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [mass, Nat.pow_succ]
    omega

theorem momentBound (k : Nat) : moment k ≤ mass k := by
  have h := momentIdentity k
  omega

/-- The polynomial factor (i+1)^2 can be absorbed in the dyadic
    weighted geometric mean independently of the number of stages. -/
theorem linearLeDyadic (i : Nat) : i + 1 ≤ 2^i := by
  induction i with
  | zero => decide
  | succ i ih =>
    rw [Nat.pow_succ]
    omega

theorem coefficientBound (i : Nat) : (i+1)^2 * 4^i ≤ 16^i := by
  have h := linearLeDyadic i
  have h2 := Nat.mul_le_mul h h
  rw [Nat.pow_succ, Nat.pow_one]
  calc
    (i+1)*(i+1)*4^i ≤ (2^i*2^i)*4^i := Nat.mul_le_mul_right _ h2
    _ = 16^i := by
      rw [← Nat.mul_pow, ← Nat.mul_pow]

/-- Variance truncation inequality for an overflowing bin, in integer form. -/
theorem overflowCharge (x mu : Nat) (h : 2*mu ≤ x) :
    mu*x ≤ 2*(x-mu)*(x-mu) := by
  have ht : mu ≤ x-mu := by omega
  have hx : x ≤ 2*(x-mu) := by omega
  calc
    mu*x ≤ mu*(2*(x-mu)) := Nat.mul_le_mul_left _ hx
    _ = 2*mu*(x-mu) := by ac_rfl
    _ ≤ 2*(x-mu)*(x-mu) :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_left 2 ht)

#print axioms chooseClass
#print axioms geometricTail
#print axioms geometricFull
#print axioms slackPaysEarlier
#print axioms momentIdentity
#print axioms massIdentity
#print axioms momentBound
#print axioms linearLeDyadic
#print axioms coefficientBound
#print axioms overflowCharge

end SizeClassSlackAgent1
