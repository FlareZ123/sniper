import Std

/-! Dencil endpoint coefficient positivity: exact rational algebra and
    unbounded coefficientwise recurrence lemmas. No external mathlib. -/
namespace Dencil44

set_option maxHeartbeats 1000000

def c (n : Rat) : Rat := 2/3 + 1/(2*(n+1))

theorem comparison_recurrence (n t : Rat) (hn : 0 < n) :
    2*(1+t)*(1+c n*t)*(1+t/n) + n*(1+c (n-1)*t) -
      (n+2)*(1+c (n+1)*t)*(1+t/(n+1))*(1+t/n) =
      t^2*((2*n+3)+(4*n+3)*t)/(6*n*(n+1)) := by
  unfold c
  grind

theorem comparison_base1 (t : Rat) :
    1+t-(1+c 1*t) = t/12 := by unfold c; grind

theorem comparison_base2 (t : Rat) :
    (1+2*(1+t)^2)/3-(1+c 2*t)*(1+t/2) = t^2/4 := by
  unfold c; grind

-- Turan determinant step for A_j = j*g_j(a).
theorem turan_step (n a A B : Rat) (hn : 0 < n) :
    let C := 2*a*B/(n+1)+A
    B^2-A*C + (A^2-(B-2*a*A/n)*B) = 2*a*A*B/(n*(n+1)) := by
  dsimp; grind

-- Endpoint linear expression for the odd n parity sums.
theorem endpoint_linear (n t T E O : Rat) (h : n*T = 2*t*E) :
    let a := 1+t
    let U := T+2*(E+O)
    let V := (n-a)*U+a*T
    n^2*U-(a+n)*V = 2*a*(E+a*O) := by
  dsimp; grind

-- Algebra for the two-step C-difference after cancelling (1+t).
theorem difference_identity (n t A B J : Rat) (hn : 0 < n)
    (hj : A+B = (1+t)*J) :
    let a := 1+t
    let M := (2*n+3+t)/((n+1)*(n+2))
    let D := ((n+3)*t+2*n+3)/((n+1)*(n+2))
    let E := n*A/2
    let O := (n+1)*B/2-t*A
    2*((1+t*M)*(B+a*A)+M*(E+a*O)) =
      a*((2*a+n*M)*J+D*B) := by
  dsimp
  have hd : 0 < (n+1)*(n+2) := Rat.mul_pos (by grind) (by grind)
  grind

theorem adjacent_g_sum (n t A B J : Rat) (hn : 0 < n)
    (hj : A+B = (1+t)*J) :
    A+2*B+(2*t*B+n*A)/(n+2) =
      (1+t)*(2*(n+1)/(n+2)*J+2/(n+2)*B) := by grind

-- Coefficients of the two lower-bound factors in Delta C.
theorem lower_j_factor (n t : Rat) (hn : 0 < n) :
    let M := (2*n+3+t)/((n+1)*(n+2))
    let p := 2*(n+1)/(n+2)
    2*p*(1+c n*t)-(2*(1+t)+n*M) =
      (-n+(2*n^2+n+2)*t/3)/((n+1)*(n+2)) := by
  dsimp; unfold c; grind

theorem lower_b_factor (n t : Rat) (hn : 0 < n) :
    let D := ((n+3)*t+2*n+3)/((n+1)*(n+2))
    4*(1+c n*t)/(n+2)-D =
      (2*n+1+5*(n+1)*t/3)/((n+1)*(n+2)) := by
  dsimp; unfold c; grind

-- Polynomial coefficient sequences (finite support is unnecessary here).
abbrev Coeff := Nat → Rat
def NN (f : Coeff) : Prop := ∀ k, 0 ≤ f k
def Bound (f : Coeff) (b : Rat) : Prop := ∀ k, f (k+1) ≤ b*f k
def T (f : Coeff) : Coeff
  | 0 => 0
  | k+1 => f k
def lin (a b : Rat) (f : Coeff) : Coeff := fun k => a*f k+b*T f k

theorem nn_lin (f : Coeff) (a b : Rat) (hf : NN f)
    (ha : 0 ≤ a) (hb : 0 ≤ b) : NN (lin a b f) := by
  intro k
  cases k with
  | zero =>
    simp [lin,T]
    have h0 := Rat.mul_nonneg ha (hf 0)
    grind
  | succ k =>
    simp [lin,T]
    exact Rat.add_nonneg (Rat.mul_nonneg ha (hf (k+1))) (Rat.mul_nonneg hb (hf k))

theorem bound_weaken (f : Coeff) (b B : Rat) (hf : NN f) (h : Bound f b)
    (hb : b ≤ B) : Bound f B := by
  intro k
  exact Rat.le_trans (h k) (Rat.mul_le_mul_of_nonneg_right hb (hf k))

-- Multiplying by (1+c*t) adds at most c to the coefficient-ratio bound.
theorem bound_lin (f : Coeff) (b c : Rat) (hf : NN f) (h : Bound f b)
    (_hb : 0 ≤ b) (hc : 0 ≤ c) : Bound (lin 1 c f) (b+c) := by
  intro k
  cases k with
  | zero =>
    have h0 := h 0
    simp [lin,T] at *
    grind
  | succ k =>
    have h0 := h k
    have h1 := h (k+1)
    have h2 := Rat.mul_le_mul_of_nonneg_left h0 hc
    have hn0 := hf k
    have hn1 := hf (k+1)
    have hn2 := Rat.mul_nonneg hc hn0
    have hsum : f (k+2)+c*f (k+1) ≤ b*(f (k+1)+c*f k) := by grind
    have hp : 0 ≤ f (k+1)+c*f k := Rat.add_nonneg hn1 hn2
    have hstep := Rat.mul_le_mul_of_nonneg_right (show b ≤ b+c by grind) hp
    simp [lin,T]
    exact Rat.le_trans hsum hstep

-- At indices k>=2 the factor (1+2*t) preserves the old ratio bound;
-- only the first coefficient requires a new check.
theorem ratio_step (f g h : Coeff) (b s q : Rat)
    (hs : 0 ≤ s) (hq : 0 ≤ q)
    (hf : Bound f b) (hg : Bound g b)
    (hrecur : ∀ k, h k = s*(f k+2*T f k+q*g k))
    (hfirst : h 1 ≤ b*h 0) : Bound h b := by
  intro k
  cases k with
  | zero => exact hfirst
  | succ k =>
    have h0 := hf k
    have h1 := hf (k+1)
    have h2 := hg (k+1)
    have h3 := Rat.mul_le_mul_of_nonneg_left h2 hq
    have h4 := Rat.mul_le_mul_of_nonneg_left h0 (by decide : (0:Rat) ≤ 2)
    have h5 : f (k+1+1)+2*f (k+1)+q*g (k+1+1) ≤
        b*(f (k+1)+2*f k+q*g (k+1)) := by grind
    have h6 := Rat.mul_le_mul_of_nonneg_left h5 hs
    rw [hrecur, hrecur]
    simp [T]
    grind

-- If the lower factor is -n+K*t and the coefficient ratio is strictly
-- below K/n, every nonconstant coefficient with positive predecessor
-- is positive.  This is the final sign argument, not finite sampling.
theorem strict_linear_factor (f : Coeff) (n K b : Rat)
    (hn : 0 < n) (hb : n*b < K) (h : Bound f b)
    (k : Nat) (hp : 0 < f k) : 0 < lin (-n) K f (k+1) := by
  have h0 := Rat.mul_le_mul_of_nonneg_left (h k) (Rat.le_of_lt hn)
  have h1 := Rat.mul_lt_mul_of_pos_right hb hp
  simp [lin,T]
  grind

-- Exact degree-three and degree-five normalizations, base of induction.
theorem base_three (t : Rat) :
    (4*(1+t)^2-2*(1+t)-3)*2/3 = -2/3+4*t+8*t^2/3 := by grind

-- Exact cross-multiplied source normalization in degrees 3 and 5.
def endpointPoly (n a U V H : Rat) : Rat :=
  n^2*U^2-2*a*U*V-V^2-2*H*(n^2*U-(a+n)*V)

theorem base_three_literal (t : Rat) :
    let a := 1+t
    endpointPoly 3 a (4*a^3/3+2*a/3) (4*a^2) (a*(a+1)*(a+2)/6) =
      t*a^3*(-2/3+4*t+8*t^2/3) := by
  dsimp; unfold endpointPoly; grind

theorem base_five_literal (t : Rat) :
    let a := 1+t
    endpointPoly 5 a (4*a^5/15+4*a^3/3+2*a/5) (8*a^4/3+16*a^2/3)
      (a*(a+1)*(a+2)*(a+3)*(a+4)/120) =
      t*a^3*(-13/15+473*t/90+529*t^2/90+13*t^3/3+53*t^4/15+71*t^5/45+13*t^6/45) := by
  dsimp; unfold endpointPoly; grind

theorem even_ratio_difference (k O : Rat) (hk : 0 < k) :
    (2+1/(k+1))*(O+1/(2*k+1))-(2+1/k)*O =
      -O/(k*(k+1))+(2*k+3)/((k+1)*(2*k+1)) := by grind

theorem odd_ratio_difference (k O : Rat) (hk : 0 < k) :
    (2+1/k)*O-2*(2*k+1)/(2*k+2)*(O+1/(2*k+1)) =
      (1/k+1/(k+1))*O-1/(k+1) := by grind

theorem harmonic_increment (n O : Rat) (hn : 1 < n) :
    1/(n+1)+1/(n+2)+2*(n+2)/(n+1)*(O+1/n)-2*n/(n-1)*O =
      1/(n+1)+1/(n+2)+2*(n+2)/(n*(n+1))-4*O/((n-1)*(n+1)) := by grind

theorem threshold_increment (n : Rat) (hn : 0 < n) :
    (2*(n+2)^2+(n+2)+2)/(3*(n+2))-(2*n^2+n+2)/(3*n) =
      4/3-4/(3*n*(n+2)) := by grind

theorem base_margin : (217:Rat)/60 < 57/15 ∧ (1:Rat)/6+1/7+7/15 < 1 := by decide +kernel

#print axioms base_three_literal
#print axioms base_five_literal
#print axioms even_ratio_difference
#print axioms odd_ratio_difference
#print axioms harmonic_increment
#print axioms threshold_increment
#print axioms base_margin
#print axioms comparison_recurrence
#print axioms comparison_base1
#print axioms comparison_base2
#print axioms turan_step
#print axioms endpoint_linear
#print axioms difference_identity
#print axioms adjacent_g_sum
#print axioms lower_j_factor
#print axioms lower_b_factor
#print axioms nn_lin
#print axioms bound_weaken
#print axioms bound_lin
#print axioms ratio_step
#print axioms strict_linear_factor
#print axioms base_three
end Dencil44
