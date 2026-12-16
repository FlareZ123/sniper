import Std

namespace BeattyExactHarmonics118

-- The integer component count, rather than a continuous AM-GM relaxation.
theorem adjacent_integer (n k : Int) : 0 ≤ (n-k)*(n-k-1) := by
  by_cases h : n ≤ k
  · have h₁ : 0 ≤ -(n-k) := by omega
    have h₂ : 0 ≤ -(n-k-1) := by omega
    have hp := Int.mul_nonneg h₁ h₂
    grind
  · exact Int.mul_nonneg (by omega) (by omega)

-- If the grid fits in the pairwise component-sum arcs, use the larger
-- integer component count r; e is the finite grid error 1/p.
theorem component_count (x y r s d e : Rat)
    (hr : 1 ≤ s) (hrs : s ≤ r) (hd : e ≤ d)
    (hx : r*d ≤ x)
    (hg : 1 ≤ s*x+r*y-(2*d-e)*r*s) :
    1 ≤ r*(x+y-(r+1)*d+e) := by
  have h₁ := Rat.mul_nonneg (show 0 ≤ r-s by grind) (show 0 ≤ x-r*d by grind)
  have h₂ := Rat.mul_nonneg (show 0 ≤ s-1 by grind) (show 0 ≤ d-e by grind)
  have h₃ := Rat.mul_nonneg (show 0 ≤ r by grind) h₂
  grind

-- Cross-multiplied discrete minimization at delta0=1/[k(k+1)].
theorem discrete_min (r k d0 invk : Rat)
    (h0 : 0 ≤ d0) (hk : k*invk=1) (hd : k*(k+1)*d0=1)
    (hg : 0 ≤ (r-k)*(r-k-1)) : 2*r*invk ≤ 1+r*(r+1)*d0 := by
  have hp := Rat.mul_nonneg h0 hg
  have hi : (k+1)*d0=invk := by
    have he := congrArg (fun x : Rat => x*invk) hd
    grind
  have hEq : d0*((r-k)*(r-k-1)) = k*(k+1)*d0 + r*(r+1)*d0 - 2*r*((k+1)*d0) := by grind
  rw [hd, hi] at hEq
  rw [hEq] at hp
  grind

-- Strictly exceeding the integer breakpoint gives a margin 2(d-d0).
theorem component_margin (x y r d d0 e invk : Rat)
    (hr : 1 ≤ r) (hd : d0 ≤ d)
    (hm : 2*r*invk ≤ 1+r*(r+1)*d0)
    (hc : 1 ≤ r*(x+y-(r+1)*d+e)) :
    2*invk+2*(d-d0)-e ≤ x+y := by
  have hp := Rat.mul_nonneg (show 0 ≤ r-1 by grind) (show 0 ≤ d-d0 by grind)
  have hq := Rat.mul_nonneg (show 0 ≤ r by grind) hp
  by_cases h : 2*invk+2*(d-d0)-e ≤ x+y
  · exact h
  · have ht : x+y < 2*invk+2*(d-d0)-e := by grind
    have hh := Rat.mul_lt_mul_of_pos_left ht (show 0 < r by grind)
    grind

-- Slack for the finite-grid lower witness. L is the sum of gcd/p_i,
-- G is their product with gcd(R,V)/R <= G <= L.
theorem lower_alignment (v k L G q hrad : Rat)
    (hq : 2*v*q < 1) (hk : k ≤ v-1)
    (hL : G ≤ L) (hh : hrad ≤ G) :
    2*v*q+k-L+hrad < v := by grind

-- All numbers are in [0,1]; their product is at most every summand.
theorem product_le_one (l : List Rat)
    (h : ∀ a ∈ l, 0 ≤ a ∧ a ≤ 1) : 0 ≤ l.prod ∧ l.prod ≤ 1 := by
  induction l with
  | nil => simp <;> decide
  | cons a l ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ l, 0 ≤ b ∧ b ≤ 1 := by
      intro b hb
      exact h b (by simp [hb])
    have hi := ih ht
    have hp := Rat.mul_nonneg ha.1 hi.1
    have hb := Rat.mul_le_mul_of_nonneg_left hi.2 ha.1
    simp only [List.prod_cons]
    grind

theorem sum_nonneg (l : List Rat)
    (h : ∀ a ∈ l, 0 ≤ a) : 0 ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ l, 0 ≤ b := by
      intro b hb
      exact h b (by simp [hb])
    have hi := ih ht
    simp only [List.sum_cons]
    grind

theorem sum_ge_product (a : Rat) (l : List Rat)
    (ha : 0 ≤ a) (h : ∀ b ∈ l, 0 ≤ b ∧ b ≤ 1) :
    (a::l).prod ≤ (a::l).sum := by
  have hp := product_le_one l h
  have hs := sum_nonneg l (fun b hb => (h b hb).1)
  have hb := Rat.mul_le_mul_of_nonneg_left hp.2 ha
  simp only [List.prod_cons,List.sum_cons]
  grind

#print axioms adjacent_integer
#print axioms component_count
#print axioms discrete_min
#print axioms component_margin
#print axioms lower_alignment
#print axioms product_le_one
#print axioms sum_nonneg
#print axioms sum_ge_product
end BeattyExactHarmonics118
