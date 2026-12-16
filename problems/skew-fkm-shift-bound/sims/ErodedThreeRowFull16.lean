import Std

namespace ErodedThreeRowFull16

-- The odd correction costs at most 7/8 of its positive donor.
theorem oddMargin (K : Nat) (h : 8 ≤ K) : 2*(3*K+4) ≤ 7*K := by omega

-- Each coordinate of the fixed-cap determinant bracket is affine in p.
theorem affineLower (A B l p h m : Int) (hl : l ≤ p) (hh : p ≤ h)
    (hleft : m ≤ A+B*l) (hright : m ≤ A+B*h) : m ≤ A+B*p := by
  by_cases hb : 0 ≤ B
  · have hm := Int.mul_le_mul_of_nonneg_left hl hb
    omega
  · have hb' : B ≤ 0 := by omega
    have hm := Int.mul_le_mul_of_nonpos_left hb' hh
    omega

-- Adjacent elementary-symmetric ratio: (L-t)(t+1) >= L.
theorem ratioProduct (L t : Nat) (ht : t<L) : L ≤ (L-t)*(t+1) := by
  have h : 1 ≤ L-t := by omega
  have h' : t ≤ (L-t)*t := by simpa using Nat.mul_le_mul_right t h
  rw [Nat.mul_add, Nat.mul_one]
  omega

theorem succ_le_pow (t : Nat) : t+1 ≤ 2^t := by
  induction t with
  | zero => decide
  | succ t ih => rw [Nat.pow_succ]; omega

theorem sqStep (t : Nat) (h : 2 ≤ t) : (t+2)^2 ≤ 2*(t+1)^2 := by
  have h' : 3*(t+2) ≤ 4*(t+1) := by omega
  have hh := Nat.pow_le_pow_left h' 2
  rw [Nat.mul_pow, Nat.mul_pow] at hh
  change 9*(t+2)^2 ≤ 16*(t+1)^2 at hh
  omega

theorem cubeStep (t : Nat) (h : 3 ≤ t) : (t+2)^3 ≤ 2*(t+1)^3 := by
  have h' : 4*(t+2) ≤ 5*(t+1) := by omega
  have hh := Nat.pow_le_pow_left h' 3
  rw [Nat.mul_pow, Nat.mul_pow] at hh
  change 64*(t+2)^3 ≤ 125*(t+1)^3 at hh
  omega

theorem squarePow (t : Nat) (h : 6 ≤ t) : (t+1)^2 ≤ 2^t := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases h0 : t=5
    · subst t; decide
    · have h1 : 6 ≤ t := by omega
      rw [Nat.pow_succ 2 t]
      have hh := Nat.mul_le_mul_left 2 (ih h1)
      rw [Nat.mul_comm 2 (2^t)] at hh
      exact Nat.le_trans (sqStep t (by omega)) hh

theorem cubePow (t : Nat) (h : 11 ≤ t) : (t+1)^3 ≤ 2^t := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases h0 : t=10
    · subst t; decide
    · have h1 : 11 ≤ t := by omega
      rw [Nat.pow_succ 2 t]
      have hh := Nat.mul_le_mul_left 2 (ih h1)
      rw [Nat.mul_comm 2 (2^t)] at hh
      exact Nat.le_trans (cubeStep t (by omega)) hh

theorem balancedSmall : ∀ t : Fin 11,
    3*2^t.val*(19-t.val)*(18-t.val) ≥ 2*19^2*(t.val+1) := by decide

theorem ratioSmall : ∀ t : Fin 6,
    2^t.val*(19-t.val) ≥ (19-1)*(t.val+1) := by decide

-- Strong-imbalance high-coordinate budget, before division by 96 S.
theorem imbalanceMass (R S : Nat) (h : 16*S ≤ R) : 256*S*S ≤ R*R := by
  have hh := Nat.mul_le_mul h h
  simpa [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using hh

-- The finite geometric lower bound starts at S=136.
theorem geometricBase : 19^137 ≥ 8*137*18^137 := by decide

end ErodedThreeRowFull16
#print axioms ErodedThreeRowFull16.oddMargin
#print axioms ErodedThreeRowFull16.affineLower
#print axioms ErodedThreeRowFull16.ratioProduct
#print axioms ErodedThreeRowFull16.succ_le_pow
#print axioms ErodedThreeRowFull16.sqStep
#print axioms ErodedThreeRowFull16.cubeStep
#print axioms ErodedThreeRowFull16.squarePow
#print axioms ErodedThreeRowFull16.cubePow
#print axioms ErodedThreeRowFull16.balancedSmall
#print axioms ErodedThreeRowFull16.ratioSmall
#print axioms ErodedThreeRowFull16.imbalanceMass
#print axioms ErodedThreeRowFull16.geometricBase
