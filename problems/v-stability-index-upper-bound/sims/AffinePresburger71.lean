import Std
namespace AffinePresburger71

/-- The variable-denominator correction is bounded independently of d. -/
theorem bounded_correction (d L B b x : Int)
    (hd : 0 < d) (_hL : 0 < L) (_hB : 0 <= B)
    (hlo : -(d*B) <= x) (hhi : x <= d*B)
    (hc1 : d*(b-L) < x) (hc2 : x <= d*b) :
    -B <= b ∧ b <= B+L-1 := by
  constructor
  · apply Int.le_of_not_gt; intro h
    have ht := Int.mul_lt_mul_of_pos_left h hd
    rw [Int.mul_neg] at ht
    omega
  · apply Int.le_of_not_gt; intro h
    have h' : B <= b-L := by omega
    have ht := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hd)
    omega

/-- The hit equation after cancelling the degree-times-count part. -/
theorem hit_equivalence (d L a x c b : Int) (hb : b = L*c-a) :
    d*a+x = d*L*(c-1)+L ↔ x = d*(b-L)+L := by
  subst b
  simp only [Int.mul_sub, Int.mul_one, Int.mul_assoc]
  omega

/-- The two inequalities defining the scaled ceiling after cancellation. -/
theorem scaled_ceiling_equivalence (d L a x c b : Int)
    (hb : b = L*c-a) :
    (d*L*(c-1) < d*a+x ∧ d*a+x <= d*L*c) ↔
    (d*(b-L) < x ∧ x <= d*b) := by
  subst b
  simp only [Int.mul_sub, Int.mul_one, Int.mul_assoc]
  omega

/-- A common period of a column can be replaced by pure powers; the
    arithmetic identity used in the cap normalization. -/
theorem normalize_exponent (d h u p : Int) :
    h*u+d*p = (h-d)*u+d*(p+u) := by
  simp only [Int.sub_mul, Int.mul_add]
  omega

#print axioms bounded_correction
#print axioms hit_equivalence
#print axioms scaled_ceiling_equivalence
#print axioms normalize_exponent
end AffinePresburger71
