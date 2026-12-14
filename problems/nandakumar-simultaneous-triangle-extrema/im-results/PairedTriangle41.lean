import Std

/-! Exact rational polynomial core of the paired-vertex triangle construction.
The real square-root comparison, geometric assembly, finite gaps and openness
arguments are in the manuscript. No assertion of a full geometric Lean proof. -/
namespace PairedTriangle41

def k (u : Rat) := u^4 + 20*u^2 + 4
def p (u : Rat) := u^4 + 4*u^3 + 20*u^2 + 16*u + 4
def r (u : Rat) := 2 + 8*u - u^2

theorem discriminant_factor (u : Rat) :
    p u * p u - r u * r u * k u =
      24*u^2*(u-1)*(u^4+20*u^2-8*u-4) := by
  unfold p r k
  grind

theorem square_nonneg (u : Rat) : 0 ≤ u*u := by
  rcases (Rat.le_total : 0 ≤ u ∨ u ≤ 0) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -u := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem positive_k (u : Rat) : 0 < k u := by
  unfold k
  have h : 0 ≤ u*u := square_nonneg u
  have h' : 0 ≤ (u*u)*(u*u) := square_nonneg (u*u)
  grind

theorem small_bounds (u : Rat) (hl : -1/10 ≤ u) (hh : u ≤ 1/10) :
    0 ≤ u^2 ∧ u^2 ≤ 1/100 ∧ 0 ≤ u^4 ∧ u^4 ≤ 1/10000 := by
  have h0 : 0 ≤ u*u := square_nonneg u
  have h1 : 0 ≤ (1/10-u)*(u+1/10) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : u*u ≤ 1/100 := by grind
  have h3 : 0 ≤ (u*u)*(u*u) := square_nonneg (u*u)
  have h4 : 0 ≤ (1/100-u*u)*(1/100+u*u) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem positive_r (u : Rat) (hl : -1/10 ≤ u) (hh : u ≤ 1/10) : 0 < r u := by
  unfold r
  obtain ⟨_,h,_,_⟩ := small_bounds u hl hh
  grind

theorem positive_p (u : Rat) (hl : -1/10 ≤ u) (hh : u ≤ 1/10) : 0 < p u := by
  unfold p
  obtain ⟨h0,h1,h2,h3⟩ := small_bounds u hl hh
  have hh1 : 0 ≤ (u+1/10)*(u*u) := Rat.mul_nonneg (by grind) (square_nonneg u)
  grind

theorem strict_perimeter_square (u : Rat) (hl : -1/10 ≤ u) (hh : u ≤ 1/10)
    (hn : u ≠ 0) : r u * r u * k u < p u * p u := by
  obtain ⟨h0,h1,h2,h3⟩ := small_bounds u hl hh
  have hq : u^4+20*u^2-8*u-4 < 0 := by grind
  have hu : u-1 < 0 := by grind
  have hpos : 0 < (1-u)*(-(u^4+20*u^2-8*u-4)) := Rat.mul_pos (by grind) (by grind)
  have hprod : 0 < (u-1)*(u^4+20*u^2-8*u-4) := by grind
  have hne : u*u ≠ 0 := by
    intro hz
    rcases Rat.mul_eq_zero.mp hz with hz | hz <;> contradiction
  have hs : 0 < u^2 := by grind
  have hp : 0 < 24*u^2*((u-1)*(u^4+20*u^2-8*u-4)) := Rat.mul_pos (Rat.mul_pos (by decide) hs) hprod
  have hf := discriminant_factor u
  grind

-- The two normalized cosine expressions are obtained by using these
-- denominator-clearing identities. Substitution u ↦ -u handles both crosses.
theorem normalizer_factor (u : Rat) :
    (8+2*u^2)^2*(2+u^2)^2+(8*u)^2*(12-12*u^2) =
      4*(4-u^2)^2*k u := by
  unfold k
  grind

theorem cosine_numerator_factor (u : Rat) :
    (8+2*u^2)*(2+u^2)^2+(8*u)*(12-12*u^2) =
      2*(2-u)^2*p u := by
  unfold p
  grind

theorem cosine_threshold_factor (u : Rat) :
    -(2+u)^2+12*(2+u)-18 = r u := by
  unfold r
  grind

-- If two triangles have equal semiperimeter, base and squared area,
-- the two remaining Heron variables have equal sum and equal product.
-- Thus the two unordered side-length triples agree.
theorem equal_sum_product_unordered (x y z w : Rat)
    (hs : x+y=z+w) (hp : x*y=z*w) :
    (x=z ∧ y=w) ∨ (x=w ∧ y=z) := by
  have h : (x-z)*(x-w)=0 := by grind
  rcases Rat.mul_eq_zero.mp h with h | h <;> grind

#print axioms square_nonneg
#print axioms discriminant_factor
#print axioms positive_k
#print axioms small_bounds
#print axioms positive_r
#print axioms positive_p
#print axioms strict_perimeter_square
#print axioms normalizer_factor
#print axioms cosine_numerator_factor
#print axioms cosine_threshold_factor
#print axioms equal_sum_product_unordered
end PairedTriangle41
