import Std

/-! Exact rational arithmetic for the 18-variable, two-bag SOS obstruction.
The separate written proof and Python replay supply the real polynomial,
SOS, subspace, and strict moment arguments. -/
namespace TwoSeparatorObstruction22

def eps : Rat := 1/100000000
def a : Rat := 1/25
def C : Rat := 416
def b : Rat := C/(24*(1+eps)*a)
def zBase : Rat := 384+4512*eps
def yBase : Rat := -432+4608*eps
def diagPure : Rat := 360*(1+eps)*a*a
def diagTriple : Rat := 8*eps*b*b
def zCorrection (n m : Rat) : Rat :=
  (C-zBase-n*diagPure-m*diagTriple)/(360*(1+eps))
def yCorrection : Rat := (-C-yBase)/(360*(9+81*eps))

-- Local base F = sum_i z_i^2(z_i^2-sum_{j!=i}z_j^2-y^2)^2.
theorem base_pure_z : (360-24*8+9*24 : Rat)=384 := by decide +kernel
theorem base_pure_y : (-2*24*9 : Rat) = -432 := by decide +kernel
theorem base_laplacian_z :
    (360-48*8-24*8+48*28-864+1944+288*8 : Rat)=4512 := by decide +kernel
theorem base_laplacian_y :
    (-48*9+432*9+32*36 : Rat)=4608 := by decide +kernel

-- A pair correction (a z_k^3+b z_k z_i z_j)^2, k distinct from i,j.
theorem pair_cross : 48*(1+eps)*a*b=2*C := by decide +kernel
theorem pure_diag_pos : 0<diagPure := by decide +kernel
theorem triple_diag_pos : 0<diagTriple := by decide +kernel
theorem worst_count_margin : 0<C-zBase-36*diagPure-36*diagTriple := by decide +kernel
theorem correction_y_pos : 0<yCorrection := by decide +kernel
theorem correction_y_exact : yBase+360*(9+81*eps)*yCorrection= -C := by decide +kernel

-- The literal choice k = least coordinate distinct from i,j has these counts.
def nCounts : List Rat := [28,7,1,0,0,0,0,0,0]
def mCounts : List Rat := [36,15,9,8,8,8,8,8,8]
def pairs : List (Rat × Rat) := nCounts.zip mCounts

theorem literal_positive : (pairs.all fun p => 0 < zCorrection p.1 p.2)=true := by decide +kernel

theorem literal_exact :
    (pairs.all fun p => zBase+p.1*diagPure+p.2*diagTriple+
      360*(1+eps)*zCorrection p.1 p.2=C)=true := by decide +kernel

-- Abstract cancellation of the two opposite separator loads.
theorem cancel_loads (s t c : Rat) : c*(s*s-t*t)+c*(t*t-s*s)=0 := by grind

#print axioms base_pure_z
#print axioms base_pure_y
#print axioms base_laplacian_z
#print axioms base_laplacian_y
#print axioms pair_cross
#print axioms pure_diag_pos
#print axioms triple_diag_pos
#print axioms worst_count_margin
#print axioms correction_y_pos
#print axioms correction_y_exact
#print axioms literal_positive
#print axioms literal_exact
#print axioms cancel_loads
end TwoSeparatorObstruction22
