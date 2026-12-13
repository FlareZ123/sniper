import Std

namespace SchneiderRatio61

def vnum (a A c u b : Rat) : Rat :=
  480*A - 18225*a*a + 5670*a*u + 5340*a + 121500*b +
  121*c*c - 462*c*u + 68*c - 816*u + 160

def ell (a A c u : Rat) : Rat :=
  -6*A - 6*a + 121*c*c - 462*c*u + 68*c + 441*u*u - 132*u - 2

def em (a A c b : Rat) : Rat :=
  -600*A + 18225*a*a - 2970*a*c - 6360*a - 121500*b + 121*c*c + 416*c - 200

def xcoord (a c : Rat) : Rat := 135*a - 11*c

def ycoord (a c u : Rat) : Rat := -135*a - 11*c + 42*u

def delta (r : Rat) : Rat := 20*r*r - 21*r + 5

def residual (a b r x y : Rat) : Rat :=
  (115200*r-51840)*a + 1871100*delta r*b + (1540-1232*r)*x*x +
  (3157-1540*r)*x*y + 1540*y*y + (26192*r-17700)*x + (29920*r-20856)*y

/-- The leading fourth-frequency identity and the sixth-frequency
identity imply a linear equation in the new coordinates a and b. -/
theorem ratio_identity (a A c u b r : Rat) :
  residual a b r (xcoord a c) (ycoord a c u) =
    1232*(5*ell a A c u-r*em a A c b) +
      (1540*r-77)*(24300*r*b-vnum a A c u b) := by
  unfold residual delta xcoord ycoord ell em vnum
  grind

theorem ratio_constraint (a A c u b r : Rat)
    (hv : 24300*r*b = vnum a A c u b)
    (hm : 5*ell a A c u = r*em a A c b) :
    residual a b r (xcoord a c) (ycoord a c u) = 0 := by
  rw [ratio_identity, hv, hm]
  grind

/-- The two elimination coefficients cannot vanish together. This
ensures that every exceptional ratio admits the other linear elimination. -/
theorem no_simultaneous_degeneracy (r : Rat) :
    delta r = 0 → 115200*r-51840 ≠ 0 := by
  intro h hz
  have hr : r = 9/20 := by grind
  rw [hr] at h
  have hn : delta (9/20) ≠ 0 := by grind [delta]
  exact hn h

end SchneiderRatio61
#print axioms SchneiderRatio61.ratio_identity
#print axioms SchneiderRatio61.ratio_constraint
#print axioms SchneiderRatio61.no_simultaneous_degeneracy
