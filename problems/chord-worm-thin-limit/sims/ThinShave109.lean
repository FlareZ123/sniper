import Std

namespace ThinShave109

def high : Rat := 5671 / 20000
def low : Rat := 2765 / 10000
def cut : Rat := 105 / 1000
def oldLow : Rat := 277 / 1000
def oldCut : Rat := 1 / 10

def tangentSlope (h : Rat) : Rat := 1 / (4*h) - h
def deltaSlope : Rat := (high-low)/cut
def newSlope : Rat := tangentSlope high + deltaSlope

theorem parameters :
    1/4 < low ∧ low < high ∧ 0 < cut ∧ cut < 1/2 ∧
      tangentSlope low ≤ newSlope := by
  decide +kernel

theorem exact_area_saved :
    (high-low)*cut/2 = (2961 : Rat)/8000000 := by
  decide +kernel

theorem improvement_over_previous :
    (high-low)*cut/2 - (high-oldLow)*oldCut/2 = (341 : Rat)/8000000 := by
  decide +kernel

theorem delta_slope_identity : deltaSlope*cut = high-low := by
  decide +kernel

theorem shave_line (h l m a x k : Rat) (hk : k*a=h-l) :
    (h+m*x)-(l+(m+k)*x)=k*(a-x) := by
  grind

theorem line_gap (x : Rat) :
    high + tangentSlope high*x - (low + newSlope*x) = deltaSlope*(cut-x) := by
  exact shave_line high low (tangentSlope high) cut x deltaSlope delta_slope_identity

theorem new_line_below_old (x : Rat) (_hx0 : 0 ≤ x) (hxa : x ≤ cut) :
    low + newSlope*x ≤ high + tangentSlope high*x := by
  have hd : 0 ≤ deltaSlope := by decide +kernel
  have hcx : 0 ≤ cut-x := (Rat.le_iff_sub_nonneg x cut).mp hxa
  have hp : 0 ≤ deltaSlope*(cut-x) := Rat.mul_nonneg hd hcx
  apply (Rat.le_iff_sub_nonneg _ _).mpr
  rw [line_gap]
  exact hp

theorem new_line_above_tangent (x : Rat) (hx0 : 0 ≤ x) :
    low + tangentSlope low*x ≤ low + newSlope*x := by
  have hs : tangentSlope low ≤ newSlope := by decide +kernel
  exact (Rat.add_le_add_left (c := low)).mpr
    (Rat.mul_le_mul_of_nonneg_right hs hx0)

theorem tangent_square (h k x : Rat) (hk : 4*h*k=1) :
    (h*(1-x)+k*x)^2-x*(1-x)=(h*(1-x)-k*x)^2 := by
  grind

theorem low_tangent_identity (x : Rat) :
    (low*(1-x)+(1/(4*low))*x)^2-x*(1-x) =
      (low*(1-x)-(1/(4*low))*x)^2 := by
  have hk : 4*low*(1/(4*low))=1 := by decide +kernel
  exact tangent_square low (1/(4*low)) x hk

theorem opposite_sign_cross (pL pR nL nR : Bool)
    (hLL : pL ≠ nL) (hLR : pL ≠ nR) (hRL : pR ≠ nL) (hRR : pR ≠ nR) :
    (pR = true ∧ nL = false) ∨ (pL = false ∧ nR = true) := by
  cases pL <;> cases pR <;> cases nL <;> cases nR <;>
    first | contradiction | decide

theorem bad_pair (dP dN lP lN bound : Rat)
    (hp : lP < dP) (hn : dN < -lN) (hb : dP-dN ≤ bound) :
    lP+lN < bound := by
  grind

#print axioms parameters
#print axioms exact_area_saved
#print axioms improvement_over_previous
#print axioms delta_slope_identity
#print axioms shave_line
#print axioms line_gap
#print axioms new_line_below_old
#print axioms new_line_above_tangent
#print axioms tangent_square
#print axioms low_tangent_identity
#print axioms opposite_sign_cross
#print axioms bad_pair

end ThinShave109
