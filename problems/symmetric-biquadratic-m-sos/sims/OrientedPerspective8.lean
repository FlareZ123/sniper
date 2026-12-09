import StructuredBiquadratic8
open Lean.Grind Std
namespace OrientedPerspective8
open StructuredBiquadratic8
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Concavity of the perspective of p -> sqrt(t^2+t*p): the
-- combined group value dominates the sum of separate group values.
theorem perspective_merge (t x y u v a b c : R)
    (ht : 0<=t) (hx : 0<=x) (hy : 0<=y) (hu : 0<=u) (hv : 0<=v)
    (ha : 0<=a) (hb : 0<=b) (hc : 0<=c)
    (hA : a*a=t*t*x*x+t*x*u) (hB : b*b=t*t*y*y+t*y*v)
    (hC : c*c=t*t*(x+y)*(x+y)+t*(x+y)*(u+v)) : a+b<=c := by
  let d := 2*t*t*x*y+t*(x*v+y*u)
  have hxy := OrderedRing.mul_nonneg hx hy
  have hxv := OrderedRing.mul_nonneg hx hv
  have hyu := OrderedRing.mul_nonneg hy hu
  have ht2 := sq_nonneg t
  have hp := OrderedRing.mul_nonneg ht2 hxy
  have hq := OrderedRing.mul_nonneg ht (by grind : 0<=x*v+y*u)
  have hd : 0<=d := by dsimp [d]; grind
  have he : d*d-4*a*a*b*b=t*t*(x*v-y*u)*(x*v-y*u) := by dsimp [d]; grind
  have hs := OrderedRing.mul_nonneg ht2 (sq_nonneg (x*v-y*u))
  have hab := OrderedRing.mul_nonneg ha hb
  have hle : (2*a*b)*(2*a*b)<=d*d := by grind
  have hle2 := (sq_le_sq_iff (2*a*b) d (by grind) hd).mp hle
  have hsum : (a+b)*(a+b)<=c*c := by dsimp [d] at hle2; grind
  exact (sq_le_sq_iff (a+b) c (by grind) hc).mp hsum

theorem hellinger_pair (a b t x y : R)
    (ha : x*x=a+t) (hb : y*y=b+t) :
    2*x*y=a+b+2*t-(x-y)*(x-y) := by grind

theorem asymmetry_pair (a b t x y : R)
    (ha : a<=1) (hb : b<=1) (ht : 0<=t) (hx : 0<=x) (hy : 0<=y)
    (hA : x*x=a+t) (hB : y*y=b+t) :
    (a-b)*(a-b)<=4*(1+t)*(x-y)*(x-y) := by
  have hs := sq_nonneg (x-y)
  have hxy : 2*x*y<=x*x+y*y := by grind
  have hbound : (x+y)*(x+y)<=4*(1+t) := by grind
  have hdiff : 0<=4*(1+t)-(x+y)*(x+y) := by grind
  have hp := OrderedRing.mul_nonneg hdiff hs
  have he : (a-b)*(a-b)=(x+y)*(x+y)*((x-y)*(x-y)) := by grind
  grind
#print axioms perspective_merge
#print axioms hellinger_pair
#print axioms asymmetry_pair
end OrientedPerspective8
