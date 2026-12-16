import Std
namespace TangentialCrossing77

-- The shifted-contact denominator is independent of the signed radii.
theorem crossing_offsets (p x r a b ell : Rat)
    (h : ell = a+b) (ha : r = p-a) :
    r+(x-b)=p+x-ell := by grind

-- For u <= gamma the lower bound is the following trigonometric identity,
-- after substituting sin(eps), cos(eps), and tan(gamma/2).
theorem shortest_side_identity (A B S T C E U : Rat)
    (hb : B*B+T*T=1) (hc : C=A*B-S*T)
    (he : E=S*B+A*T) (hu : U*(1+B)=T) :
    (A+C-E*U)*(1+B) = 2*C*(1+B)+S*T := by
  have h1 : E*U*(1+B)=E*T := by
    calc
      E*U*(1+B)=E*(U*(1+B)) := by grind
      _ = E*T := by rw [hu]
  grind

-- If cos(eps) >= 1/4, the two lower bounds suffice without estimates
-- on beta or gamma. This is the exact numerical threshold used in the theorem.
theorem shortest_side_product (C y f g : Rat)
    (hc : 1/4<=C) (hy : 0<=y)
    (hf : 2*C+y/2<=f) (hg : 2*C+y/2<=g) :
    0<f ∧ 0<g ∧ y<=f*g := by
  have hs : 0<1/2+y/2 := by grind
  have hf' : 1/2+y/2<=f := by grind
  have hg' : 1/2+y/2<=g := by grind
  have h1 := Rat.mul_nonneg (show 0<=f-(1/2+y/2) by grind) (show 0<=g by grind)
  have h2 := Rat.mul_nonneg (show 0<=1/2+y/2 by grind) (show 0<=g-(1/2+y/2) by grind)
  have hsq : 0<=(1-y)*(1-y) := by
    by_cases h : y<=1
    · exact Rat.mul_nonneg (by grind) (by grind)
    · have h3 := Rat.mul_nonneg (show 0<=y-1 by grind) (show 0<=y-1 by grind)
      grind
  have h3 := Rat.mul_nonneg hsq (show 0<=(1/4 : Rat) by grind)
  grind

-- Independent of the actual positive radii, a nonnegative product forces
-- positivity if the sum of the two factors is positive.
theorem positive_factors (f g h2 : Rat)
    (hs : 0<f+g) (hh : 0<h2) (hp : h2<=f*g) : 0<f ∧ 0<g := by
  by_cases hf : 0<f
  · by_cases hg : 0<g
    · exact ⟨hf,hg⟩
    · have h1 := Rat.mul_nonneg (show 0<=f by grind) (show 0<= -g by grind)
      grind
  · have hg : 0<g := by grind
    have h1 := Rat.mul_nonneg (show 0<= -f by grind) (show 0<=g by grind)
    grind

#print axioms crossing_offsets
#print axioms shortest_side_identity
#print axioms shortest_side_product
#print axioms positive_factors
end TangentialCrossing77
