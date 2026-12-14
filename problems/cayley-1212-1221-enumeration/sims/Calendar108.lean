import Lean

/-!
Scalar core of the effective weighted scaffold bound (#4002).
These are rational polynomial inequalities and natural-number size bounds.
The analytic template/entropy argument is in the accompanying manuscripts.
-/
namespace Calendar108

theorem sq (x : Rat) : 0 ≤ x*x := by
  rcases (@Rat.le_total 0 x) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have := Rat.mul_nonneg hn hn
    grind

/-- After clearing denominators in the disjoint marker adjustment. -/
theorem marker (d y o : Rat) :
    d * (d+y) * (d+y+o) = (d+y+o) * d * (d+y) := by grind

/-- Charge in a direction and the two terms in its span estimate. -/
theorem directed_pair (l a b phi : Rat)
    (hl : 2*l ≥ 2*b + a) (ha : 0 ≤ a) (hp : phi ≥ l+b) :
    4*(2*l+8*b)+a ≤ 20*phi := by grind

/-- Loss minus entropy savings, x = v^(1/3) W^(1/6).
    The tangent point 33/5 gives the desired bound without irrational constants. -/
theorem cubic_loss (x : Rat) (hx : 0 ≤ x) :
    648*x ≤ 5*x*x*x + 2880 := by
  have hp : 0 ≤ 5*x+66 := by grind
  have := Rat.mul_nonneg (sq (5*x-33)) hp
  grind

/-- If the cropped mean is at least b/4608 and the second moment
    is at most b times the mean, the Taylor weight loses at least 2^(-14). -/
theorem depth_moment (m s : Rat) (hm : 1 ≤ 4608*m) (hs : s ≤ m) :
    16384*(2 - 2*m + s) ≤ 2*16383 := by grind

/-- Variance of the exit stock fraction is paid by second-moment increase. -/
theorem exit_variance (m2 m r : Rat) (hr : 0 ≤ r) (h : r ≤ m) :
    m2 - m*m ≤ m2 - r*r := by
  have := Rat.mul_nonneg (show 0 ≤ m-r by grind) (show 0 ≤ m+r by grind)
  grind

/-- Actual final action loss after both the entropy and rate errors.
    y(1+128xz) ≥ x(1−72z). -/
theorem calendar_loss (x y z : Rat) (hx : 0 ≤ x) (hb : 2*x ≤ 1) (hz : 0 ≤ z)
    (h : x*(1-72*z) ≤ y*(1+128*x*z)) :
    x ≤ y+100*z := by
  by_cases hxy : y ≤ x
  · have ha := Rat.mul_le_mul_of_nonneg_right hb hz
    have hb' := Rat.mul_le_mul_of_nonneg_left (show 2*y ≤ 1 by grind)
      (Rat.mul_nonneg hx hz)
    grind
  · grind

/-- Convert the square-root error to the original squared objective. -/
theorem squared_loss (k s e : Rat) (hk : 0 ≤ k) (hs : 0 ≤ s)
    (hb : 2*k ≤ 1) (he : 0 ≤ e) (h : k ≤ s+e) :
    27*k*k ≤ 27*s*s+27*e := by
  rcases (@Rat.le_total k s) with hl | hl
  · have := Rat.mul_nonneg (show 0 ≤ s-k by grind) (show 0 ≤ k+s by grind)
    grind
  · have h1 := Rat.mul_le_mul_of_nonneg_right (show k+s ≤ 1 by grind)
      (show 0 ≤ k-s by grind)
    grind

theorem dyadic_step (j : Nat) (hj : 16 ≤ j) :
    100*(j+2)*(j+2)+34 ≤ 2*(100*j*j+34) := by
  have hj' := Nat.mul_le_mul_right j hj
  grind

/-- j=2k+32 works uniformly for target accuracy 2^(-k). -/
theorem dyadic (k : Nat) :
    27*(100*(2*k+32)*(2*k+32)+34) < 2^(k+32) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 2*k.succ+32 = 2*k+32+2 by omega,
        show k.succ+32 = (k+32).succ by omega, Nat.pow_succ]
    have h := dyadic_step (2*k+32) (by omega)
    exact (show ∀ x y z : Nat, x ≤ 2*y → 27*y < z → 27*x < z*2 by omega) _ _ _ h ih

theorem precision (k : Nat) :
    2^k * (27*(100*(2*k+32)*(2*k+32)+34)) < 2^(2*k+32) := by
  have heq : 2^(2*k+32) = 2^k * 2^(k+32) := by
    rw [← Nat.pow_add, show k+(k+32) = 2*k+32 by omega]
  rw [heq]
  exact Nat.mul_lt_mul_of_pos_left (dyadic k) (Nat.pow_pos (by decide))

/-- The prelude and depth bootstrap use these inequalities at every j. -/
theorem large_calendar (j : Nat) (hj : 16 ≤ j) :
    65536 ≤ 2^j ∧ 24*j < 2^j := by
  constructor
  · exact Nat.pow_le_pow_right (by decide : 0 < 2) hj
  · induction j with
    | zero => omega
    | succ j ih =>
      by_cases h : j = 15
      · subst j; decide
      have hh : 16 ≤ j := by omega
      have hi := ih hh
      rw [Nat.pow_succ]
      omega

/-- log R ≤ 512 N², depth 65536 N, plus two exterior privates. -/
theorem log_size (n : Nat) (h : 1 ≤ n) :
    2 + 512*n*n*(65536*n) ≤ 2^26*n*n*n := by
  have h2 := Nat.mul_le_mul h h
  have h3 := Nat.mul_le_mul h2 h
  grind

#print axioms marker
#print axioms directed_pair
#print axioms cubic_loss
#print axioms depth_moment
#print axioms exit_variance
#print axioms calendar_loss
#print axioms squared_loss
#print axioms dyadic_step
#print axioms dyadic
#print axioms precision
#print axioms large_calendar
#print axioms log_size
end Calendar108
