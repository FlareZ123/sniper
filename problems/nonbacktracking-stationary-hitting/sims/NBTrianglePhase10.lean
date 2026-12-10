import Lean

/- Scalar algebra for the triangle-capped-tree phase theorem.
   The weighted tree, Huffman and asymptotic arguments are analytic. -/
namespace NBTrianglePhase10

def f (m t : Rat) := 2*t*(m-t)
def g (m t : Rat) := (f m t + f m (t+1))/2

theorem collapsed_cut (m x : Rat) :
    g m (x-1) = 2*x*(m+1-x)-(m+1) := by grind [g,f]

theorem penalty_step (d : Rat) :
    (d-2)*(d-3)*(d-1)-(d-3)*(d-4)*d = d*(d-1)-6 := by grind

theorem degree_cut_margin (x : Rat) (hx : 0 <= x) :
    0 < (x+23)^3-25*(x+23)^2+66*(x+23)-48 := by
  have h2 := Rat.mul_nonneg hx hx
  have h3 := Rat.mul_nonneg h2 hx
  grind

theorem many_clusters_margin (x : Rat) (hx : 0 <= x) :
    0 < (x+46)^2-48*(x+46-2) := by
  have h2 := Rat.mul_nonneg hx hx
  grind

theorem penalty_gap (d : Rat) (hd : 4 <= d) :
    0 <= d*(d-1)-12 := by
  have h := Rat.mul_nonneg (show 0 <= d-4 by grind) (show 0 <= d+3 by grind)
  grind

theorem cut_mono (x y : Rat) (_hx : 0 <= x) (hxy : x <= y) (hy : y <= 1/2) :
    2*x*(1-x) <= 2*y*(1-y) := by
  have h := Rat.mul_nonneg (show 0 <= y-x by grind) (show 0 <= 1-x-y by grind)
  grind

theorem doubling_cut (k : Rat) :
    k*2*2*(2*k-2)+2*k = 8*k*k-6*k := by grind

theorem centered_cube (a x : Rat) :
    (a+x)^3 = a^3+3*a*a*x+3*a*x*x+x^3 := by grind

theorem correction : (1:Rat)/3-2-4/9 = -19/9 := by grind

#print axioms collapsed_cut
#print axioms penalty_step
#print axioms degree_cut_margin
#print axioms many_clusters_margin
#print axioms penalty_gap
#print axioms cut_mono
#print axioms doubling_cut
#print axioms centered_cube
#print axioms correction
end NBTrianglePhase10
