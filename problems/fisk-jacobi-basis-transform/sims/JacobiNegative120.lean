import Std

namespace JacobiNegative120

/-- Products of rational powers with natural exponents. -/
theorem pow_add (a : Rat) (m n : Nat) : a^(m+n) = a^m*a^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ]; grind

theorem pow_base_mono (a b : Rat) (ha : 0 ≤ a) (hab : a ≤ b) (n : Nat) :
    a^n ≤ b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ih ha)
      (Rat.mul_le_mul_of_nonneg_left hab (Rat.pow_nonneg (Rat.le_trans ha hab)))

theorem one_pow (n : Nat) : (1 : Rat)^n = 1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Rat.pow_succ, ih]; grind

theorem pow_exp_mono (a : Rat) (ha : 1 ≤ a) (m n : Nat) (hmn : m ≤ n) :
    a^m ≤ a^n := by
  have h0 : 0 ≤ a := by grind
  have h1 : (1 : Rat)^(n-m) ≤ a^(n-m) := pow_base_mono 1 a (by decide) ha _
  have he : n = m+(n-m) := by omega
  calc
    a^m = a^m * (1 : Rat)^(n-m)  := by rw [one_pow]; grind
    _ ≤ a^m * a^(n-m) := Rat.mul_le_mul_of_nonneg_left h1 (Rat.pow_nonneg h0)
    _ = a^n := by rw [←pow_add, ←he]

/-- Core normalized monomial estimate. The local parameter is A+B*r,
    where r=Y/X belongs to [0,1]. No bound on B/A is required. -/
theorem monomial_bound (A B r : Rat) (k l j d : Nat)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hr : 0 ≤ r) (hr1 : r ≤ 1)
    (hW : 1 ≤ A+B*r) (hkl : k+l ≤ d) (_hlj : l ≤ j) :
    A^k * (B*r)^l * r^(j-l) ≤ (A+B*r)^d := by
  let W := A+B*r
  have hBr : 0 ≤ B*r := Rat.mul_nonneg hB hr
  have hW0 : 0 ≤ W := by grind
  have hAr : A ≤ W := by grind
  have hBrW : B*r ≤ W := by grind
  have h1 := pow_base_mono A W hA hAr k
  have h2 := pow_base_mono (B*r) W hBr hBrW l
  have h3 := pow_base_mono r 1 hr hr1 (j-l)
  have h4 : 0 ≤ A^k*(B*r)^l := Rat.mul_nonneg (Rat.pow_nonneg hA) (Rat.pow_nonneg hBr)
  calc
    _ ≤ A^k*(B*r)^l * (1 : Rat)^(j-l) := Rat.mul_le_mul_of_nonneg_left h3 h4
    _ = A^k*(B*r)^l := by rw [one_pow]; grind
    _ ≤ W^k*(B*r)^l := Rat.mul_le_mul_of_nonneg_right h1 (Rat.pow_nonneg hBr)
    _ ≤ W^k*W^l := Rat.mul_le_mul_of_nonneg_left h2 (Rat.pow_nonneg hW0)
    _ = W^(k+l) := (pow_add W k l).symm
    _ ≤ W^d := pow_exp_mono W hW _ _ hkl

/-- The order-two-degree-raising terms in the Toda recurrence vanish
    on every pair of monomials of equal highest total X,Y degree. -/
theorem top_pair_cancellation (i j k l : Int) (h : i+j=k+l) :
    (i-k)*(i+j-k-l)=0 ∧ (j-l)*(i+j-k-l)=0 := by
  have h0 : i+j-k-l=0 := by omega
  simp [h0]

/-- Strict dominance of the leading term over a degree-one-smaller remainder. -/
theorem leading_dominates (C E W : Rat) (d : Nat)
    (_hC : 0 < C) (_hE : 0 ≤ E) (hW : 1 ≤ W) (h : E < C*W) :
    E*W^d < C*W^(d+1) := by
  have hw0 : 0 < W := by grind
  have hp : 0 < W^d := Rat.pow_pos hw0
  rw [Rat.pow_succ]
  have hh : E*W^d < (C*W)*W^d := Rat.mul_lt_mul_of_pos_right h hp
  grind

#print axioms pow_add
#print axioms pow_base_mono
#print axioms one_pow
#print axioms pow_exp_mono
#print axioms monomial_bound
#print axioms top_pair_cancellation
#print axioms leading_dominates
end JacobiNegative120
