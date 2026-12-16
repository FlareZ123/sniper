import Std

namespace BeattyLinear118

-- The circle grid-count and interval-component hypotheses imply xy >= delta.
theorem thickened_product (x y r s delta : Rat)
    (hd : 0 ≤ delta) (hx : delta*r ≤ x) (hy : delta*s ≤ y)
    (hgrid : 1 ≤ s*x+r*y-delta*r*s) : delta ≤ x*y := by
  have h₁ := Rat.mul_le_mul_of_nonneg_left hgrid hd
  have h₂ : 0 ≤ (x-delta*r)*(y-delta*s) :=
    Rat.mul_nonneg (by grind) (by grind)
  grind

-- Algebra for the finite Cauchy inequality without square roots.
theorem cross_product (a b c d t : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (ht : 0 ≤ t) (h1 : t ≤ a*b) (h2 : t ≤ c*d) :
    2*t ≤ a*d+c*b := by
  have hab := Rat.mul_nonneg ha hb
  have hcd := Rat.mul_nonneg hc hd
  have h₁ := Rat.mul_le_mul_of_nonneg_right h1 ht
  have h₂ := Rat.mul_le_mul_of_nonneg_left h2 hab
  have hp : t*t ≤ (a*d)*(c*b) := by grind
  have hnon : 0 ≤ a*d+c*b := by
    have := Rat.mul_nonneg ha hd
    have := Rat.mul_nonneg hc hb
    grind
  have hs : 0 ≤ (a*d-c*b)*(a*d-c*b) := by
    by_cases h : 0 ≤ a*d-c*b
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(a*d-c*b) := by grind
      have := Rat.mul_nonneg h' h'
      grind
  by_cases h : 2*t ≤ a*d+c*b
  · exact h
  · have hlt : a*d+c*b < 2*t := by grind
    have hp0 : 0 < 2*t := by grind
    have h₃ := Rat.mul_lt_mul_of_pos_right hlt hp0
    have h₄ := Rat.mul_le_mul_of_nonneg_left (show a*d+c*b ≤ 2*t by grind) hnon
    grind

-- Sum the cross terms of one pair against a list of compatible pairs.
theorem cross_sum (a b t : Rat) (l : List (Rat × Rat))
    (ha : 0 ≤ a) (hb : 0 ≤ b) (ht : 0 ≤ t) (h : t ≤ a*b)
    (hl : ∀ p ∈ l, 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ t ≤ p.1*p.2) :
    2*(l.length : Rat)*t ≤ a*(l.map Prod.snd).sum + b*(l.map Prod.fst).sum := by
  induction l with
  | nil => simp <;> grind
  | cons p l ih =>
    have hp := hl p (by simp)
    have htail : ∀ p ∈ l, 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ t ≤ p.1*p.2 := by
      intro q hq
      exact hl q (by simp [hq])
    have hcross := cross_product a b p.1 p.2 t ha hb hp.1 hp.2.1 ht h hp.2.2
    have hi := ih htail
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    grind

-- Exact paired Cauchy bound for arbitrarily many factors.
theorem paired_sum (t : Rat) (l : List (Rat × Rat)) (ht : 0 ≤ t)
    (hl : ∀ p ∈ l, 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ t ≤ p.1*p.2) :
    (l.length : Rat)*(l.length : Rat)*t ≤
      (l.map Prod.fst).sum * (l.map Prod.snd).sum := by
  induction l with
  | nil => simp <;> grind
  | cons p l ih =>
    have hp := hl p (by simp)
    have htail : ∀ p ∈ l, 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ t ≤ p.1*p.2 := by
      intro q hq
      exact hl q (by simp [hq])
    have hcross := cross_sum p.1 p.2 t l hp.1 hp.2.1 ht hp.2.2 htail
    have hi := ih htail
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    grind

-- Exact arithmetic of the unshifted lower construction: K <= V-2 gives
-- a positive margin on both parities for q < 1/(2V).
theorem lower_margin (q v k : Rat) (hq : 2*v*q < 1)
    (hk : k ≤ v-2) : 2*v*q+k+1 < v := by grind

-- With a relative parity shift, K <= V-1 suffices.
theorem shifted_margin (q v k : Rat) (hq : 2*v*q < 1)
    (hk : k ≤ v-1) : 2*v*q+k < v := by grind

#print axioms thickened_product
#print axioms cross_product
#print axioms cross_sum
#print axioms paired_sum
#print axioms lower_margin
#print axioms shifted_margin
end BeattyLinear118
