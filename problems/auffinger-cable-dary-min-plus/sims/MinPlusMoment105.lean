import Std

namespace MinPlusMoment105

-- Algebra behind the second moment bound for a minimum of at least two
-- independent nonnegative random variables.
theorem square_le_product (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) :
    x*x ≤ x*y := Rat.mul_le_mul_of_nonneg_left hxy hx

-- Any two nonnegative upper bounds on a joint probability give their
-- product as an upper bound on its square.
theorem joint_square_bound (r u v : Rat) (hr : 0 ≤ r)
    (hu : r ≤ u) (hv : r ≤ v) : r*r ≤ u*v := by
  have huv : 0 ≤ v := Rat.le_trans hr hv
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hv hr)
    (Rat.mul_le_mul_of_nonneg_right hu huv)

-- If m' >= a m with a>1 and s' <= a s+b m^2, then a uniform
-- normalized second moment bound s<=K m^2 propagates as soon as
-- b <= a(a-1)K. Expressed without division or positive denominators.
theorem moment_step (a b K m s m' s' : Rat)
    (ha : 1 < a) (hm : 0 ≤ m) (hK : 0 ≤ K)
    (hconst : b ≤ a*(a-1)*K) (hs : s ≤ K*m*m)
    (hm' : a*m ≤ m') (hs' : s' ≤ a*s+b*m*m) :
    s' ≤ K*m'*m' := by
  have ha0 : 0 ≤ a := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hs ha0
  have h2 := Rat.mul_le_mul_of_nonneg_right
    (Rat.mul_le_mul_of_nonneg_right hconst hm) hm
  have ham := Rat.mul_nonneg ha0 hm
  have hm'0 := Rat.le_trans ham hm'
  have h3 := Rat.mul_le_mul_of_nonneg_left hm' ham
  have h4 := Rat.mul_le_mul_of_nonneg_right hm' hm'0
  have h5 := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans h3 h4) hK
  have h6 : a*s + b*m*m ≤ a*(K*m*m) + (a*(a-1)*K)*m*m := by grind
  have h7 : a*(K*m*m) + (a*(a-1)*K)*m*m = K*((a*m)*(a*m)) := by grind
  have h8 : K*(m'*m') = K*m'*m' := by grind
  rw [h7] at h6
  rw [h8] at h5
  exact Rat.le_trans hs' (Rat.le_trans h6 h5)

-- Uniform in depth; the initial mass 1 has first and second moments 1.
theorem moment_bound_all_depths (a b K : Rat) (m s : Nat → Rat)
    (ha : 1 < a) (hK : 1 ≤ K) (hconst : b ≤ a*(a-1)*K)
    (hm0 : m 0 = 1) (hs0 : s 0 = 1)
    (hmnonneg : ∀ n, 0 ≤ m n)
    (hmean : ∀ n, a*m n ≤ m (n+1))
    (hsecond : ∀ n, s (n+1) ≤ a*s n+b*m n*m n) :
    ∀ n, s n ≤ K*m n*m n := by
  intro n
  induction n with
  | zero => simpa [hm0, hs0] using hK
  | succ n ih =>
      apply moment_step a b K (m n) (s n) (m (n+1)) (s (n+1)) ha
        (hmnonneg n) (by grind) hconst ih (hmean n) (hsecond n)

-- For x,y in a common gate tree, the algebraic fair binary posterior
-- second-moment recurrence b' = b+(p-b)^2 is exact.
theorem fair_binary_second_moment (p b : Rat) :
    (b*b + (2*b+2*p*p-4*p*b+b*b))/2 = b+(p-b)*(p-b) := by grind

theorem polarization_recurrence (p b : Rat) :
    p-(b+(p-b)*(p-b)) = (p-b)-(p-b)*(p-b) := by grind

#print axioms square_le_product
#print axioms joint_square_bound
#print axioms moment_step
#print axioms moment_bound_all_depths
#print axioms fair_binary_second_moment
#print axioms polarization_recurrence
end MinPlusMoment105
