import Std

namespace ParabolicBuckets71

-- All quantities below are exact integers after clearing a common
-- denominator.  A bucket of width w is [k*w,(k+1)*w).
def InBucket (z k w : Int) : Prop := k*w <= z ∧ z < (k+1)*w

def Near (k l d : Int) : Prop := -2*d <= k-l ∧ k-l <= 2*d

-- The literal bilinear gap, with the two anchors subtracted independently.
theorem affine_gap (a b x y a0 x0 : Int) :
    a*x+b-y = (b+(a-a0)*x0)-(y-a0*x)+(a-a0)*(x-x0) := by
  simp [Int.sub_mul, Int.mul_sub]
  omega

theorem bucket_difference {B Y k l w : Int}
    (hB : InBucket B k w) (hY : InBucket Y l w) :
    (k-l-1)*w < B-Y ∧ B-Y < (k-l+1)*w := by
  unfold InBucket at hB hY
  simp only [Int.sub_mul, Int.add_mul, Int.one_mul]
  simp only [Int.add_mul, Int.one_mul] at hB hY
  omega

theorem far_positive {B Y k l w r d : Int}
    (hw : 0 < w) (hr : 0 <= r)
    (hB : InBucket B k w) (hY : InBucket Y l w)
    (hk : 2*d+1 <= k-l) : 2*(d*w) < B-Y+r := by
  have h := (bucket_difference hB hY).1
  have hm := Int.mul_le_mul_of_nonneg_right (show 2*d <= k-l-1 by omega) (Int.le_of_lt hw)
  rw [Int.mul_assoc] at hm
  omega

theorem far_negative {B Y k l w r d : Int}
    (hw : 0 < w) (hr : r <= d*w)
    (hB : InBucket B k w) (hY : InBucket Y l w)
    (hk : k-l <= -2*d-1) : B-Y+r < -(d*w) := by
  have h := (bucket_difference hB hY).2
  have hm := Int.mul_le_mul_of_nonneg_right (show k-l+1 <= -(2*d) by omega) (Int.le_of_lt hw)
  simp only [Int.neg_mul, Int.mul_assoc] at hm
  omega

theorem near_gap {B Y k l w r d : Int}
    (hw : 0 < w) (hr0 : 0 <= r) (hr1 : r <= d*w)
    (hB : InBucket B k w) (hY : InBucket Y l w)
    (hn : Near k l d) : -(2*d+1)*w < B-Y+r ∧ B-Y+r < (3*d+1)*w := by
  unfold Near at hn
  have h := bucket_difference hB hY
  have hm1 := Int.mul_le_mul_of_nonneg_right (show -(2*d+1) <= k-l-1 by omega) (Int.le_of_lt hw)
  have hm2 := Int.mul_le_mul_of_nonneg_right (show k-l+1 <= 2*d+1 by omega) (Int.le_of_lt hw)
  simp only [Int.neg_mul, Int.sub_mul, Int.add_mul, Int.mul_assoc, Int.one_mul] at hm1 hm2 h ⊢
  omega

-- Fine uncertain rectangles are a subset of coarse uncertain rectangles.
theorem near_nested {B Y k l B' Y' k' l' h r r' d : Int}
    (hh : 0 < h) (hd : 1 <= d)
    (hr0 : 0 <= r) (hr1 : r <= d*(4*h))
    (hr'0 : 0 <= r') (hr'1 : r' <= d*h)
    (hB : InBucket B k (4*h)) (hY : InBucket Y l (4*h))
    (hB' : InBucket B' k' h) (hY' : InBucket Y' l' h)
    (heq : B-Y+r = B'-Y'+r') (hn : Near k' l' d) : Near k l d := by
  have hf := near_gap hh hr'0 hr'1 hB' hY' hn
  have dh := Int.mul_le_mul_of_nonneg_right hd (Int.le_of_lt hh)
  simp only [Int.one_mul] at dh
  have hs : d*(4*h)=4*(d*h) := by
    rw [← Int.mul_assoc, Int.mul_comm d 4, Int.mul_assoc]
  simp only [Int.neg_mul, Int.add_mul, Int.mul_assoc, Int.one_mul] at hf
  constructor
  · by_cases he : -2*d <= k-l
    · exact he
    · have hneg := far_negative (show 0 < 4*h by omega) hr1 hB hY (by omega)
      rw [hs] at hneg
      omega
  · by_cases he : k-l <= 2*d
    · exact he
    · have hpos := far_positive (show 0 < 4*h by omega) hr0 hB hY (d := d) (by omega)
      rw [hs] at hpos
      omega

theorem bucket_span {z z' k k' w s : Int}
    (hw : 0 < w) (hz : InBucket z k w) (hz' : InBucket z' k' w)
    (hlo : -s*w < z'-z) (hhi : z'-z < s*w) : -s <= k'-k ∧ k'-k <= s := by
  have h := bucket_difference hz' hz
  constructor
  · by_cases he : -s <= k'-k
    · exact he
    · have hm := Int.mul_le_mul_of_nonneg_right (show k'-k+1 <= -s by omega) (Int.le_of_lt hw)
      rw [Int.neg_mul] at hm
      rw [Int.neg_mul] at hlo
      omega
  · by_cases he : k'-k <= s
    · exact he
    · have hm := Int.mul_le_mul_of_nonneg_right (show s <= k'-k-1 by omega) (Int.le_of_lt hw)
      omega

theorem near_antitone (U : Nat → Prop) (hn : ∀ i, U (i+1) → U i)
    {i j : Nat} (hij : i <= j) : U j → U i := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    exact id
  | succ j ih =>
    by_cases h : i = j+1
    · subst i; exact id
    · intro hj
      exact ih (by omega) (hn j hj)

theorem first_resolution_unique (U : Nat → Prop) (hn : ∀ i, U (i+1) → U i)
    {i j : Nat} (hi : U i ∧ ¬ U (i+1)) (hj : U j ∧ ¬ U (j+1)) : i = j := by
  by_cases he : i = j
  · exact he
  · by_cases hlt : i < j
    · exact False.elim (hi.2 (near_antitone U hn (by omega) hj.1))
    · exact False.elim (hj.2 (near_antitone U hn (by omega) hi.1))

theorem first_resolution_exists (U : Nat → Prop) (h0 : U 0)
    {n : Nat} (hn : ¬ U n) : ∃ i < n, U i ∧ ¬ U (i+1) := by
  induction n with
  | zero => exact False.elim (hn h0)
  | succ n ih =>
    classical
    by_cases h : U n
    · exact ⟨n, by omega, h, hn⟩
    · obtain ⟨i, hi, hU, hN⟩ := ih h
      exact ⟨i, by omega, hU, hN⟩

#print axioms affine_gap
#print axioms bucket_difference
#print axioms far_positive
#print axioms far_negative
#print axioms near_gap
#print axioms near_nested
#print axioms bucket_span
#print axioms near_antitone
#print axioms first_resolution_unique
#print axioms first_resolution_exists
end ParabolicBuckets71
