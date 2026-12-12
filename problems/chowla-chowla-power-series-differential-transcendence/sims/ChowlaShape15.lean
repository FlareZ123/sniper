import Std
open Lean.Grind Std
set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

namespace ChowlaShape15

section Field
variable {R : Type} [Field R]

def powR (x : R) : Nat → R
  | 0 => 1
  | n+1 => x * powR x n

def natR : Nat → R
  | 0 => 0
  | n+1 => natR n + 1

-- The coefficient of X^j in the actual finite expansion (aX+b)^n.
def affineCoeff (a b : R) : Nat → Nat → R
  | 0, j => if j = 0 then 1 else 0
  | n+1, 0 => b * affineCoeff a b n 0
  | n+1, j+1 => b * affineCoeff a b n (j+1) + a * affineCoeff a b n j

theorem affineCoeff_above (a b : R) (n j : Nat) (h : n < j) : affineCoeff a b n j = 0 := by
  induction n generalizing j with
  | zero =>
    cases j with
    | zero => omega
    | succ j => simp [affineCoeff]
  | succ n ih =>
    cases j with
    | zero => omega
    | succ j =>
      rw [affineCoeff, ih (j+1) (by omega), ih j (by omega)]
      grind

theorem affineCoeff_top (a b : R) (n : Nat) : affineCoeff a b n n = powR a n := by
  induction n with
  | zero => simp [affineCoeff, powR]
  | succ n ih =>
    rw [affineCoeff, affineCoeff_above a b n (n+1) (by omega), ih]
    simp only [powR]
    grind

theorem affineCoeff_second (a b : R) (n : Nat) :
    affineCoeff a b (n+1) n = natR (n+1) * powR a n * b := by
  induction n with
  | zero => simp only [affineCoeff, powR, natR]; grind
  | succ n ih =>
    rw [affineCoeff, affineCoeff_top, ih]
    simp only [powR, natR]
    grind

-- Actual coefficient in a polynomial truncated after degree n,
-- after substitution X -> aX+b.
def compCoeff (c : Nat → R) (a b : R) : Nat → Nat → R
  | 0, j => c 0 * affineCoeff a b 0 j
  | n+1, j => compCoeff c a b n j + c (n+1) * affineCoeff a b (n+1) j

theorem compCoeff_above (c : Nat → R) (a b : R) (n j : Nat) (h : n < j) :
    compCoeff c a b n j = 0 := by
  induction n with
  | zero =>
    rw [compCoeff, affineCoeff_above a b 0 j h]
    grind
  | succ n ih =>
    rw [compCoeff, ih (by omega), affineCoeff_above a b (n+1) j h]
    grind

theorem compCoeff_top (c : Nat → R) (a b : R) (n : Nat) :
    compCoeff c a b n n = c n * powR a n := by
  cases n with
  | zero => simp [compCoeff, affineCoeff, powR]
  | succ n =>
    rw [compCoeff, compCoeff_above c a b n (n+1) (by omega), affineCoeff_top]
    grind

theorem compCoeff_second (c : Nat → R) (a b : R) (n : Nat) :
    compCoeff c a b (n+1) n = powR a n * (c n + natR (n+1) * c (n+1) * b) := by
  rw [compCoeff, compCoeff_top, affineCoeff_second]
  grind

theorem pow_nonzero (a : R) (ha : a ≠ 0) (n : Nat) : powR a n ≠ 0 := by
  induction n with
  | zero => simp only [powR]; grind
  | succ n ih => simp only [powR]; grind

-- Unique centering shift, independently of positive scaling.
-- n+1 is the degree and the shift is the constant in aX+b.
theorem center_shift_iff (c : Nat → R) (a b : R) (n : Nat)
    (ha : a ≠ 0) (hd : natR (R := R) (n+1) ≠ 0) (hc : c (n+1) ≠ 0) :
    compCoeff c a b (n+1) n = 0 ↔ b = -(c n) / (natR (n+1) * c (n+1)) := by
  rw [compCoeff_second]
  have hp := pow_nonzero a ha n
  have hden : natR (R := R) (n+1) * c (n+1) ≠ 0 := by grind
  grind

-- The actual two angles at infinity of a decaying saddle edge.
-- Hypotheses encode D=d-1, D*alpha=pi/2+2*pi*j and
-- psi=pi/2-alpha+theta. No trigonometric claim is hidden here.
theorem saddle_sector_angles (d D alpha psi theta pi j : R)
    (hd : d ≠ 0) (htwo : (2 : R) ≠ 0) (hD : D = d-1)
    (hroot : D*alpha = pi/2 + 2*pi*j)
    (hpsi : psi = pi/2-alpha+theta) :
    alpha+(psi-pi)/d = (2*pi*j+theta)/d ∧
    alpha+(psi+pi)/d = (2*pi*(j+1)+theta)/d := by
  grind

end Field

section OrderedField
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

theorem natR_positive (n : Nat) : 0 < natR (R := R) (n+1) := by
  induction n with
  | zero => simp [natR]; grind
  | succ n ih => simp only [natR] at *; grind

theorem powR_positive (a : R) (ha : 0 < a) (n : Nat) : 0 < powR a n := by
  induction n with
  | zero => simp [powR]; grind
  | succ n ih =>
    rw [powR]
    exact OrderedRing.mul_pos ha ih

theorem powR_one (n : Nat) : powR (1 : R) n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [powR, ih]; grind

theorem powR_strict_mono (a b : R) (ha : 0 < a) (hab : a < b) (n : Nat) :
    powR a (n+1) < powR b (n+1) := by
  induction n with
  | zero => simp only [powR]; grind
  | succ n ih =>
    change a * powR a (n+1) < b * powR b (n+1)
    have hb : 0 < b := by grind
    have hp := powR_positive a ha (n+1)
    have h1 := OrderedRing.mul_lt_mul_of_pos_right hab hp
    have h2 := OrderedRing.mul_lt_mul_of_pos_left ih hb
    grind

-- Distinct centered shapes of the same leading coefficient cannot be
-- identified by a nontrivial positive affine input transformation.
theorem centered_affine_rigidity (c : Nat → R) (a b : R) (n : Nat)
    (ha : 0 < a) (hc : c (n+1) ≠ 0) (hcenter : c n = 0)
    (hlead : compCoeff c a b (n+1) (n+1) = c (n+1))
    (hcenter2 : compCoeff c a b (n+1) n = 0) : a = 1 ∧ b = 0 := by
  rw [compCoeff_top] at hlead
  have hp : powR a (n+1) = 1 := by grind
  have hA : a = 1 := by
    apply Classical.byContradiction
    intro hn
    have hcases : a < 1 ∨ 1 < a := by grind
    rcases hcases with hlt | hgt
    · have h := powR_strict_mono a 1 ha hlt n
      rw [hp, powR_one] at h
      grind
    · have h := powR_strict_mono 1 a (by grind) hgt n
      rw [hp, powR_one] at h
      grind
  have hd0 := natR_positive (R := R) n
  have hB := (center_shift_iff c a b n (by grind) (by grind) hc).mp hcenter2
  rw [hcenter] at hB
  exact ⟨hA, by grind⟩

end OrderedField

-- Exact signed affine lattice embedding; no positivity restriction on the
-- translation, nor on n. This handles every residue, including residue 0.
theorem affine_residue_iff (b c M n r : Int) (hb : b ≠ 0) :
    (b*n+c) % (b*M) = (b*r+c) % (b*M) ↔ n % M = r % M := by
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero, Int.emod_eq_emod_iff_emod_sub_eq_zero]
  rw [← Int.dvd_iff_emod_eq_zero, ← Int.dvd_iff_emod_eq_zero]
  have he : b*n+c-(b*r+c) = b*(n-r) := by grind
  rw [he, Int.mul_dvd_mul_iff_left hb]

#print axioms affineCoeff_above
#print axioms affineCoeff_top
#print axioms affineCoeff_second
#print axioms compCoeff_top
#print axioms compCoeff_second
#print axioms center_shift_iff
#print axioms saddle_sector_angles
#print axioms centered_affine_rigidity
#print axioms affine_residue_iff
end ChowlaShape15
