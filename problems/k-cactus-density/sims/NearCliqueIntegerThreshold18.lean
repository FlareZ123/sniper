import Std

/-! Exact finite arithmetic checks accompanying the all-length near-clique
threshold proof.  The analytic estimates and the graph/path bijection are
proved in the manuscript, not asserted as Lean theorems. -/
namespace NearCliqueIntegerThreshold18

-- Six times the x^2 coefficient: Hamilton factor + omitted-vertex factor
-- minus matching factor, using w = alpha + 2 beta.
theorem ratio_second_coeff (alpha beta w i : Int) (hw : w = alpha+2*beta) :
    (-6*w*w-10) + (12*beta*w+12*beta+6*i+6)
      - (-6*alpha*(w+1)+3) = 6*w+6*i-7 := by
  subst w
  grind

-- Twice the x^3 coefficient.
theorem ratio_third_coeff (alpha beta w i : Int) (hw : w = alpha+2*beta) :
    (2*w^3+7*w) + (-4*beta*w*w-8*beta*w-2*i*w-4*w-8*beta-2*i)
      - (2*alpha*w*w+4*alpha*w+3*alpha-2*beta-1)
      = -4*w*w-2*i*w-2*i+1 := by
  subst w
  grind

-- At j=0 the two falling-factorial corrections and the repeated-pair
-- coefficient correction combine to -1/2 of the second falling moment.
theorem omission_correction (alpha beta w b : Int) (hw : w=alpha+2*beta) :
    b*(b-1)*(alpha+w-1-2*w+2*beta) = -b*(b-1) := by
  subst w
  grind

-- At j=1, twice the order-x^2 exponent is 2(b-1).
theorem one_omission_correction (b : Int) :
    b*(b-1)-(b-1)*(b-2)=2*(b-1) := by grind

-- 18 times g_i(p/6), where g_i(w)=-2*w^2-i*w-i+1/2.
def scaledG (p i : Int) : Int := -p*p-3*i*p-18*i+9

theorem triangular_root_constant : scaledG 7 0 = -40 := by decide

theorem mixed_root_constant : scaledG 1 1 = -13 := by decide

theorem pendant_root_constant : scaledG 1 1 - 18 = -31 := by decide

-- Both included-distinguished-vertex binomial comparisons use elementary
-- Pascal/adjacent-coefficient identities.  This establishes the grouped
-- nonnegative contribution without requiring a library of binomial facts.
theorem gap_compare (k l c prev same next : Int)
    (hk : 0 <= k) (hc : 0 <= c) (_hp : 0 <= prev) (hs : 0 <= same)
    (hpascal : c = prev+same)
    (hnext : (k+1)*next=(l-k)*c) :
    0 <= (l+1)*c-(k+1)*next+same-c := by
  have h : 0 <= k*c := Int.mul_nonneg hk hc
  grind

-- Reciprocal all-included factors differ by h/A^2; this is its scaled form.
theorem pendant_factor_difference (a h d : Int) (hd : d=a-h) :
    a-d=h := by omega

-- For integer h,m,u, these are the exact signs used after the uniform
-- analytic error is <1/18 in h^3 log-ratio units.  No root is an integer.
theorem triangular_separation (h u : Int) : 18*u ≠ 21*h+40 := by omega

theorem pendant_separation (h u : Int) : 18*u ≠ 3*h-5 := by omega

theorem mixed_separation (h m u : Int) : 18*u ≠ 3*h-36*m+13 := by omega

-- The exact ceilings simplify to these integer floors.
theorem triangular_rounding (h u : Int) :
    18*u > 21*h+40 ↔ u >= (7*h+19)/6 := by omega

theorem pendant_rounding (h u : Int) :
    18*u > 3*h-5 ↔ u >= (h+4)/6 := by omega

theorem mixed_rounding (h m u : Int) :
    18*u > 3*h-36*m+13 ↔ u >= (h+10)/6-2*m := by omega

theorem mixed_nonnegative_rounding (h m u : Int) (hu : 0 <= u) :
    18*u > 3*h-36*m+13 ↔ u >= max 0 ((h+10)/6-2*m) := by omega

-- Uniform comparison has a nonzero integral sign margin after scaling.
theorem integer_sign_margin (a b : Int) (hne : a ≠ b) :
    a-b <= -1 ∨ 1 <= a-b := by omega

#print axioms ratio_second_coeff
#print axioms ratio_third_coeff
#print axioms omission_correction
#print axioms one_omission_correction
#print axioms triangular_root_constant
#print axioms mixed_root_constant
#print axioms pendant_root_constant
#print axioms gap_compare
#print axioms pendant_factor_difference
#print axioms triangular_separation
#print axioms pendant_separation
#print axioms mixed_separation
#print axioms triangular_rounding
#print axioms pendant_rounding
#print axioms mixed_rounding
#print axioms mixed_nonnegative_rounding
#print axioms integer_sign_margin
end NearCliqueIntegerThreshold18
