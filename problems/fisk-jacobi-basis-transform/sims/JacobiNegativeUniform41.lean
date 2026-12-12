import Std

namespace JacobiNegativeUniform41

-- Algebraic certificates for the weighted monomial estimate. Rational
-- variables here; the analytic argument uses the identical ordered-field proof.
theorem pow_add_rat (a : Rat) (m n : Nat) : a^(m+n) = a^m*a^n := by
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih =>
    rw [show m+(n+1)=m+n+1 by omega, Rat.pow_succ, ih, Rat.pow_succ, Rat.mul_assoc]

theorem mul_le_mul_nn {a b c d : Rat} (h1 : a ≤ b) (h2 : c ≤ d)
    (ha : 0 ≤ a) (hc : 0 ≤ c) : a*c ≤ b*d := by
  have hb : 0 ≤ b := Rat.le_trans ha h1
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1 hc)
    (Rat.mul_le_mul_of_nonneg_left h2 hb)

theorem pow_mono_nn (a b : Rat) (ha : 0 ≤ a) (hab : a ≤ b) (n : Nat) :
    a^n ≤ b^n := by
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    exact mul_le_mul_nn ih hab (Rat.pow_nonneg ha) ha

theorem pow_mul_rat (a b : Rat) (n : Nat) : (a*b)^n=a^n*b^n := by
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih =>
    rw [Rat.pow_succ,ih,Rat.pow_succ,Rat.pow_succ]
    grind

theorem partial_power (M A X : Rat) (hM : 0 ≤ M) (hA : M ≤ A)
    (hX : 0 ≤ X) (k i : Nat) (hki : k ≤ i) :
    M^(i-k)*A^k*X^i ≤ (A*X)^i := by
  have hA0 : 0 ≤ A := Rat.le_trans hM hA
  have h := pow_mono_nn M A hM hA (i-k)
  have h' := Rat.mul_le_mul_of_nonneg_right h (Rat.pow_nonneg (n:=k) hA0)
  rw [←pow_add_rat, show i-k+k=i by omega] at h'
  have h'' := Rat.mul_le_mul_of_nonneg_right h' (Rat.pow_nonneg (n:=i) hX)
  rw [pow_mul_rat]
  exact h''

theorem weighted_floor (M A B X Y : Rat) (hM : 0 ≤ M) (hA : M ≤ A) (hB : M ≤ B)
    (hX : 0 ≤ X) (hY : 0 ≤ Y) (hXY : 1 ≤ X+Y) : M ≤ A*X+B*Y := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hA hX
  have h2 := Rat.mul_le_mul_of_nonneg_right hB hY
  have h3 := Rat.mul_le_mul_of_nonneg_left hXY hM
  grind

theorem graded_monomial (M A B X Y : Rat)
    (hM : 0 ≤ M) (hA : M ≤ A) (hB : M ≤ B) (hX : 0 ≤ X) (hY : 0 ≤ Y)
    (hXY : 1 ≤ X+Y) (i j k l d : Nat) (hki : k ≤ i) (hlj : l ≤ j) (hij : i+j ≤ d) :
    M^(d-k-l)*(A^k*B^l*X^i*Y^j) ≤ (A*X+B*Y)^d := by
  let w := A*X+B*Y
  have hA0 : 0 ≤ A := Rat.le_trans hM hA
  have hB0 : 0 ≤ B := Rat.le_trans hM hB
  have hAX : 0 ≤ A*X := Rat.mul_nonneg hA0 hX
  have hBY : 0 ≤ B*Y := Rat.mul_nonneg hB0 hY
  have hw : M ≤ w := weighted_floor M A B X Y hM hA hB hX hY hXY
  have hw0 : 0 ≤ w := Rat.le_trans hM hw
  have h1 := partial_power M A X hM hA hX k i hki
  have h2 := partial_power M B Y hM hB hY l j hlj
  have hn1 : 0 ≤ M^(i-k)*A^k*X^i := Rat.mul_nonneg (Rat.mul_nonneg (Rat.pow_nonneg hM) (Rat.pow_nonneg hA0)) (Rat.pow_nonneg hX)
  have hn2 : 0 ≤ M^(j-l)*B^l*Y^j := Rat.mul_nonneg (Rat.mul_nonneg (Rat.pow_nonneg hM) (Rat.pow_nonneg hB0)) (Rat.pow_nonneg hY)
  have h3 := mul_le_mul_nn h1 h2 hn1 hn2
  have hxw : A*X ≤ w := by unfold w; grind
  have hyw : B*Y ≤ w := by unfold w; grind
  have h4 := mul_le_mul_nn (pow_mono_nn (A*X) w hAX hxw i)
    (pow_mono_nn (B*Y) w hBY hyw j) (Rat.pow_nonneg hAX) (Rat.pow_nonneg hBY)
  rw [←pow_add_rat] at h4
  have h5 := Rat.le_trans h3 h4
  have h6 := mul_le_mul_nn (pow_mono_nn M w hM hw (d-(i+j))) h5
    (Rat.pow_nonneg hM) (Rat.mul_nonneg hn1 hn2)
  rw [←pow_add_rat, show d-(i+j)+(i+j)=d by omega] at h6
  have h7 : M^(d-k-l)=M^(d-(i+j))*M^(i-k)*M^(j-l) := by
    rw [←pow_add_rat, ←pow_add_rat]
    congr 1 <;> omega
  rw [h7]
  have h8 : M^(d-(i+j))*M^(i-k)*M^(j-l)*(A^k*B^l*X^i*Y^j) =
    M^(d-(i+j))*(M^(i-k)*A^k*X^i*(M^(j-l)*B^l*Y^j)) := by grind
  rw [h8]
  exact h6

#print axioms pow_add_rat
#print axioms partial_power
#print axioms weighted_floor
#print axioms graded_monomial
end JacobiNegativeUniform41
