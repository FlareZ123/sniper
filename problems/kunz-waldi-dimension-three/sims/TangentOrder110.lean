import Std

namespace TangentOrder110

-- Strict half-coordinate extras are larger than the first base generator.
theorem extra_gt_a (p q A B : Int) (hp : 1 < p) (hq : p < q)
    (ha : 2*A < q) (hb : p < 2*B) : p < B*q-A*p := by
  have h1 := Int.mul_le_mul_of_nonneg_right (show p+1 ≤ 2*B by omega) (show 0 ≤ q by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show 2*A ≤ q-1 by omega) (show 0 ≤ p by omega)
  have h3 : 2*(B*q-A*p) ≥ q+p := by grind
  omega

-- Every replacement of two extras by base generators increases length.
theorem pair_length_gain (p q A B C A' B' C' : Int)
    (ha : 2*A < q) (ha' : 2*A' < q) (hb : p < 2*B) (hb' : p < 2*B')
    (hc : 0 < C) (hc' : 0 < C') :
    0 < q-A-A' ∧ 0 < B+B'-p ∧
    2 < (q-A-A')+(B+B'-p)+(C+C') := by omega

theorem carry_weight (s p q r1 r2 u b c A B C k l : Int) :
    (u+A-r1*k-q*l)*(s*p) + (b-B-r2*k+p*l)*(s*q) +
      (c-C+s*k)*(r1*p+r2*q) +
      (-A*(s*p)+B*(s*q)+C*(r1*p+r2*q)) =
    u*(s*p)+b*(s*q)+c*(r1*p+r2*q) := by grind

theorem carry_length (s p q r1 r2 u b c A B C k l d : Int) :
    (u+A-r1*k-q*l)+(b-B-r2*k+p*l)+(c-C+s*k)+d =
      u+b+c+d+A-B-C+(s-r1-r2)*k-(q-p)*l := by grind

-- The carry score and feasibility height both decrease as l increases.
theorem l_dominated (A g r1 q alpha beta k l l' : Int)
    (hq : 0 < q) (hb : 0 < beta) (hl : l ≤ l') :
    A-r1*k-q*l' ≤ A-r1*k-q*l ∧
    g+alpha*k-beta*l' ≤ g+alpha*k-beta*l := by
  have h1 := Int.mul_le_mul_of_nonneg_left hl (show 0 ≤ q by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hl (show 0 ≤ beta by omega)
  omega

-- If alpha <= 0 the smallest feasible k is best in both coordinates.
theorem k_dominated (A g r1 q alpha beta k k' l l' : Int)
    (hr : 0 < r1) (hq : 0 < q) (ha : alpha ≤ 0) (hb : 0 < beta)
    (hk : k ≤ k') (hl : l ≤ l') :
    A-r1*k'-q*l' ≤ A-r1*k-q*l ∧
    g+alpha*k'-beta*l' ≤ g+alpha*k-beta*l := by
  have h1 := Int.mul_le_mul_of_nonneg_left hk (show 0 ≤ r1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hl (show 0 ≤ q by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left hk (show 0 ≤ -alpha by omega)
  have h4 := Int.mul_le_mul_of_nonneg_left hl (show 0 ≤ beta by omega)
  simp only [Int.neg_mul] at h3
  omega

-- When a < w, a shift through one complete carry period decreases both
-- height and score.  Here p=t*P and r2=t*R.
theorem period_dominated (s p q r1 r2 t P R : Int)
    (ht : 0 < t) (hP : 0 < P) (hR : 0 ≤ R) (hr : 0 < r1) (hq : 0 < q)
    (hp : p=t*P) (hr2 : r2=t*R) (he : s*p < r1*p+r2*q) :
    0 < r1*P+q*R ∧ (s-r1-r2)*P-(q-p)*R < 0 := by
  constructor
  · have h1 := Int.mul_pos hr hP
    have h2 := Int.mul_nonneg (show 0 ≤ q by omega) hR
    omega
  · have h : t*((s-r1-r2)*P-(q-p)*R) = s*p-(r1*p+r2*q) := by grind
    by_cases hn : (s-r1-r2)*P-(q-p)*R < 0
    · exact hn
    · have hh := Int.mul_nonneg (show 0 ≤ t by omega) (show 0 ≤ (s-r1-r2)*P-(q-p)*R by omega)
      omega

-- With alpha nonpositive, an extra that incurs a b-carry is dominated
-- by the pure pair (0,0).  The integer bound C >= 1 matters.
theorem positive_bcarry_dominated (p q A B C r1 alpha k l : Int)
    (hp : 1 < p) (hq : p < q) (ha : 2*A < q) (hb : p < 2*B)
    (hc : 0 < C) (hr : 0 < r1) (hAlpha : alpha ≤ 0)
    (hk : 0 ≤ k) (hl : 1 ≤ l) :
    A-r1*k-q*l < 0 ∧ 1+A-B-C+alpha*k-(q-p)*l < 0 := by
  have h1 := Int.mul_nonneg (show 0 ≤ r1 by omega) hk
  have h2 := Int.mul_le_mul_of_nonneg_left hl (show 0 ≤ q by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ -alpha by omega) hk
  have h4 := Int.mul_le_mul_of_nonneg_left hl (show 0 ≤ q-p by omega)
  simp only [Int.mul_one] at h2 h4
  simp only [Int.neg_mul] at h3
  omega

-- A factorization length can be increased by replacing a full period
-- of copies of a larger generator by copies of the smaller generator.
theorem replace_period (small large t S L : Int)
    (ht : 0 < t) (hS : small = t*S) (hL : large = t*L)
    (h : small < large) : S*large=L*small ∧ S<L := by
  constructor
  · grind
  · by_cases hn : S < L
    · exact hn
    · have hh := Int.mul_le_mul_of_nonneg_left (show L ≤ S by omega) (show 0 ≤ t by omega)
      omega

end TangentOrder110

#print axioms TangentOrder110.extra_gt_a
#print axioms TangentOrder110.pair_length_gain
#print axioms TangentOrder110.carry_weight
#print axioms TangentOrder110.carry_length
#print axioms TangentOrder110.l_dominated
#print axioms TangentOrder110.k_dominated
#print axioms TangentOrder110.period_dominated
#print axioms TangentOrder110.positive_bcarry_dominated
#print axioms TangentOrder110.replace_period
