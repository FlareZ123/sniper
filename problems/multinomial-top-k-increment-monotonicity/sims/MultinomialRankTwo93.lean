import Std

/-! Generic ordered-field scalar core for the rank-two tie contraction.
The probabilistic orbit induction and finite polynomial enumeration are in the manuscript. -/
namespace MultinomialRankTwo93
open Lean.Grind
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Adding a rate no larger than the previous total cannot lower e3/P^2.
theorem add_rate (P t u v : F) (hP : 0 ≤ P) (ht : 0 ≤ t) (htP : t ≤ P)
    (hv : 0 ≤ v) (he : 3*v ≤ P*u) :
    v*(P+t)^2 ≤ P^2*(v+t*u) := by
  have h1 := OrderedRing.mul_nonneg (a := P) (b := P*u-3*v) hP (by grind)
  have h2 := OrderedRing.mul_nonneg (a := P-t) (b := v) (by grind) hv
  have h3 : 0 ≤ P^2*u-(2*P+t)*v := by grind
  have h4 := OrderedRing.mul_nonneg ht h3
  grind

-- Swap inequality after omitting a distinguished dominant rate a.
-- u,v are e2,e3 of the rates other than a,b; s is their total.
theorem swap_slack (a b s u v P : F) (ha : 1 ≤ 2*a) (hb : 0 ≤ b)
    (hs : 0 ≤ s) (_hu : 0 ≤ u) (_hv : 0 ≤ v) (ht : a+b+s=1)
    (hP : P=1-b) (hu2 : 2*u ≤ s^2) (hv3 : 6*v ≤ s^3) :
    P*(b*u+v) ≤ a^2*((a*s+u)-(1+P)*(a*b*s+(a+b)*u+v)) := by
  have ha0 : 0 ≤ a := by grind
  have ha2 : 0 ≤ a^2 := by
    have hh := OrderedRing.mul_nonneg ha0 ha0
    grind
  have hb2 : 2*b ≤ 1 := by grind
  have hP0 : 0 ≤ P := by grind
  have h2b : 0 ≤ 2-b := by grind
  have h4a : 0 ≤ 4*a^2-1 := by
    have h := OrderedRing.mul_nonneg (a := 2*a-1) (b := 2*a+1) (by grind) (by grind)
    grind
  have hhalf : 0 ≤ 1/2-b-s := by grind
  have hC1 := OrderedRing.mul_nonneg h2b hhalf
  have hC2 := OrderedRing.mul_nonneg (a := b) (b := 3/2-b) hb (by grind)
  have hC : 0 ≤ P-(2-b)*s := by grind
  have hC3 := OrderedRing.mul_nonneg ha2 hC
  have hC4 := OrderedRing.mul_nonneg hP0 hb
  have hc : 0 ≤ a^2*(P-(2-b)*s)+P*b := by grind
  have hD1 := OrderedRing.mul_nonneg ha2 h2b
  have hd : 0 ≤ a^2*(2-b)+P := by grind
  have hE1 := OrderedRing.mul_nonneg (a := 1+4*b) (b := 1/2-b-s) (by grind) hhalf
  have hsq : 0 ≤ (2*b-1/2)^2 := by
    by_cases h : 0 ≤ 2*b-1/2
    · have hh := OrderedRing.mul_nonneg h h
      grind
    · have hneg : 0 ≤ -(2*b-1/2) := by grind
      have hm := OrderedRing.mul_nonneg hneg hneg
      grind
  have hE : 0 ≤ P-(1+4*b)*s := by grind
  have hF1 := OrderedRing.mul_nonneg (a := 2*a-1) (b := P) (by grind) hP0
  have hF2 : 0 ≤ (2*a-1)*P+P-(1+4*b)*s := by grind
  have hF3 := OrderedRing.mul_nonneg ha2 hF2
  have hbs := OrderedRing.mul_nonneg hb hs
  have hF4 := OrderedRing.mul_nonneg hbs h4a
  have hF : 0 ≤ 2*a^3*P-(a^2+b)*s := by grind
  have hG1 := OrderedRing.mul_nonneg h4a (b := 1-b/2) (by grind)
  have hG : 0 ≤ 2*a^2*(2-b)-P := by grind
  have hU := OrderedRing.mul_nonneg hc (b := s^2-2*u) (by grind)
  have hV := OrderedRing.mul_nonneg hd (b := s^3-6*v) (by grind)
  have hPs := OrderedRing.mul_nonneg hP0 hs
  have h1 := OrderedRing.mul_nonneg hPs hF
  have hs2 := OrderedRing.mul_nonneg hs hs
  have hs3 : 0 ≤ s^3 := by
    have hh := OrderedRing.mul_nonneg hs2 hs
    grind
  have h2 := OrderedRing.mul_nonneg hG hs3
  have he : 6*(a^2*((a*s+u)-(1+P)*(a*b*s+(a+b)*u+v))-P*(b*u+v)) =
      3*((a^2*(P-(2-b)*s)+P*b)*(s^2-2*u)) +
      (a^2*(2-b)+P)*(s^3-6*v) +
      3*((P*s)*(2*a^3*P-(a^2+b)*s)) + (2*a^2*(2-b)-P)*s^3 := by
    grind
  have hn : 0 ≤ 6*(a^2*((a*s+u)-(1+P)*(a*b*s+(a+b)*u+v))-P*(b*u+v)) := by
    rw [he]
    grind
  grind

-- The three finite-dimension scalar contraction gates, as positive squares.
theorem tail_four (a : F) : 0 < 64*a^2-104*a+49 := by
  have h : 0 ≤ (8*a-13/2)^2 := by
    by_cases h : 0 ≤ 8*a-13/2
    · have hh := OrderedRing.mul_nonneg h h
      grind
    · have h' : 0 ≤ -(8*a-13/2) := by grind
      have hh := OrderedRing.mul_nonneg h' h'
      grind
  grind

theorem tail_five (a : F) : 0 < 45*a^2-66*a+25 := by
  have h : 0 ≤ (15*a-11)^2 := by
    by_cases h : 0 ≤ 15*a-11
    · have hh := OrderedRing.mul_nonneg h h
      grind
    · have h' : 0 ≤ -(15*a-11) := by grind
      have hh := OrderedRing.mul_nonneg h' h'
      grind
  grind

theorem tail_six (a : F) : 0 < 32*a^2-40*a+13 := by
  have h : 0 ≤ (8*a-5)^2 := by
    by_cases h : 0 ≤ 8*a-5
    · have hh := OrderedRing.mul_nonneg h h
      grind
    · have h' : 0 ≤ -(8*a-5) := by grind
      have hh := OrderedRing.mul_nonneg h' h'
      grind
  grind

-- Reverse-deletion margin lambda_R >= a+1/100 for a <= 11/20.
theorem reverse_margin (a : F) (ha : 0 ≤ a) (h : 20*a ≤ 11) :
    0 < 195-305*a-296*a^2+400*a^3 := by
  let x : F := 11/20-a
  have hx : 0 ≤ x := by dsimp [x]; grind
  have hxb : x ≤ 11/20 := by dsimp [x]; grind
  have hx2 := OrderedRing.mul_nonneg hx hx
  have h1 := OrderedRing.mul_nonneg (a := 364-400*x) (b := x^2) (by grind) (by grind)
  have he : 195-305*a-296*a^2+400*a^3 = (364-400*x)*x^2+1338*x/5+213/50 := by
    dsimp [x]
    grind
  grind

-- With a >= 11/20 and q >= 21m, the hazard gate follows.
theorem large_rate_gate (a : F) (ha : 0 ≤ a) (h : 11 ≤ 20*a) :
    (21*(1-a)+a)*(1+2*a) ≤ 21 := by
  have h1 := OrderedRing.mul_nonneg ha (b := 40*a-22) (by grind)
  grind

#print axioms add_rate
#print axioms swap_slack
#print axioms tail_four
#print axioms tail_five
#print axioms tail_six
#print axioms reverse_margin
#print axioms large_rate_gate
end MultinomialRankTwo93
