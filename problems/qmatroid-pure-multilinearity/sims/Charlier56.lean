import Std

namespace Charlier56

/-- The pattern-weight sum is bounded by the base used in the defect estimate. -/
theorem pattern_base (q h : Nat) (hq : 2 ≤ q) (hh : 1 ≤ h) :
    q ^ (2*h+1) + q ^ (h+3) + q ^ (2*h+4) + q ≤ q ^ (2*h+5) := by
  have qp : 0 < q := by omega
  have double (n : Nat) : q^n + q^n ≤ q^(n+1) := by
    calc
      q^n + q^n = q^n * 2 := by omega
      _ ≤ q^n * q := Nat.mul_le_mul_left _ hq
      _ = q^(n+1) := (Nat.pow_succ q n).symm
  have q1 : q ≤ q ^ (2*h+1) := by
    have H := Nat.pow_le_pow_right qp (show 1 ≤ 2*h+1 by omega)
    simpa using H
  have q2 : q ^ (2*h+1) + q ≤ q ^ (2*h+2) := by
    have H := double (2*h+1)
    rw [show 2*h+1+1 = 2*h+2 by omega] at H
    omega
  have q3 : q ^ (h+3) ≤ q ^ (2*h+3) := Nat.pow_le_pow_right qp (by omega)
  have q4 : q ^ (2*h+2) ≤ q ^ (2*h+3) := Nat.pow_le_pow_right qp (by omega)
  have q5 := double (2*h+3)
  rw [show 2*h+3+1 = 2*h+4 by omega] at q5
  have q6 := double (2*h+4)
  rw [show 2*h+4+1 = 2*h+5 by omega] at q6
  omega

/-- The rank-choice exponent is charged only to expensive steps. -/
theorem rank_cost (a b e h rho : Nat) (he : b+2*e ≤ h)
    (hr : rho ≤ (2*a+b)*(b+2*e)) : rho ≤ 2*h*a+h*b := by
  have H := Nat.le_trans hr (Nat.mul_le_mul_left (2*a+b) he)
  rw [Nat.add_mul, Nat.mul_assoc] at H
  grind [Nat.mul_comm, Nat.mul_assoc, Nat.mul_left_comm]

/-- The affine tree counts degree q at free steps; the parameter tree does not. -/
theorem affine_exp (a b c e h rho : Nat) (hr : rho ≤ 2*h*a+h*b) :
    rho+a+3*b+e+(2*h+4)*c ≤ (2*h+1)*a+(h+3)*b+(2*h+4)*c+e := by
  simp only [Nat.add_mul]
  omega

theorem parameter_exp (a b c h rho : Nat) (hr : rho ≤ 2*h*a+h*b) :
    rho+2*b+(2*h+4)*c ≤ 2*h*a+(h+2)*b+(2*h+4)*c := by
  simp only [Nat.add_mul]
  omega

theorem cut_budget (q k b e h : Nat) (hq : 2 ≤ q) (hk : 1 ≤ k)
    (he : b+2*e ≤ h) : (q*q*k)^(b+e) ≤ (q*q*k)^h := by
  apply Nat.pow_le_pow_right
  · exact Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) (by omega)
  · omega

/-- For nonnegative integral x, the polynomial certificate has the right sign off x=1. -/
theorem sign_off_one (x p : Int) (hx : 2 ≤ x) : x * (2-x) * p^2 ≤ 0 := by
  have h1 : 0 ≤ x := by omega
  have h2 : 2-x ≤ 0 := by omega
  exact Int.mul_nonpos_of_nonpos_of_nonneg
    (Int.mul_nonpos_of_nonneg_of_nonpos h1 h2) (by
      rw [show (2 : Nat) = 1+1 by decide, Int.pow_succ, Int.pow_one]
      by_cases hp : 0 ≤ p
      · exact Int.mul_nonneg hp hp
      · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega))

/-- A falling factorial identity, valid also at negative integer arguments. -/
def fall (x : Int) : Nat → Int
  | 0 => 1
  | n+1 => fall x n * (x - (n : Int))

theorem fall_shift_product (x : Int) (n : Nat) :
    fall (x+1) (n+1) = (x+1)*fall x n := by
  induction n with
  | zero => simp [fall]
  | succ n ih =>
    change fall (x+1) (n+1) * (x+1-((n+1 : Nat) : Int)) =
      (x+1)*(fall x n * (x-(n : Int)))
    rw [ih, Int.natCast_succ]
    have H : x+1-((n : Int)+1) = x-(n : Int) := by omega
    rw [H, Int.mul_assoc]

theorem fall_shift (x : Int) (n : Nat) :
    fall (x+1) (n+1) = fall x (n+1) + ((n : Int)+1)*fall x n := by
  rw [fall_shift_product, fall, Int.mul_comm (fall x n), ← Int.add_mul]
  congr 1
  omega

/-- Abstract telescoping identity behind the Charlier shift, avoiding division. -/
theorem telescoping (A B : Nat → Int) (h0 : A 0 = B 0)
    (hs : ∀ i, A (i+1) = B (i+1) - B i) (n : Nat) :
    ((List.range (n+1)).map A).sum = B n := by
  induction n with
  | zero => simpa using h0
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Int.add_zero]
    rw [hs]
    omega

/-- Exact error comparison for K=2*l, l>=4, after clearing denominators. -/
theorem error_ratio (l : Nat) (hl : 4 ≤ l) :
    8*(2*l+1)*9801^l < 32768^l := by
  have H : ∀ j : Nat, 8*(2*(j+4)+1)*9801^(j+4) < 32768^(j+4) := by
    intro j
    induction j with
    | zero => decide
    | succ j ih =>
      have Hpoly : (2*(j+5)+1)*9801 ≤ (2*(j+4)+1)*32768 := by omega
      have Hmul := Nat.mul_le_mul_right (8*9801^(j+4)) Hpoly
      have Hlt := Nat.mul_lt_mul_of_pos_left ih (show 0 < 32768 by decide)
      rw [show j+1+4 = (j+4)+1 by omega, Nat.pow_succ, Nat.pow_succ]
      grind [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have h := H (l-4)
  rwa [show l-4+4 = l by omega] at h

/-- The three small-mean numerical margins in the uniform theorem. -/
theorem small_means : 2430 < 4096 ∧ 56 < 729 ∧ 56*3^6 < 7^6 := by decide

/-- Squared margin for the complex contour inequality, with v=2r-Re(z+w). -/
theorem contour_identity (r v : Rat) :
    (2*r-r*r+v)^2 - ((2*r-r*r)^2+2*r*r*v) = 4*r*(1-r)*v+v^2 := by
  grind

#print axioms pattern_base
#print axioms rank_cost
#print axioms affine_exp
#print axioms parameter_exp
#print axioms cut_budget
#print axioms sign_off_one
#print axioms fall_shift
#print axioms telescoping
#print axioms error_ratio
#print axioms small_means
#print axioms contour_identity
end Charlier56
