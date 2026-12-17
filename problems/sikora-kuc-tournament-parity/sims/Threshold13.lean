import Std

/-! Finite algebra used in the private-threshold mixed-resonance proof.
The measure, compactness, and Poisson arguments are not formalized here. -/
namespace Threshold13

theorem mixed_product (a ap b bp : Int) :
    a*b + ap*bp - a*bp - ap*b = (a-ap)*(b-bp) := by
  simp only [Int.sub_mul, Int.mul_sub]
  omega

theorem additive_cancellation (ab apbp abp apb ga gap gb gbp c : Int) :
    (ab+ga+gb+c)+(apbp+gap+gbp+c)-(abp+ga+gbp+c)-(apb+gap+gb+c)
      = ab+apbp-abp-apb := by omega

def sign (b : Bool) : Int := if b then 1 else -1

theorem sign_square_diff (a b : Bool) :
    (sign a - sign b)*(sign a - sign b) = if a == b then 0 else 4 := by
  cases a <;> cases b <;> decide

theorem sign_pair_mixed (a ap b bp : Bool) :
    (sign a - sign ap)*(sign b - sign bp) = 0 ↔ a=ap ∨ b=bp := by
  cases a <;> cases ap <;> cases b <;> cases bp <;> decide

theorem projective_pair (a b base : Bool) :
    (sign a * sign base = sign b * sign base) ↔ a=b := by
  cases a <;> cases b <;> cases base <;> decide

theorem signed_cancel_bound (core privateMass privateSigned : Int)
    (h : core+privateSigned=0) (lo : -privateMass ≤ privateSigned)
    (hi : privateSigned ≤ privateMass) : -privateMass ≤ core ∧ core ≤ privateMass := by omega

theorem threshold_distance_pos (r scale : Int) (_lo : -scale ≤ r) (hi : r ≤ scale) :
    (r-scale).natAbs = (scale-r).toNat := by omega

theorem threshold_distance_neg (r scale : Int) (lo : -scale ≤ r) (_hi : r ≤ scale) :
    (r+scale).natAbs = (scale+r).toNat := by omega

theorem owner_overlap (k lights : Nat) (h : k = lights+1) (hl : 1 ≤ lights) :
    lights ≤ k ∧ 2 ≤ k := by omega

theorem good_pool_loss (orig lost retained : Nat) (h : orig=lost+retained)
    (hl : 2*lost ≤ orig) : orig ≤ 2*retained := by omega

#print axioms mixed_product
#print axioms additive_cancellation
#print axioms sign_square_diff
#print axioms sign_pair_mixed
#print axioms projective_pair
#print axioms signed_cancel_bound
#print axioms threshold_distance_pos
#print axioms threshold_distance_neg
#print axioms owner_overlap
#print axioms good_pool_loss
end Threshold13
