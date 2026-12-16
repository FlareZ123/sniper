import Lean
namespace AwanStabilization46

-- A threshold gap has a point in the eventual envelope, even if both
-- adjacent intervals themselves are empty at the queried height.
theorem gap_in_envelope (a0 ai u iEnd nextStart zEnd : Int)
    (ha : a0 < nextStart) (hu : iEnd < zEnd)
    (henv : a0 <= zEnd) (hgap : iEnd + 1 < nextStart) :
    a0 <= max a0 (iEnd+1) ∧ max a0 (iEnd+1) <= zEnd ∧
    iEnd < max a0 (iEnd+1) ∧ max a0 (iEnd+1) < nextStart := by omega

theorem first_join_bounds (l H p y d e r theta : Int)
    (hd : d=l-p) (he : e=H-y) (hr : 1<=r) (he1 : 1<=e)
    (ht : theta=H-p+r) (ht1 : 1<=theta) :
    l+e-2 <= d+H+e+r-3 ∧ d+H-2 <= d+H+e+r-3 := by omega

theorem boundA (N l H p y d e r t : Int)
    (hd : d=l-p) (he : e=H-y) (hN : N=l*H-p*y) :
    N-2-(l+e+r-3+t*(H-p)) =
    (p-1)*(e+t-2)+(H-1)*(d-t)+(p-1-r) := by
  rw [hN,hd,he]
  grind

theorem boundB (N l H p y d e r t : Int)
    (hd : d=l-p) (he : e=H-y) (hN : N=l*H-p*y) :
    N-2-(d+H+r-3+t*(H-p)) =
    (H-1)*(d-t-1)+(p-1)*t+p*(e-1)+(p-r) := by
  rw [hN,hd,he]
  grind

theorem resultant_factor (m h l H p y d F r S : Int)
    (hS : S=H*F-d*y)
    (hm : 2*m=l*H*(2*h+4-l-H)-p*y*(2*h+4-2*l-2*H+p+y)+2*r*S) :
    2*m*d*d-l*H*(2*h+4-l-H)*d*d+
      p*H*F*((2*h+4-2*l-2*H+p)*d+H*F) =
    S*(p*((2*h+4-2*l-2*H+p)*d+H*F+d*y)+2*r*d*d) := by
  have hh : 2*m*d*d=(l*H*(2*h+4-l-H)-p*y*(2*h+4-2*l-2*H+p+y)+2*r*S)*d*d := by rw [hm]
  rw [hh,hS]
  grind

theorem leading_coef (l p d F : Int) :
    -l*d*d+p*F*(2*d-F)=-(l-p)*d*d-p*(F-d)*(F-d) := by grind

def P (x : Int) := (x+1)*(x+2)*(x+3)

theorem clipped_difference (C X e : Int) :
    P C-P (C-e)-P X+P (X-e)=3*e*(C-X)*(C+X-e+4) := by
  simp [P]
  grind

theorem zero_overlap_not_two_axes (h l H p d e theta kappa r rLast s Hlast : Int)
    (hl : l=p+d) (hL : l<=h) (hR : Hlast+e<=h)
    (ht : theta=H-p+r) (hk : kappa>=theta)
    (hfirst : h<H+r) (hlast : h<Hlast+rLast)
    (hr : rLast<=s) (hs : s=d+e-kappa) : False := by omega

#print axioms gap_in_envelope
#print axioms first_join_bounds
#print axioms boundA
#print axioms boundB
#print axioms resultant_factor
#print axioms leading_coef
#print axioms clipped_difference
#print axioms zero_overlap_not_two_axes
end AwanStabilization46
