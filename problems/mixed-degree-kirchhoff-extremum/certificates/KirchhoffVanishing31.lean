import Std

/- Scalar certificate accompanying Agent31's vanishing-power phase theorem.
Graph contraction, electrical bounds, convexity, logarithm and asymptotic
bridges are proved in prose, not claimed formalized here. -/

namespace KirchhoffVanishing31

theorem surgery_gain (wA wO d loss gain : Rat)
    (h : wA ≤ wO) (hd : 0 ≤ d)
    (hl : -(d*wA) ≤ loss) (hg : d*wO ≤ gain) :
    0 ≤ loss + gain := by
  have hh : 0 ≤ d*(wO-wA) := Rat.mul_nonneg hd (by grind)
  grind

theorem bilinear_corners (x y v00 v01 v10 v11 M : Rat)
    (hx : 0 ≤ x) (hx1 : x ≤ 1) (hy : 0 ≤ y) (hy1 : y ≤ 1)
    (h00 : v00 ≤ M) (h01 : v01 ≤ M)
    (h10 : v10 ≤ M) (h11 : v11 ≤ M) :
    (1-x)*(1-y)*v00 + (1-x)*y*v01 + x*(1-y)*v10 + x*y*v11 ≤ M := by
  have X : 0 ≤ 1-x := by grind
  have Y : 0 ≤ 1-y := by grind
  have z00 : 0 ≤ (1-x)*(1-y)*(M-v00) := Rat.mul_nonneg (Rat.mul_nonneg X Y) (by grind)
  have z01 : 0 ≤ (1-x)*y*(M-v01) := Rat.mul_nonneg (Rat.mul_nonneg X hy) (by grind)
  have z10 : 0 ≤ x*(1-y)*(M-v10) := Rat.mul_nonneg (Rat.mul_nonneg hx Y) (by grind)
  have z11 : 0 ≤ x*y*(M-v11) := Rat.mul_nonneg (Rat.mul_nonneg hx hy) (by grind)
  grind

theorem split_identity (L a b : Rat) :
    L*(a+b)^2/2 - 2*L*a*b = L*(a-b)^2/2 := by grind

theorem split_max (L a b : Rat) (hL : 0 ≤ L) :
    2*L*a*b ≤ L*(a+b)^2/2 := by
  have hs : 0 ≤ (a-b)*(a-b) := by
    rcases (Rat.le_total (a:=0) (b:=a-b)) with h | h
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ b-a := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have hp := Rat.mul_nonneg hL hs
  have hi := split_identity L a b
  grind

theorem uniform_chord (L x : Rat) :
    L^2/2 - (x^2-L*x+L^2/2) = x*(L-x) := by grind

theorem leading_deficit (H : Rat) :
    2/27 - H*(1-H)^2/2 = (H-1/3)^2*(4/3-H)/2 := by grind

theorem leaf_deficit (H L E : Rat) (hs : H+L+E=1) :
    H*(1-H)^2/2 - H*(L^2+2*L*E)/2 = H*E^2/2 := by grind

theorem polynomial_identity (L C : Rat) :
    L^3/3+C*(1-L)*L^2+(1-L)^2*L/2 =
      (5/6-C)*L^3+(C-1)*L^2+L/2 := by grind

def poly (δ L : Rat) : Rat := -(1/6+δ)*L^3+δ*L^2+L/2

theorem stationary_deficit (δ s x : Rat)
    (hs : (1+6*δ)*s^2-4*δ*s-1=0) :
    poly δ s - poly δ x = (x-s)^2*((1/6+δ)*(x+2*s)-δ) := by
  unfold poly
  have h := congrArg (fun z : Rat => z*(x-s)) hs
  grind

theorem threshold (θ logTwo : Rat) :
    8/81 ≤ 8/81 + 1/27 - (2/27)*θ*logTwo ↔ θ*logTwo ≤ 1/2 := by grind

#print axioms surgery_gain
#print axioms bilinear_corners
#print axioms split_identity
#print axioms split_max
#print axioms uniform_chord
#print axioms leading_deficit
#print axioms leaf_deficit
#print axioms polynomial_identity
#print axioms stationary_deficit
#print axioms threshold
end KirchhoffVanishing31
