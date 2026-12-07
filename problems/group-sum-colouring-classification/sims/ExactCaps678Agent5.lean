import Std

namespace ExactCaps678Agent5

-- For two chosen components of distinct cuts in a tree, the subsets
-- are disjoint, nested, or cover the full tree. These implications
-- record their smaller-part counts and degree deficits.
def CutRelation (a b x s t S : Int) : Prop :=
  (a+b ≤ x ∧ s+t ≤ S ∧ (a+b=x → s+t=S)) ∨
  (a ≤ b ∧ s ≤ t ∧ (a=b → s=t)) ∨
  (b ≤ a ∧ t ≤ s ∧ (a=b → s=t)) ∨
  (x ≤ a+b ∧ S ≤ s+t ∧ (a+b=x → s+t=S))

-- R=4u, cap parameter 5, total deficit 3. Valuations b-2 and
-- b-1 would require a quarter with deficit 3 and a half with deficit 1.
theorem cap5_quarter_half (u a b x : Int) (hu : 2 ≤ u)
    (ha : 5*a=u+3) (hb : 5*b=2*u+1) (hx : 5*x=4*u+2) :
    ¬ CutRelation a b x 3 1 3 := by
  unfold CutRelation
  omega

-- Cap parameter 6, odd exponent. The quarter or three-quarter
-- choice both contradict the half marker and the total deficit 5.
theorem cap6_quarter_half (u a b x : Int) (hu : 2 ≤ u)
    (ha : 6*a=u+4) (hb : 6*b=2*u+2) (hx : 6*x=4*u+4) :
    ¬ CutRelation a b x 4 2 5 := by
  unfold CutRelation
  omega

theorem cap6_threequarter_half (u a b x : Int) (hu : 2 ≤ u)
    (ha : 6*a=3*u) (hb : 6*b=2*u+2) (hx : 6*x=4*u+4) :
    ¬ CutRelation a b x 0 2 5 := by
  unfold CutRelation
  omega

theorem cap5_half_excluded (u a s : Int) (hs : 0 ≤ s ∧ s ≤ 2)
    (hz : 5*a-s=5*u+2) : False := by omega

theorem cap6_half_excluded (u a s : Int) (hs : 0 ≤ s ∧ s ≤ 3)
    (hz : 6*a-s=6*u+2) : False := by omega

theorem capacity_cut_range (k a x s S R : Int)
    (hk : 1 ≤ k) (ha : 1 ≤ a ∧ a < x)
    (hs : 0 ≤ s ∧ s ≤ S) (hS : 0 ≤ S ∧ S < k)
    (hx : k*x=R-1+S) : 0 < k*a-s ∧ k*a-s < R := by
  have h1 : k*1 ≤ k*a := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  have h2 : k*(a+1) ≤ k*x := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  rw [Int.mul_one] at h1
  rw [Int.mul_add,Int.mul_one] at h2
  omega

theorem parity_separates_after_loss (u v e f : Int) (h : u<v)
    (he : 0 ≤ e ∧ e ≤ 1) (hf : 0 ≤ f ∧ f ≤ 1) :
    2*u-1-e < 2*v-1-f := by omega

theorem high_two_stays_above_low (x m : Int) (hx : 8 ≤ x)
    (hm : 3*(m+1) ≤ 2*x) : m < x-3 := by omega

theorem coprime_six_cross_tie (u v i : Int) (hi : 0 ≤ i ∧ i ≤ 1)
    (h : (u-1)=2*v+2*i) : u=2*v+2*i+1 := by omega

#print axioms cap5_quarter_half
#print axioms cap6_quarter_half
#print axioms cap6_threequarter_half
#print axioms cap5_half_excluded
#print axioms cap6_half_excluded
#print axioms capacity_cut_range
#print axioms parity_separates_after_loss
#print axioms high_two_stays_above_low
#print axioms coprime_six_cross_tie
end ExactCaps678Agent5
