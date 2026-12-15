import Std
namespace UniversalRankTwoTail93
open Lean.Grind
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0
set_option maxRecDepth 10000
private theorem sq_nonneg (a : F) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact OrderedRing.mul_nonneg h h
  · have hh := OrderedRing.mul_nonneg (a := -a) (b := -a) (by grind) (by grind)
    grind

theorem tail7 (a : F) : 0 ≤ 49*a^2-56*a+16 := by
  have h := sq_nonneg (7*a-4)
  grind

theorem tail8 (a : F) : 0 ≤ 144*a^2-147*a+38 := by
  have h := sq_nonneg (288*a-147)
  grind

theorem tail9 (a : F) : 0 ≤ 1827*a^2-1722*a+407 := by
  have h := sq_nonneg (3654*a-1722)
  grind

theorem tail10 (a : F) : 0 ≤ 6400*a^2-5600*a+1225 := by
  have h := sq_nonneg (80*a-35)
  grind

theorem dominant_tail (a : F) (ha : 0 ≤ a) (hh : 7/13 ≤ a) :
    (1-a+a/27)*(1+2*a) ≤ 1 := by
  have h := OrderedRing.mul_nonneg (a := a) (b := 52*a-28) ha (by grind)
  grind

theorem nondominant_tail (a : F) (ha : 0 ≤ a) (hh : a ≤ 7/13) :
    28*a*(5+5*a-4*a^2) ≤ 27*(2+2*a+2*a^2) := by
  let x : F := 7/13-a
  have hx : 0 ≤ x := by dsimp [x]; grind
  have hx2 := sq_nonneg x
  have hx3 : 0 ≤ 1234/13-112*x := by dsimp [x]; grind
  have hprod := OrderedRing.mul_nonneg (a := 1234/13-112*x) (b := x*x) hx3 hx2
  have hlin := OrderedRing.mul_nonneg (a := (13722/169 : F)) (b := x) (by grind) hx
  dsimp [x] at hprod hlin
  grind

#print axioms tail7
#print axioms tail8
#print axioms tail9
#print axioms tail10
#print axioms dominant_tail
#print axioms nondominant_tail
end UniversalRankTwoTail93
