import Std

namespace Lattice73

theorem row_bounds (r i j : Int) (hi : 0 ≤ i) (hri : i ≤ r) :
    (-r ≤ j ∧ j ≤ r ∧ -r ≤ -i-j ∧ -i-j ≤ r) ↔ (-r ≤ j ∧ j ≤ r-i) := by omega

theorem midpoint_endpoints (r i : Int) :
    2*(-r)-1 = -(2*r+1) ∧ 2*(r-i)+1 = (2*r+1)-2*i := by omega

theorem row_symmetry (i j : Int) : -i-(-i-j)=j := by omega

theorem cell_cusps (r i : Int) (hi : 0 ≤ i) (hir : i ≤ r) :
    -r ≤ (0:Int) ∧ (0:Int) ≤ r-i ∧ -r ≤ -i ∧ -i ≤ r-i := by omega

-- The coefficient cancellation after substituting exact endpoint identities.
theorem endpoint_cancel (v w : Rat) :
    -(v/8+w/4) - (-(w/4)) = -v/8 := by grind

-- Pseudodeterminant factors of a tripartite Markov block.
theorem factor (x : Rat) : (1+2*x)*(1-x)*(1-x) = 1-3*x*x+2*x*x*x := by grind

theorem exceptional_factor : (3:Rat)*(3/2)*(3/2)=27/4 := by grind

def eps : Rat := 1/100000000000000
def epsD : Rat := 2/1000000000000
def radius : Rat := 3/10000000000000
def gamma : Rat := 4/25

theorem min_a : (693:Rat)/1000*(1-radius)>69/100 := by decide +kernel
theorem max_a : (19:Rat)/12/(1-radius)<8/5 := by decide +kernel
theorem gap : (69:Rat)/100 * (69/100) * (69/100) / 2 > gamma := by decide +kernel
theorem row_square : (4:Rat)*(1+eps)<(201/100)*(201/100) := by decide +kernel
theorem inverse_bound : (1+2*(201:Rat)/100/gamma)/(1-eps)<27 := by decide +kernel
theorem contraction_ball : (27:Rat)*(eps+(1+eps)*(9/2)*radius*radius/(1-3*radius))<radius := by decide +kernel
theorem contraction_factor : (27:Rat)*3*(1+eps)*(1/(1-3*radius)-1)<1/4 := by decide +kernel
theorem derivative_square : (8:Rat)/5*(8/5)*(8/5)<(203/100)*(203/100) := by decide +kernel
theorem derivative_inverse : 1+(203:Rat)/100/gamma<14 := by decide +kernel

def derivativeError : Rat := 14*(epsD+eps*(6/5)+(3*radius/(1-3*radius))*(11/10+(1+eps)*(6/5)))
theorem derivative_err : derivativeError<1/10000000000 := by decide +kernel

theorem derivative_positive : (1:Rat)/50-derivativeError>0 := by decide +kernel

theorem trace_radius_even : ((1504:Rat)/1000+760/1000)/2-1 < (2/5)*(2/5) := by decide +kernel
theorem trace_radius_odd : ((1504:Rat)/1000-690/1000)/2-1/4 < (2/5)*(2/5) := by decide +kernel

#print axioms row_bounds
#print axioms midpoint_endpoints
#print axioms row_symmetry
#print axioms cell_cusps
#print axioms endpoint_cancel
#print axioms factor
#print axioms exceptional_factor
#print axioms min_a
#print axioms max_a
#print axioms gap
#print axioms row_square
#print axioms inverse_bound
#print axioms contraction_ball
#print axioms contraction_factor
#print axioms derivative_square
#print axioms derivative_inverse
#print axioms derivative_err
#print axioms derivative_positive
#print axioms trace_radius_even
#print axioms trace_radius_odd

end Lattice73
