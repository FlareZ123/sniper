import Std

namespace NearestLog23

-- Algebra underlying the monotonicity of the weighted Lagrange coefficients.
-- The parameter u = a/H is in [0,1/2], and j is a positive node index.
theorem weight_comparison (j u : Rat) (hj : 0 < j) (hu : 0 ≤ u) (hu2 : u ≤ 1/2) :
    (j+u)^2*(2*j+2+u) < (j+1)*(j+1+u)*(2*j+u) := by
  have hu_sq : u*u ≤ u*(1/2) := Rat.mul_le_mul_of_nonneg_left hu2 hu
  have hu_quarter : u*(1/2) ≤ (1/2)*(1/2) := Rat.mul_le_mul_of_nonneg_right hu2 (by grind)
  have hus : u^2 ≤ 1/4 := by grind
  have h1 : 0 < 1-u := by grind
  have h2 : 0 < 2-3*u^2 := by grind
  have h3 : 0 ≤ 1-u-u^2 := by grind
  have h4 : 0 < 2*j*j*(1-u) := Rat.mul_pos (Rat.mul_pos (Rat.mul_pos (by decide) hj) hj) h1
  have h5 : 0 < j*(2-3*u^2) := Rat.mul_pos hj h2
  have h6 : 0 ≤ u*(1-u-u^2) := Rat.mul_nonneg hu h3
  have he : (j+1)*(j+1+u)*(2*j+u)-(j+u)^2*(2*j+2+u) =
      2*j*j*(1-u)+j*(2-3*u^2)+u*(1-u-u^2) := by grind
  grind

-- Removing the evaluation offset from the successive-node ratio can only
-- increase it (the manuscript uses D = j(j+u), E = (j+1)(j+1+u)).
theorem offset_cross (D E t : Rat) (_hD : 0 < D) (hE : D < E) (ht : 0 < t) :
    (D-t)*E < D*(E-t) := by
  have h : 0 < t*(E-D) := Rat.mul_pos ht (by grind)
  grind

-- A finite alternating sum of decreasing nonnegative values lies between
-- zero and its first term.  Use pairs, with no numerical cutoff.
def alt : List Rat → Rat
  | [] => 0
  | x :: xs => x - alt xs

def below (x : Rat) : List Rat → Prop
  | [] => 0 ≤ x
  | y :: ys => y ≤ x ∧ below y ys

theorem alt_bounded (x : Rat) (xs : List Rat) (h : below x xs) :
    0 ≤ alt (x :: xs) ∧ alt (x :: xs) ≤ x := by
  induction xs generalizing x with
  | nil => simp only [below] at h; simp only [alt]; grind
  | cons y ys ih =>
    have hb : y ≤ x ∧ below y ys := h
    have hs := ih y hb.2
    simp only [alt] at *
    grind

-- The first weight's telescoping product is K(2+u)/(K+1+u),
-- hence is strictly below 2+u.  This is its cleared-denominator form.
theorem first_weight_bound (K u : Rat) (_hK : 0 < K) (hu : 0 ≤ u) :
    K*(2+u) < (K+1+u)*(2+u) := by
  have h : 0 < (1+u)*(2+u) := Rat.mul_pos (by grind) (by grind)
  grind

-- For integers n <= 2^K with K >= 1, the truncation error n/2^(2K)
-- is at most 1/2^K.  The scaled sum of interpolation error weights
-- is then bounded independently of K.
theorem nat_le_two_pow (K : Nat) : K ≤ 2^K := by
  induction K with
  | zero => decide
  | succ k ih =>
    have hp : 0 < 2^k := Nat.pow_pos (by grind)
    rw [Nat.pow_succ]
    omega

theorem truncation_scale (n K : Nat) (hn : n ≤ 2^K) :
    n*K ≤ 2^(2*K) := by
  rw [show 2*K=K+K by omega, Nat.pow_add]
  exact Nat.mul_le_mul hn (nat_le_two_pow K)

#print axioms weight_comparison
#print axioms offset_cross
#print axioms alt_bounded
#print axioms first_weight_bound
#print axioms nat_le_two_pow
#print axioms truncation_scale

end NearestLog23
