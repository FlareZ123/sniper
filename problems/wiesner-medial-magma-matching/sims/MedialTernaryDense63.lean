import Std
open Lean.Grind
namespace MedialTernaryDense63

variable {K : Type} [Field K] [IsCharP K 3]

def Q (b c x : K) := b*x+c*x*x*x

theorem normalization (ci cj delta h r s : K)
    (hc : cj ≠ 0) (hh : h ≠ 0) (hdelta : ci = cj*delta) :
    Q (-cj*h*h) cj (h*r) = Q (-cj*h*h) ci (h*s) ↔
    r*r*r-r = delta*s*s*s-s := by
  have hci := Field.mul_inv_cancel hc
  have hhi := Field.mul_inv_cancel hh
  simp [Q, hdelta]
  constructor <;> intro he <;> grind

theorem frobenius_difference_additive (x y : K) :
    (x+y)*(x+y)*(x+y)-(x+y) = (x*x*x-x)+(y*y*y-y) := by grind

theorem frobenius_difference_roots (x : K) :
    x*x*x-x=0 ↔ x=0 ∨ x=1 ∨ x = -1 := by
  constructor
  · intro hx
    have h : x*(x-1)*(x+1)=0 := by grind
    by_cases h0 : x=0
    · exact Or.inl h0
    · by_cases h1 : x=1
      · exact Or.inr (Or.inl h1)
      · have hi := Field.mul_inv_cancel h0
        have hj := Field.mul_inv_cancel (show x-1 ≠ 0 by grind)
        exact Or.inr (Or.inr (by grind))
  · intro hx
    rcases hx with hx | hx | hx <;> grind

theorem nonsquare_normalized_injective (delta x y : K)
    (hd : delta ≠ 0) (hn : ∀ t : K, t*t ≠ 1/delta)
    (he : delta*x*x*x-x = delta*y*y*y-y) : x=y := by
  by_cases h : x=y
  · exact h
  · have hxy : x-y ≠ 0 := by grind
    have hi := Field.mul_inv_cancel hd
    have hj := Field.mul_inv_cancel hxy
    have hs : (x-y)*(x-y)=1/delta := by grind
    exact False.elim (hn (x-y) hs)

theorem square_fibers (h k : K) (he : h*h=k*k) : h=k ∨ h = -k := by
  have hz : (h-k)*(h+k)=0 := by grind
  by_cases hk : h=k
  · exact Or.inl hk
  · have hi := Field.mul_inv_cancel (show h-k ≠ 0 by grind)
    exact Or.inr (by grind)

theorem good_slope_count (q r : Nat) (hq : 9 ≤ q) (hr : 6*r=q-3) :
    q ≤ 9*r := by omega

theorem dual_span_pair_bound (q n : Nat) (hn : n ≤ 12*(q+1)) :
    n ≤ 24*q + 12 := by omega

#print axioms normalization
#print axioms frobenius_difference_additive
#print axioms frobenius_difference_roots
#print axioms nonsquare_normalized_injective
#print axioms square_fibers
#print axioms good_slope_count
#print axioms dual_span_pair_bound
end MedialTernaryDense63
