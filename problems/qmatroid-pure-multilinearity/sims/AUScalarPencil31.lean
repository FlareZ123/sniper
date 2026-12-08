import Std

/- Arithmetic cores for the all-degree scalar-subpencil and trace-zero proofs.
   Polynomial UFD, rank-one incidence and matrix geometry are analytic. -/
namespace AUScalarPencil31

-- The coefficient identities have degree strictly below |K|=2^(r+2).
theorem weightDegree (r j : Nat) (hj : j < r) :
    4 * (2^r - 2^j) < 2^(r+2) := by
  have hp : 0 < 2^j := Nat.two_pow_pos j
  have hr : 2^j ≤ 2^r := Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_of_lt hj)
  rw [Nat.pow_add]
  simp only [Nat.reducePow]
  omega

-- Adjacent weights: w_j = 2^r-2^j, w_top = 2^(r-1).
theorem adjacentWeights (r j : Nat) (hj : j+1 < r) :
    2 * (2^r - 2^j) = (2^r - 2^(j+1)) + 2 * (2^r - 2^(r-1)) := by
  have hpos : 0 < r := by omega
  have hr : 2^r = 2^(r-1)*2 := by
    rw [← Nat.pow_succ, show (r-1).succ = r by omega]
  have hjr : 2^(j+1) ≤ 2^r := Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_of_lt hj)
  have hjr' : 2^j ≤ 2^r := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega)
  rw [Nat.pow_succ 2 j] at hjr ⊢
  omega

-- Reverse-index valuation recurrence: a(0)=top, 2*a(k+1)=a(k)+2*top.
-- The top valuation is a multiple of 2^k, for every available step k.
theorem valFormula (a : Nat → Nat) (t n : Nat)
    (h0 : a 0 = t) (h : ∀ i < n, 2*a (i+1) = a i + 2*t) :
    2^n * a n + t = 2^(n+1)*t := by
  induction n with
  | zero => simp [h0]; omega
  | succ n ih =>
    have hb := h n (Nat.lt_succ_self n)
    have ha := ih (fun i hi => h i (Nat.lt_trans hi (Nat.lt_succ_self n)))
    calc
      2^(n+1) * a (n+1) + t = 2^n * (2*a (n+1)) + t := by rw [Nat.pow_succ, Nat.mul_assoc]
      _ = 2^n * (a n + 2*t) + t := by rw [hb]
      _ = (2^n*a n + t) + 2^(n+1)*t := by
        rw [Nat.mul_add, Nat.pow_succ, Nat.mul_assoc]
        omega
      _ = 2^(n+1)*t + 2^(n+1)*t := by rw [ha]
      _ = 2*(2^(n+1)*t) := by omega
      _ = 2^(n+1+1)*t := by
        rw [Nat.pow_succ 2 (n+1), Nat.mul_comm (2^(n+1)) 2, Nat.mul_assoc]

theorem valDivisibility (a : Nat → Nat) (t n : Nat)
    (h0 : a 0 = t) (h : ∀ i < n, 2*a (i+1) = a i + 2*t) : 2^n ∣ t := by
  have hf := valFormula a t n h0 h
  rw [Nat.pow_succ] at hf
  have hh : 2^n * (a n) + t = 2^n * (2*t) := by
    rw [← Nat.mul_assoc]; exact hf
  refine ⟨2*t-a n, ?_⟩
  rw [Nat.mul_sub_left_distrib]
  omega

-- No nonzero trace-zero scalar subspace survives the fixed-point count.
theorem fixedPointCount (s l f : Nat)
    (h1 : 3*f+1 = 4*2^s) (h2 : f+1 = 2^l) : s = 0 ∧ l = 1 ∧ f = 1 := by
  cases l with
  | zero =>
    simp at h2
    have hp := Nat.two_pow_pos s
    omega
  | succ l =>
    cases l with
    | zero =>
      simp at h2
      have hs : 2^s = 1 := by omega
      have hz : s=0 := by
        cases s with
        | zero => rfl
        | succ s =>
          rw [Nat.pow_succ] at hs
          have hp := Nat.two_pow_pos s
          omega
      exact ⟨hz,rfl,h2⟩
    | succ l =>
      rw [Nat.pow_succ, Nat.pow_succ] at h2
      omega

-- A nonzero class of trace zero contributes one generator to F, and the
-- Q/2 nonfixed transpositions contribute distinct additional classes.
theorem generatorDimension (d e : Nat) (hd : 1 ≤ d)
    (h : 2^(d-1)+1 ≤ 2^e-1) : d ≤ e := by
  by_cases hn : d ≤ e
  · exact hn
  · have he : e ≤ d-1 := by omega
    have hp : 2^e ≤ 2^(d-1) := Nat.pow_le_pow_right (by decide : 0 < 2) he
    have hp0 := Nat.two_pow_pos e
    have hp1 := Nat.two_pow_pos (d-1)
    omega

-- The ratio fiber bound for projective quadratics is far below Q+1.
theorem ratioBound (r : Nat) : 2*(2^r-1) < 2^(r+2)+1 := by
  rw [Nat.pow_add]
  simp only [Nat.reducePow]
  have hp := Nat.two_pow_pos r
  omega

#print axioms weightDegree
#print axioms adjacentWeights
#print axioms valFormula
#print axioms valDivisibility
#print axioms fixedPointCount
#print axioms generatorDimension
#print axioms ratioBound
end AUScalarPencil31
