import Std.Tactic
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace PoissonCharacter78

-- At a unit character value x+iy, the squared increment is 2(1-x).
theorem unit_increment (x y : Rat) (h : x*x+y*y=1) :
    (x-1)^2+y^2=2*(1-x) := by grind

-- Pair-character weights: the real and imaginary parts of
-- conjugate(chi(a)-1)*(chi(a)-1).
theorem conjugate_product (x y : Rat) :
    (x-1)*(x-1)-(-y)*y=(x-1)^2+y^2 ∧
    (x-1)*y+(-y)*(x-1)=0 := by constructor <;> grind

-- Formal finite-sum product identity for real/imaginary pair tests.
def sum (xs : List Rat) := xs.foldr (·+·) 0

def row (x : Rat) (ys : List Rat) : Rat := sum (ys.map (fun y => x*y))

theorem sum_mul (x : Rat) (ys : List Rat) : row x ys=x*sum ys := by
  induction ys with
  | nil => simp [row, sum]
  | cons y ys ih =>
    simp only [row, sum, List.map_cons, List.foldr_cons] at ih ⊢
    grind

theorem sum_scale_right (xs : List Rat) (y : Rat) :
    sum (xs.map (fun x => x*y))=sum xs*y := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih => simp only [sum, List.map_cons, List.foldr_cons] at ih ⊢; grind

theorem pair_sum (xs ys : List Rat) :
    sum (xs.map (fun x => row x ys))=sum xs*sum ys := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih =>
    simp only [sum, List.map_cons, List.foldr_cons] at ih ⊢
    have h := sum_mul x ys
    unfold sum at h
    grind

-- Covariance centering and expansion for complex increments.
theorem centered_norm_gap (a b c d : Rat) :
    (a+c)^2+(b+d)^2-(c^2+d^2)=a^2+b^2+2*(a*c+b*d) := by grind

-- Algebra behind the weighted Poisson second moment.
theorem variance_weighted_two (a b u v : Rat) :
    (a*u+b*v)^2+u*a^2+v*b^2 =
      a^2*(u^2+u)+b^2*(v^2+v)+2*a*b*u*v := by grind

-- The exact gain when d=1/t in the weighted Hellinger estimate.
-- We clear positive denominators, rather than relying on numeric division.
theorem char_margin_clear (t d : Rat) (h : t*d=1) :
    2*(16*d^4*t^2) = 32*d^2 := by grind

-- More directly: t*d=1 converts the moment bound 8d^2+8d/t
-- into 16d^2. The clearing here multiplies by t.
theorem moment_at_character (t d : Rat) (h : t*d=1) :
    8*d^2*t+8*d=16*d^2*t := by grind

theorem exp_margin : (4/11:Rat)^4 / 2 > 1/120 := by decide +kernel

theorem small_t_margin : (4/11:Rat)^4 * 4/5 > 1/120 := by decide +kernel

-- Factorial square identity and the exact pair-witness correction.
def fall2 (k : Rat) : Rat := k*(k-1)
def fall3 (k : Rat) : Rat := k*(k-1)*(k-2)
def fall4 (k : Rat) : Rat := k*(k-1)*(k-2)*(k-3)

theorem falling_square (k : Rat) :
    fall2 k ^ 2 = fall4 k + 4*fall3 k + 2*fall2 k := by
  simp [fall2, fall3, fall4]; grind

theorem pair_correction (k : Rat) :
    (fall2 k/2)*(fall2 k/2-1)=(fall4 k+4*fall3 k)/4 := by
  simp [fall2, fall3, fall4]; grind

theorem pair_union_error (c : Nat) (hc : 1 ≤ c) :
    2*(c-1) ≤ c*(c-1) := by
  cases c with
  | zero => omega
  | succ c =>
    cases c with
    | zero => simp
    | succ c =>
      simp only [Nat.succ_sub_one]
      have h := Nat.mul_le_mul_right (c+1) (show 2 ≤ c+2 by omega)
      simpa [Nat.succ_eq_add_one, Nat.add_assoc] using h

-- Score shift under the exact Palm identity, with arbitrary shift s.
theorem score_shift (k t s : Rat) :
    (k+s-t)^2-(k+s)=((k-t)^2-k)+2*s*(k-t)+s*(s-1) := by grind

theorem score_two_shift (k t : Rat) :
    (k+2-t)^2-(k+2)=((k-t)^2-k)+4*(k-t)+2 := by grind

-- The leading signed error is bounded by the dissipated curvature.
-- D>=0, I>=0, H>=0, H' >=0. Multiply the analytic formula by t^2.
theorem signed_leading_bound (D I H Hp t : Rat)
    (hI : 0 ≤ I) (hH : 0 ≤ H) (hHp : 0 ≤ Hp) (ht : 0 ≤ t) :
    (D-I)*t^2-4*t*Hp-2*H ≤ D*t^2 := by
  have h1 : 0 ≤ t*t := Rat.mul_nonneg ht ht
  have h2 : 0 ≤ I*(t*t) := Rat.mul_nonneg hI h1
  have h3 : 0 ≤ t*Hp := Rat.mul_nonneg ht hHp
  grind

-- Finite-difference lower bound used in the optimality test on Z.
theorem reciprocal_second_clear (k : Rat) (hk : 0 ≤ k) :
    k+2 ≤ 2*(k+1) := by grind

-- Chain rule numerator (t=np/q): pq*n^2/q^4 = n*t/q^2.
theorem chain_factor (p q n t : Rat) (h : t*q=n*p) :
    p*q*n^2=n*t*q^2 := by grind

#print axioms unit_increment
#print axioms conjugate_product
#print axioms sum_mul
#print axioms sum_scale_right
#print axioms pair_sum
#print axioms centered_norm_gap
#print axioms variance_weighted_two
#print axioms char_margin_clear
#print axioms moment_at_character
#print axioms exp_margin
#print axioms small_t_margin
#print axioms falling_square
#print axioms pair_correction
#print axioms pair_union_error
#print axioms score_shift
#print axioms score_two_shift
#print axioms signed_leading_bound
#print axioms reciprocal_second_clear
#print axioms chain_factor
end PoissonCharacter78
