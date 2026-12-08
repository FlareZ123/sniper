import Std

/- Arithmetic core for the log-free universal nowhere-zero-star bound.
   Analytic Fourier/finite-group and real Gaussian comparisons are in the manuscript. -/
namespace StarFourier11

private theorem sqStepTwo (x : Nat) (hx : 5 ≤ x) : (x+2)^2 ≤ 2*x^2 := by
  have h := Nat.mul_le_mul_right x hx
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add] at *
  omega

private theorem sqStepThree (x : Nat) (hx : 3 ≤ x) : (x+2)^2 ≤ 3*x^2 := by
  have h := Nat.mul_le_mul_right x hx
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add] at *
  omega

theorem penaltyTwo (d : Nat) : (2*d+1)^2 ≤ 9*2^d := by
  induction d with
  | zero => decide
  | succ d ih =>
    by_cases h : d < 2
    · have h' : d = 0 ∨ d = 1 := by omega
      rcases h' with h' | h' <;> subst d <;> decide
    · have hh : 5 ≤ 2*d+1 := by omega
      have hs := sqStepTwo (2*d+1) hh
      rw [show 2*(d+1)+1 = (2*d+1)+2 by omega, Nat.pow_succ 2 d]
      have hmul := Nat.mul_le_mul_left 2 ih
      omega

theorem penaltyThree (d : Nat) : (2*d+1)^2 ≤ 4*3^d := by
  induction d with
  | zero => decide
  | succ d ih =>
    by_cases h : d = 0
    · subst d; decide
    · have hh : 3 ≤ 2*d+1 := by omega
      have hs := sqStepThree (2*d+1) hh
      rw [show 2*(d+1)+1 = (2*d+1)+2 by omega, Nat.pow_succ 3 d]
      have hmul := Nat.mul_le_mul_left 3 ih
      omega

theorem linearPowThree (d : Nat) : 2*d+1 ≤ 3^d := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [Nat.pow_succ]
    omega

theorem penaltyLarge (p d : Nat) (hp : 9 ≤ p) : (2*d+1)^2 ≤ p^d := by
  have h := Nat.pow_le_pow_left (linearPowThree d) 2
  rw [← Nat.pow_mul, Nat.mul_comm d 2, Nat.pow_mul] at h
  exact Nat.le_trans h (Nat.pow_le_pow_left (show 3^2 ≤ p by omega) d)

def weight (p : Nat) : Nat := if p = 2 then 9 else if p = 3 ∨ p = 5 ∨ p = 7 then 4 else 1

def primeClass (p : Nat) : Prop := p = 2 ∨ p = 3 ∨ p = 5 ∨ p = 7 ∨ 9 ≤ p

theorem penaltyLocal (p d : Nat) (hp : primeClass p) :
    (2*d+1)^2 ≤ weight p * p^d := by
  rcases hp with h | h | h | h | h
  · subst p; exact penaltyTwo d
  · subst p; exact penaltyThree d
  · subst p; exact Nat.le_trans (penaltyThree d) (Nat.mul_le_mul_left 4 (Nat.pow_le_pow_left (by decide : 3 ≤ 5) d))
  · subst p; exact Nat.le_trans (penaltyThree d) (Nat.mul_le_mul_left 4 (Nat.pow_le_pow_left (by decide : 3 ≤ 7) d))
  · have hh : weight p = 1 := by
      simp [weight, show p ≠ 2 by omega, show p ≠ 3 by omega, show p ≠ 5 by omega, show p ≠ 7 by omega]
    rw [hh, Nat.one_mul]
    exact penaltyLarge p d h

theorem weightProd (ps : List Nat) : (ps.map weight).prod =
    9^(ps.count 2) * 4^(ps.count 3) * 4^(ps.count 5) * 4^(ps.count 7) := by
  induction ps with
  | nil => decide
  | cons p ps ih =>
    rw [List.map_cons, List.prod_cons, ih]
    by_cases h2 : p = 2
    · subst p
      simp [weight, Nat.pow_succ]
      ac_rfl
    · by_cases h3 : p = 3
      · subst p
        simp [weight, Nat.pow_succ]
        ac_rfl
      · by_cases h5 : p = 5
        · subst p
          simp [weight, Nat.pow_succ]
          ac_rfl
        · by_cases h7 : p = 7
          · subst p
            simp [weight, Nat.pow_succ]
            ac_rfl
          · simp [weight, h2,h3,h5,h7]

theorem weightBound (ps : List Nat) (hn : ps.Nodup) : (ps.map weight).prod ≤ 576 := by
  rw [weightProd]
  have hc := List.nodup_iff_count.mp hn
  have h2 := Nat.pow_le_pow_right (by decide : 0 < 9) (hc 2)
  have h3 := Nat.pow_le_pow_right (by decide : 0 < 4) (hc 3)
  have h5 := Nat.pow_le_pow_right (by decide : 0 < 4) (hc 5)
  have h7 := Nat.pow_le_pow_right (by decide : 0 < 4) (hc 7)
  exact Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul h2 h3) h5) h7

def Penalty (xs : List (Nat × Nat)) : Nat := (xs.map fun z => 2*z.2+1).prod

def Deficit (xs : List (Nat × Nat)) : Nat := (xs.map fun z => z.1^z.2).prod

theorem productPenaltyRaw (xs : List (Nat × Nat))
    (hp : ∀ z ∈ xs, primeClass z.1) :
    Penalty xs ^ 2 ≤ ((xs.map Prod.fst).map weight).prod * Deficit xs := by
  induction xs with
  | nil => decide
  | cons z zs ih =>
    have hz := penaltyLocal z.1 z.2 (hp z (by simp))
    have ht := ih (fun w hw => hp w (by simp [hw]))
    simp only [Penalty,Deficit,List.map_cons,List.prod_cons] at *
    rw [Nat.mul_pow]
    have h := Nat.mul_le_mul hz ht
    exact Nat.le_trans h (by simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]; omega)

theorem deficitPenalty (xs : List (Nat × Nat))
    (hn : (xs.map Prod.fst).Nodup) (hp : ∀ z ∈ xs, primeClass z.1) :
    Penalty xs ^ 2 ≤ 576 * Deficit xs := by
  exact Nat.le_trans (productPenaltyRaw xs hp)
    (Nat.mul_le_mul_right (Deficit xs) (weightBound _ hn))

-- If the means are within a factor two, the larger deficit is at most
-- 2304 times the square of the smaller.  All means use the same denominator.
theorem comparableDeficits (a b c d D : Nat) (hc : 0 < c)
    (ha : a ≤ d*c) (hb : D*c^2 ≤ 576*b^2) (hab : b ≤ 2*a) :
    D ≤ 2304*d^2 := by
  have h1 : b ≤ 2*d*c := calc
    b ≤ 2*a := hab
    _ ≤ 2*(d*c) := Nat.mul_le_mul_left 2 ha
    _ = 2*d*c := by ac_rfl
  have h2 := Nat.mul_le_mul_left 576 (Nat.pow_le_pow_left h1 2)
  have h3 : D*c^2 ≤ (2304*d^2)*c^2 := calc
    D*c^2 ≤ 576*b^2 := hb
    _ ≤ 576*(2*d*c)^2 := h2
    _ = (2304*d^2)*c^2 := by
      rw [Nat.mul_pow,Nat.mul_pow]
      change 576*(4*d^2*c^2) = 2304*d^2*c^2
      rw [← Nat.mul_assoc 576 (4*d^2) (c^2), ← Nat.mul_assoc 576 4 (d^2)]
  exact Nat.le_of_mul_le_mul_right h3 (Nat.pow_pos hc)

-- Bound the contribution of shared primary factors at a higher frequency.
theorem coefficientRatio (p v : Nat) (hp : 2 ≤ p) (hv : 1 ≤ v) :
    2*(v+1) ≤ p^(2*v) := by
  have aux : ∀ v : Nat, 1 ≤ v → 2*(v+1) ≤ 4^v := by
    intro v hv
    induction v with
    | zero => omega
    | succ v ih =>
      by_cases h : v=0
      · subst v; decide
      · have hh := Nat.mul_le_mul_right 4 (ih (by omega))
        rw [Nat.pow_succ]
        omega
  have h := aux v hv
  rw [Nat.pow_mul]
  exact Nat.le_trans h (Nat.pow_le_pow_left (Nat.pow_le_pow_left hp 2) v)

-- Two elementary consecutive-term bounds for the geometric majorants.
theorem ratioFive (j : Nat) (hj : 2 ≤ j) : (j+1)^5 ≤ 8*j^5 := by
  have h := Nat.pow_le_pow_left (show 2*(j+1) ≤ 3*j by omega) 5
  rw [Nat.mul_pow,Nat.mul_pow] at h
  have hh : 32*(j+1)^5 ≤ 32*(8*j^5) := by omega
  exact Nat.le_of_mul_le_mul_left hh (by decide)

theorem ratioSeven (j : Nat) (hj : 3 ≤ j) : (j+1)^7 ≤ 8*j^7 := by
  have h := Nat.pow_le_pow_left (show 3*(j+1) ≤ 4*j by omega) 7
  rw [Nat.mul_pow,Nat.mul_pow] at h
  have hh : 2187*(j+1)^7 ≤ 2187*(8*j^7) := by omega
  exact Nat.le_of_mul_le_mul_left hh (by decide)

theorem meanTailConstant : 2*2304*2*2^5 < 50^4 := by decide

theorem equalTailConstant : 2304*2*3^7 < 50^5 := by decide

theorem farTailConstant : 4 < 49 := by decide

theorem meanRatioConstant : 2*8 < 50^5 := by decide

theorem equalRatioConstant : 2*8 < 50^2 := by decide

-- The degree-seven Taylor truncation of e^4 already exceeds 50.
theorem expFourTruncation :
    5040 + 4*5040 + 16*2520 + 64*840 + 256*210 + 1024*42 + 4096*7 + 16384 > 50*5040 := by decide

#print axioms penaltyTwo
#print axioms penaltyThree
#print axioms linearPowThree
#print axioms penaltyLarge
#print axioms penaltyLocal
#print axioms weightProd
#print axioms weightBound
#print axioms productPenaltyRaw
#print axioms deficitPenalty
#print axioms comparableDeficits
#print axioms coefficientRatio
#print axioms ratioFive
#print axioms ratioSeven
#print axioms meanTailConstant
#print axioms equalTailConstant
#print axioms farTailConstant
#print axioms meanRatioConstant
#print axioms equalRatioConstant
#print axioms expFourTruncation

end StarFourier11
