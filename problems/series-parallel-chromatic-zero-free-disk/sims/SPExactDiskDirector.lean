import Std

set_option warningAsError true
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 3000000

namespace SPExactDiskDirector
open Lean.Grind Std
section Ordered
variable {K : Type} [Field K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

def N (t : K) : K := 43422794439*t^4+114952874960*t^3+22773777678*t^2-47272661040*t+80498389639

theorem sq_nonneg (x : K) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact OrderedRing.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have := OrderedRing.mul_nonneg hn hn
    grind

theorem quartic_sos (t : K) :
    252970493226717790199933809621104*N t =
      5825753420408922526736*(43422794439*t*t+57476437480*t-43422794439)^2 +
      (2912876710204461263368*t+2938864016635706390880)^2 +
      742109896141973083890225228740241933926400 := by
  unfold N
  grind

theorem quartic_pos (t : K) : 0 < N t := by
  have h := quartic_sos t
  have h1 := sq_nonneg (43422794439*t*t+57476437480*t-43422794439)
  have h2 := sq_nonneg (2912876710204461263368*t+2938864016635706390880)
  have h3 := OrderedRing.mul_nonneg (show (0:K) ≤ 5825753420408922526736 by grind) h1
  by_cases hn : 0 < N t
  · exact hn
  · have hz : N t ≤ 0 := by grind
    have hh := OrderedRing.mul_le_mul_of_nonneg_left hz (show (0:K) ≤ 252970493226717790199933809621104 by grind)
    grind

theorem boundary_identity (t : K) :
    let d := 1+t*t
    let X := 60*d+290*(1-t*t)
    let Y := -137*d+580*t
    let U := X*X-Y*Y-60000*d*d
    let V := 2*X*Y+137000*d*d
    290^2*1000^2*d^4-U*U-V*V = d*d*N t := by
  dsimp
  unfold N
  grind

theorem parameter_checks :
    (60/1000:K)^2+(137/1000)^2 < (15/100)^2 ∧
    (1-60/1000:K)^2+(137/1000)^2 = 902369/1000000 ∧
    (902369/1000000:K)-(29/100)^2 = 818269/1000000 ∧
    (9/10:K)^2 < 818269/1000000 ∧
    (18/125:K)^2*(902369/1000000) < (137/1000)^2 ∧
    (707664397539/902369000000:K)*(902369/1000000) =
      (818269/1000000)*((1-60/1000)^2-(137/1000)^2) ∧
    (5268834091/22559225000:K)*(902369/1000000) =
      (818269/1000000)*(2*(1-60/1000)*(137/1000)) ∧
    (1-707664397539/902369000000:K)^2+(5268834091/22559225000)^2 =
      91234143133319209/902369000000000000 ∧
    (1/16:K) < 91234143133319209/902369000000000000 ∧
    (44/100:K)^2 < 1/4 := by
  grind

theorem triangle_obstruction (r s b : K) (hr : 0 ≤ r)
    (hs : 9/10 ≤ s) (hb : 18/125 ≤ b) :
    r < b*(s+2*r)+r*r := by
  have hn : 0 ≤ s+2*r := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hb hn
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left (show 9/10+2*r ≤ s+2*r by grind) (show (0:K) ≤ 18/125 by grind)
  have h3 := sq_nonneg (250*r-89)
  have he : 62500*(r*r-(89/125)*r+81/625) = (250*r-89)^2+179 := by grind
  by_cases h : r < b*(s+2*r)+r*r
  · exact h
  · have hz : r*r-(89/125)*r+81/625 ≤ 0 := by grind
    have hh := OrderedRing.mul_le_mul_of_nonneg_left hz (show (0:K) ≤ 62500 by grind)
    grind

theorem radial_implies_triangle_bound (r c s : K) (hc : 0 ≤ c)
    (hs : s ≤ 1+c) (h : (r+c)^2 ≤ r-c) :
    c*(s+2*r)+r*r ≤ r := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hs hc
  grind

end Ordered
#print axioms quartic_sos
#print axioms quartic_pos
#print axioms boundary_identity
#print axioms parameter_checks
#print axioms triangle_obstruction
#print axioms radial_implies_triangle_bound
end SPExactDiskDirector
