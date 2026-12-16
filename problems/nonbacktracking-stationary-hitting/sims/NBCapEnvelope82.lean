import Lean

/- Arithmetic bridge for the exact continuous-phase envelope certificate.
   The combinatorial enumeration and all finite comparisons are in C++.
   These rational lemmas prove its polynomial positivity criterion. -/
namespace NBCapEnvelope82

def q (a b c t : Rat) : Rat := a*t*t+b*t+c

theorem quadratic_pos_interval (a b c l r t : Rat)
    (hlr : l<r) (hlt : l<=t) (htr : t<=r)
    (hL : 0<q a b c l) (hR : 0<q a b c r)
    (hV : 0<a -> 2*a*l < -b -> -b < 2*a*r -> b*b < 4*a*c) :
    0<q a b c t := by
  by_cases he : t=l
  · simpa [he] using hL
  by_cases he' : t=r
  · simpa [he'] using hR
  have hlt' : l<t := by grind
  have htr' : t<r := by grind
  by_cases ha : a<=0
  · have h1 := Rat.mul_pos (show 0<r-t by grind) hL
    have h2 := Rat.mul_pos (show 0<t-l by grind) hR
    have h3 := Rat.mul_nonneg (show 0<= -a by grind) (Rat.mul_nonneg (show 0<=t-l by grind) (show 0<=r-t by grind))
    have h4 := Rat.mul_nonneg (show 0<=r-l by grind) h3
    have hh : 0<(r-l)*q a b c t := by unfold q at *; grind
    exact Rat.lt_of_mul_lt_mul_left (by simpa using hh) (show 0<=r-l by grind)
  · have ha' : 0<a := by grind
    by_cases hleft : -b<=2*a*l
    · have h1 := Rat.mul_nonneg (show 0<=a by grind) (show 0<=t-l by grind)
      have h2 := Rat.mul_nonneg (show 0<=t-l by grind) (show 0<=a*(t+l)+b by grind)
      unfold q at *
      grind
    · by_cases hright : 2*a*r<= -b
      · have h1 := Rat.mul_nonneg (show 0<=a by grind) (show 0<=r-t by grind)
        have h2 := Rat.mul_nonneg (show 0<=r-t by grind) (show 0<= -a*(t+r)-b by grind)
        unfold q at *
        grind
      · have hd := hV ha' (by grind) (by grind)
        have hs : 0<=(2*a*t+b)*(2*a*t+b) := by
          by_cases h : 0<=2*a*t+b
          · exact Rat.mul_nonneg h h
          · have h' := Rat.mul_nonneg (show 0<= -(2*a*t+b) by grind) (show 0<= -(2*a*t+b) by grind)
            grind
        have hh : 0<(4*a)*q a b c t := by unfold q; grind
        exact Rat.lt_of_mul_lt_mul_left (by simpa using hh) (show 0<=4*a by grind)

-- Affine mass x=A+B*u and total T=j+u: the exact cut polynomial.
theorem affine_cut (A B j u L : Rat) :
    2*L*(A+B*u)*(j+u-(A+B*u)) =
      2*L*A*(j-A) + (2*L*(A*(1-B)+B*(j-A)))*u +
      (2*L*B*(1-B))*u*u := by grind

-- The special pattern is the midpoint of two others, and can tie only at
-- a root of their difference polynomial.
theorem midpoint_domination (x y z : Rat) (h : 2*z=x+y) :
    x<z \/ y<z \/ (x=z /\ y=z) := by grind

theorem special_reduce (a b c u : Rat) (h : u*u+156*u-60=0) :
    q a b c u = (b-156*a)*u+(c+60*a) := by unfold q;grind

#print axioms quadratic_pos_interval
#print axioms affine_cut
#print axioms midpoint_domination
#print axioms special_reduce
end NBCapEnvelope82
