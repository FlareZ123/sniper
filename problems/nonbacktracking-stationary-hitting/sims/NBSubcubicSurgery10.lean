import Lean

/- Scalar determinant and variance bounds for subcubic port-tree surgery.
   The spanning-tree and electrical identities are proved analytically. -/
namespace NBSubcubicSurgery10

theorem cubic_event_identity (a b c : Rat) :
    b+c-3*(a*b-((c-a-b)/2)^2) =
      (b+c)*(1-3*a/2)+3*a^2/4+3*(b-c)^2/4 := by grind

theorem half_diag (a b c : Rat) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c)
    (h : 0 <= a*b-((c-a-b)/2)^2) : a/2 <= b+c := by
  by_cases hn : a/2 <= b+c
  · exact hn
  · exfalso
    have hlt : b+c < a/2 := by grind
    have hp : 0 < a := by grind
    have hh := Rat.mul_pos hp (show 0 < a-2*(b+c) by grind)
    have hs : 0 <= (b-c)^2 := by
      by_cases hbc : c <= b
      · have h' := Rat.mul_nonneg (show 0 <= b-c by grind) (show 0 <= b-c by grind)
        grind
      · have h' := Rat.mul_nonneg (show 0 <= c-b by grind) (show 0 <= c-b by grind)
        grind
    grind

theorem cubic_event_lower (a b c : Rat) (ha : a <= 2/3) (hs : a/2 <= b+c) :
    a/2 <= b+c-3*(a*b-((c-a-b)/2)^2) := by
  have hp := Rat.mul_nonneg (show 0 <= b+c-a/2 by grind) (show 0 <= 1-3*a/2 by grind)
  have hh : 0 <= (b-c)^2 := by
    by_cases hbc : c <= b
    · have h' := Rat.mul_nonneg (show 0 <= b-c by grind) (show 0 <= b-c by grind)
      grind
    · have h' := Rat.mul_nonneg (show 0 <= c-b by grind) (show 0 <= c-b by grind)
      grind
  grind

theorem suppression_reserve (q A w : Rat) (hq0 : 0 <= q) (hq1 : q <= 1)
    (hA0 : 0 <= A) (hA2 : A <= 2) (hw0 : 0 <= w) (hw1 : w <= 1/4) :
    q*A/4 <= 2*q*w+A*(1/4-w) := by
  have h1 := Rat.mul_nonneg (show 0 <= 2-A by grind) (Rat.mul_nonneg hq0 hw0)
  have h2 := Rat.mul_nonneg hA0 (Rat.mul_nonneg (show 0 <= 1-q by grind) (show 0 <= 1/4-w by grind))
  grind

theorem edge_margin (q : Rat) (hq : 0 <= q) (hq' : q <= 3/5) :
    q/60 <= q*(1-q)/2+q^2/4-q/3 := by
  have h := Rat.mul_nonneg hq (show 0 <= 3/5-q by grind)
  grind

theorem unique_leverage (p R a : Rat) (hR : 0 < R) (ha : R <= a)
    (hp : p*(R+a)=a) : 1/2 <= p := by
  by_cases h : 1/2 <= p
  · exact h
  · exfalso
    have h' := Rat.mul_pos (show 0 < 1/2-p by grind) (show 0 < R+a by grind)
    grind

theorem double_leverage (p R a : Rat) (hR : 0 < R) (ha : 2*R <= a)
    (hp : p*(R+2*a)=a) : 2/5 <= p := by
  by_cases h : 2/5 <= p
  · exact h
  · exfalso
    have h' := Rat.mul_pos (show 0 < 2/5-p by grind) (show 0 < R+2*a by grind)
    grind

#print axioms cubic_event_identity
#print axioms half_diag
#print axioms cubic_event_lower
#print axioms suppression_reserve
#print axioms edge_margin
#print axioms unique_leverage
#print axioms double_leverage
end NBSubcubicSurgery10
