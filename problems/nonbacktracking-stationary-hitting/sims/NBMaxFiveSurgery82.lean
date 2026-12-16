import Lean

/- Scalar inequalities for the conditional-forest tree-surgery proof.
   Weighted-tree means and conditional group law are analytic. -/
namespace NBMaxFiveSurgery82

def lam : Rat := 3/16
def h (x : Rat) : Rat := lam*x*x+(1-lam)*(x*x+(1-x)*(1-x))/2

theorem h_leaf : h 1 = 19/32 := by unfold h lam; grind

theorem h_lower (x : Rat) : 247/1024 <= h x := by
  unfold h lam
  by_cases hx : 0<=x-13/32
  · have hs := Rat.mul_nonneg hx hx
    grind
  · have hs := Rat.mul_nonneg (show 0<=13/32-x by grind) (show 0<=13/32-x by grind)
    grind

theorem h_two (x : Rat) (hx : 0<=x) : 13/32-x*(1-x) <= h x := by
  unfold h lam
  grind

theorem suppression_reserve (v J : Rat) (hv : v<=2) (hJ : 0<=J) :
    13/32*v <= (13/32-J/2)*v+J := by
  have hh := Rat.mul_nonneg hJ (show 0<=2-v by grind)
  grind

theorem weight_square (w : Rat) (hw : 1<=w) (hw' : w<=7/5) :
    w*w <= (12/5)*w-7/5 := by
  have hh := Rat.mul_nonneg (show 0<=w-1 by grind) (show 0<=7/5-w by grind)
  grind

theorem kantorovich_polynomial (m s : Rat) (hm : 0<=m) :
    (12/5)*s*m-(7/5)*m*m <= (36/35)*s*s := by
  -- multiply the desired inequality by 35; the gap is (6*s-7*m)^2.
  by_cases hs : 0<=6*s-7*m
  · have hh := Rat.mul_nonneg hs hs
    grind
  · have hh := Rat.mul_nonneg (show 0<=7*m-6*s by grind) (show 0<=7*m-6*s by grind)
    grind

def v (O : Rat) : Rat := 1-36/(35*(O+1))
def g (d delta : Rat) : Rat := 1/delta-1/d-(if delta=1 then 1/3 else 0)
def coeff (delta : Rat) : Rat := if delta=1 then 19/32 else if delta=2 then 13/32 else 247/1024

theorem many_groups : v 4 <= 2*v 1 := by unfold v; grind

theorem case_3_1 : g 3 1+(3-1)/2000 <= coeff 1*v (3-1) := by unfold g coeff v; grind
theorem case_3_2 : g 3 2+(3-2)/2000 <= coeff 2*v (3-2) := by unfold g coeff v; grind
theorem case_4_1 : g 4 1+(4-1)/2000 <= coeff 1*v (4-1) := by unfold g coeff v; grind
theorem case_4_2 : g 4 2+(4-2)/2000 <= coeff 2*v (4-2) := by unfold g coeff v; grind
theorem case_4_3 : g 4 3+(4-3)/2000 <= coeff 3*v (4-3) := by unfold g coeff v; grind
theorem case_5_1 : g 5 1+(5-1)/2000 <= coeff 1*v (5-1) := by unfold g coeff v; grind
theorem case_5_2 : g 5 2+(5-2)/2000 <= coeff 2*v (5-2) := by unfold g coeff v; grind
theorem case_5_3 : g 5 3+(5-3)/2000 <= coeff 3*v (5-3) := by unfold g coeff v; grind
theorem case_5_4 : g 5 4+(5-4)/2000 <= coeff 4*v (5-4) := by unfold g coeff v; grind

theorem loop_reserve : (7/15:Rat)+4/2000 < 1 := by grind
theorem rank_margin (r : Rat) : (2*r)/2000 = r/1000 := by grind

#print axioms h_leaf
#print axioms h_lower
#print axioms h_two
#print axioms suppression_reserve
#print axioms weight_square
#print axioms kantorovich_polynomial
#print axioms many_groups
#print axioms case_3_1
#print axioms case_3_2
#print axioms case_4_1
#print axioms case_4_2
#print axioms case_4_3
#print axioms case_5_1
#print axioms case_5_2
#print axioms case_5_3
#print axioms case_5_4
#print axioms loop_reserve
#print axioms rank_margin
end NBMaxFiveSurgery82
