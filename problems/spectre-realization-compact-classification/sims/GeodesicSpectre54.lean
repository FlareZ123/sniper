import Std

/-! Scalar checks for the local length paths through Agent 53's tapered
compact angular fibers. Scaled integer statements, with the compactness,
Banach-space series convergence and length metric argument in prose. -/
namespace GeodesicSpectre54

def AllowedGap (D l r x : Int) : Prop :=
  -3*D <= x ∧ x <= 3*D ∧ (x <= -r ∨ (-l <= x ∧ x <= l) ∨ r <= x)

/-- Increasing the lower gap endpoint and decreasing the pre-max upper
endpoint can only enlarge the allowed scalar fiber, even at collapse. -/
theorem taper_enlarges (D l0 l1 r0 r1 x : Int)
    (h0 : 0 <= l0) (hl : l0 <= l1) (hr : r1 <= r0)
    (hx : AllowedGap D l0 (max l0 r0) x) :
    AllowedGap D l1 (max l1 r1) x := by
  unfold AllowedGap at *
  omega

/-- A point outside the original open gap remains outside every smaller
open gap contained in it. -/
theorem original_gap_allowed (D l r l' r' x : Int)
    (hl : l <= l') (hr : r' <= r) (ho : 0 <= l)
    (hx : AllowedGap D l r x) :
    AllowedGap D l' r' x := by
  unfold AllowedGap at *
  omega

/-- Snapping a magnitude to a gap endpoint moves it by at most the gap width. -/
theorem snap_gap (l r z : Int) (hl : l < z) (hr : z < r) :
    l <= z ∧ z-l <= r-l ∧ r-z <= r-l := by omega

def clamp (l u x : Int) : Int := min u (max l x)

theorem clamp_in_interval (l u x : Int) (h : l <= u) :
    l <= clamp l u x ∧ clamp l u x <= u := by
  unfold clamp
  omega

theorem clamp_fixed (l u x : Int) (hl : l <= x) (hu : x <= u) :
    clamp l u x = x := by
  unfold clamp
  omega

/-- Moving both endpoints and the unprojected point by at most e moves the
clamped point by at most e. Applies to any common denominator. -/
theorem clamp_lipschitz (l u x l' u' x' e : Int)
    (hl : -e <= l'-l ∧ l'-l <= e)
    (hu : -e <= u'-u ∧ u'-u <= e)
    (hx : -e <= x'-x ∧ x'-x <= e) :
    -e <= clamp l' u' x' - clamp l u x ∧
      clamp l' u' x' - clamp l u x <= e := by
  unfold clamp
  omega

#print axioms taper_enlarges
#print axioms original_gap_allowed
#print axioms snap_gap
#print axioms clamp_in_interval
#print axioms clamp_fixed
#print axioms clamp_lipschitz
end GeodesicSpectre54
