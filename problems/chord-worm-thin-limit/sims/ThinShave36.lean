import Std

namespace ThinShave36

-- Only the finite orientation logic and rational local algebra are formalized.
-- The Hilbert-space reduction and the continuum simplex certificate are separate.

def high : Rat := 5671 / 20000
def low : Rat := 277 / 1000
def cut : Rat := 1 / 10
def slope (h : Rat) : Rat := 1 / (4*h) - h
def newSlope : Rat := slope high + (high-low)/cut

theorem parameters : 1/4 < low ∧ low < high ∧ 0 < cut ∧ cut < 1/2 ∧
    slope low ≤ newSlope := by decide +kernel

theorem area_saved : (high-low)*cut/2 = (131 : Rat)/400000 := by decide +kernel

theorem shave_line (h l m a x k : Rat) (hk : k*a=h-l) :
    (h+m*x)-(l+(m+k)*x)=k*(a-x) := by grind

theorem tangent_square (h k x : Rat) (hk : 4*h*k=1) :
    (h*(1-x)+k*x)^2-x*(1-x)=(h*(1-x)-k*x)^2 := by grind

-- true denotes a left apex. All four opposite-sign pairs straddle the midpoint.
-- Then a positive/negative cross pair uses neither shaved endpoint.
theorem opposite_sign_cross (pL pR nL nR : Bool)
    (hLL : pL ≠ nL) (hLR : pL ≠ nR) (hRL : pR ≠ nL) (hRR : pR ≠ nR) :
    (pR = true ∧ nL = false) ∨ (pL = false ∧ nR = true) := by
  cases pL <;> cases pR <;> cases nL <;> cases nR <;> first | contradiction | decide

theorem bad_pair (dP dN lP lN bound : Rat)
    (hp : lP < dP) (hn : dN < -lN) (hb : dP-dN ≤ bound) :
    lP+lN < bound := by grind

#print axioms parameters
#print axioms area_saved
#print axioms shave_line
#print axioms tangent_square
#print axioms opposite_sign_cross
#print axioms bad_pair
end ThinShave36
