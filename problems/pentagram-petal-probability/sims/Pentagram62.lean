import Std
namespace Pentagram62

/-- Cross-multiplied positive-root predicate for the conditional threshold. -/
def num (a b l q : Rat) : Rat := l*a*q*(1+a*q)*(1+b*q)*(1+b*q)
def den (a q : Rat) : Rat := a+q

theorem mul4_mono (x₁ x₂ y₁ y₂ z₁ z₂ w₁ w₂ : Rat)
    (hx : 0 ≤ x₁) (hy : 0 ≤ y₁) (hz : 0 ≤ z₁) (hw : 0 ≤ w₁)
    (hX : x₁ ≤ x₂) (hY : y₁ ≤ y₂) (hZ : z₁ ≤ z₂) (hW : w₁ ≤ w₂) :
    x₁*y₁*z₁*w₁ ≤ x₂*y₂*z₂*w₂ := by
  have p1 := Rat.mul_le_mul_of_nonneg_right hX hy
  have p2 := Rat.mul_le_mul_of_nonneg_left hY (show 0 ≤ x₂ by grind)
  have p3 : x₁*y₁ ≤ x₂*y₂ := by grind
  have p4 := Rat.mul_le_mul_of_nonneg_right p3 hz
  have p5 := Rat.mul_le_mul_of_nonneg_left hZ (Rat.mul_nonneg (show 0 ≤ x₂ by grind) (show 0 ≤ y₂ by grind))
  have p6 : x₁*y₁*z₁ ≤ x₂*y₂*z₂ := by grind
  have p7 := Rat.mul_le_mul_of_nonneg_right p6 hw
  have p8 := Rat.mul_le_mul_of_nonneg_left hW (Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ x₂ by grind) (show 0 ≤ y₂ by grind)) (show 0 ≤ z₂ by grind))
  grind

theorem q_cross_strict (a b l x y : Rat) (ha : 0 < a) (hb : 0 ≤ b)
    (hl : 0 < l) (hx : 0 ≤ x) (hxy : x < y) :
    num a b l x * den a y < num a b l y * den a x := by
  have hy : 0 ≤ y := by grind
  have h1 : x*(a+y) < y*(a+x) := by
    have h := Rat.mul_lt_mul_of_pos_left hxy ha
    grind
  have h2 : 0 ≤ x*(a+y) := Rat.mul_nonneg hx (by grind)
  have h3 : 0 < l*a := Rat.mul_pos hl ha
  have h4 : 0 < 1+a*x := by
    have h := Rat.mul_nonneg (show 0 ≤ a by grind) hx
    grind
  have h5 : 0 < 1+b*x := by
    have h := Rat.mul_nonneg hb hx
    grind
  have h6 : 1+a*x ≤ 1+a*y := by
    have h := Rat.mul_le_mul_of_nonneg_left (show x ≤ y by grind) (show 0 ≤ a by grind)
    grind
  have h7 : 1+b*x ≤ 1+b*y := by
    have h := Rat.mul_le_mul_of_nonneg_left (show x ≤ y by grind) hb
    grind
  have h8 : 0 < l*a*(1+a*x)*(1+b*x)*(1+b*x) :=
    Rat.mul_pos (Rat.mul_pos (Rat.mul_pos h3 h4) h5) h5
  have h9 := Rat.mul_lt_mul_of_pos_right h1 h8
  have h10 := mul4_mono (y*(a+x)) (y*(a+x)) (1+a*x) (1+a*y) (1+b*x) (1+b*y) (1+b*x) (1+b*y)
    (Rat.mul_nonneg hy (by grind)) (by grind) (by grind) (by grind) (by grind) h6 h7 h7
  have h11 := Rat.mul_le_mul_of_nonneg_left h10 (show 0 ≤ l*a by grind)
  unfold num den
  grind

/-- The score is monotone in all three parameters. -/
theorem parameter_cross_mono (a A b B l L q : Rat)
    (ha : 0 < a) (hA : a ≤ A) (hb : 0 ≤ b) (hB : b ≤ B)
    (hl : 0 < l) (hL : l ≤ L) (hq : 0 ≤ q) :
    num a b l q * den A q ≤ num A B L q * den a q := by
  have p1 := Rat.mul_le_mul_of_nonneg_right hA hq
  have p2 : a*(A+q) ≤ A*(a+q) := by grind
  have ap := Rat.mul_nonneg (show 0 ≤ a by grind) hq
  have bp := Rat.mul_nonneg hb hq
  have p4 := Rat.mul_le_mul_of_nonneg_right hB hq
  have m1 := mul4_mono (a*(A+q)) (A*(a+q)) (1+a*q) (1+A*q) (1+b*q) (1+B*q) (1+b*q) (1+B*q)
    (Rat.mul_nonneg (by grind) (by grind)) (by grind) (by grind) (by grind) p2 (by grind) (by grind) (by grind)
  have m2 := Rat.mul_le_mul_of_nonneg_left m1 (show 0 ≤ l*q by exact Rat.mul_nonneg (by grind) hq)
  have m3 := Rat.mul_le_mul_of_nonneg_right hL hq
  have p5 : 0 ≤ A*(a+q)*(1+A*q)*(1+B*q)*(1+B*q) := by
    apply Rat.mul_nonneg
    · apply Rat.mul_nonneg
      · apply Rat.mul_nonneg
        · exact Rat.mul_nonneg (by grind) (by grind)
        · have hp := Rat.mul_nonneg (show 0 ≤ A by grind) hq
          grind
      · have hp := Rat.mul_nonneg (show 0 ≤ B by grind) hq
        grind
    · have hp := Rat.mul_nonneg (show 0 ≤ B by grind) hq
      grind
  have m4 := Rat.mul_le_mul_of_nonneg_right m3 p5
  unfold num den
  grind

/-- A bracket is valid whenever its endpoint predicates have certified signs. -/
theorem bracket (a b l q x y : Rat) (ha : 0 < a) (hb : 0 ≤ b) (hl : 0 < l)
    (hq : 0 ≤ q) (_hx : 0 ≤ x) (hy : 0 ≤ y)
    (root : num a b l q = den a q)
    (left : num a b l x ≤ den a x) (right : den a y ≤ num a b l y) : x ≤ q ∧ q ≤ y := by
  constructor
  · by_cases h : x ≤ q
    · exact h
    · have hlt : q < x := by grind
      have hc := q_cross_strict a b l q x ha hb hl hq hlt
      have hden : 0 ≤ den a q := by unfold den; grind
      have hm := Rat.mul_le_mul_of_nonneg_right left hden
      rw [root] at hc
      grind
  · by_cases h : q ≤ y
    · exact h
    · have hlt : y < q := by grind
      have hc := q_cross_strict a b l y q ha hb hl hy hlt
      have hden : 0 ≤ den a q := by unfold den; grind
      have hm := Rat.mul_le_mul_of_nonneg_right right hden
      rw [root] at hc
      grind

/-- Numerator polynomial identity for the fourth-order implicit recurrence. -/
theorem quartic_coefficient (b1 b2 b3 b4 l1 l2 l3 l4 : Rat) :
    l1*b4 + l2*(2*b1*b3+b2*b2) + l3*(3*b1*b1*b2) + l4*b1*b1*b1*b1 =
    l1*b4 + l2*(b1*b3+b2*b2+b3*b1) + l3*(b1*b1*b2+b1*b2*b1+b2*b1*b1) + l4*(b1*b1*b1*b1) := by grind

/-- Exact normalized fourth-order Gauss remainder moment, including 4! scaling. -/
theorem gauss_moment : (1:Rat)/80 - 2*(1/12)*(1/12) + (1/12)*(1/12) = 1/180 := by grind

theorem midpoint_moment : (2:Rat)*(1/2)*(1/2)*(1/2)/3 = 1/12 := by grind

/-- Finite positive partition additivity: local integral enclosures compose. -/
theorem add_bounds (p q lo1 lo2 hi1 hi2 : Rat)
    (hp1 : lo1 ≤ p) (hp2 : p ≤ hi1) (hq1 : lo2 ≤ q) (hq2 : q ≤ hi2) :
    lo1+lo2 ≤ p+q ∧ p+q ≤ hi1+hi2 := by grind

theorem ci_certificate : (576449202868863716 : Rat)/1152921504606846976 < 1/2 := by grind

theorem local_certificate : (576449211610346393 : Rat)/1152921504606846976 < 1/2 := by grind

#print axioms q_cross_strict
#print axioms parameter_cross_mono
#print axioms bracket
#print axioms quartic_coefficient
#print axioms gauss_moment
#print axioms midpoint_moment
#print axioms add_bounds
#print axioms ci_certificate
#print axioms local_certificate
end Pentagram62
