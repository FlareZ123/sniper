import Lean

namespace RowCoreOffdiagAssembly

def localResidue (c s k w : Rat) : Rat :=
  w * (c*s - (c+s+1)*k)

theorem local_residue_collapse (c s k w : Rat) :
    w*(c-2*k) + w*((c-k)*(s-1-k)) - w*k*k
      = localResidue c s k w := by
  dsimp [localResidue]
  grind

theorem adjacent_flux_carry (wPrev wNext A k v : Rat)
    (hk : k ≠ 0) (hcarry : wPrev*A = wNext*k*k) :
    wPrev*A*v/(k*k) = wNext*v := by
  grind

theorem local_singleton_carry (w u v : Rat) :
    w*(1-u-v) + w*u + w*v = w := by grind

def residue (c s k x : Rat) : Rat := x/c * (c*s-(c+s+1)*k)
def potential (c k x : Rat) : Rat := -(c-k)*x/c

theorem residue_telescoping (c s k x y : Rat)
    (hc : c ≠ 0) (hc1 : c+1 ≠ 0)
    (hweight : y*(c+1-k)*(c+s+1) = x*(c+1)^2) :
    c*(c+s+1)*(potential (c+1) k y - potential c k x)
      = x*(c*s-(c+s+1)*k) := by
  dsimp [potential]
  grind

theorem top_previous_residue (r s k q n xr xp : Rat)
    (hr : r ≠ 0) (hrm1 : r-1 ≠ 0) (hq0 : q ≠ 0)
    (hq : q = r+s) (hn : n = q+1)
    (hweight : xp*r^2 = q*(r-k)*xr) :
    (r-k)*residue r s k xr - n*k/q*residue (r-1) s k xp
      - n*k*potential (r-1) k xp = s*(r-k)*xr := by
  dsimp [residue, potential]
  grind

theorem top_residue_only (r s k n xr : Rat)
    (hr : r ≠ 0) (hn : n = r+s+1) :
    (r-k)*residue r s k xr - n*k*potential r k xr
      = s*(r-k)*xr := by
  dsimp [residue, potential]
  grind

def phi (c s : Rat) : Rat := s*(2*c+s+1)/(c*(c+s)*(c+1))
def sigma (c s : Rat) : Rat := s*(c-s+1)/((c+s)*(c+s-1))

theorem phi_telescoping_numerator (c s : Rat) :
    s*(2*c+s+1) = (c+s)*(c+s+1)-c*(c+1) := by grind

theorem sigma_telescoping_numerator (c s : Rat) :
    s*(c-s+1) = -(c+1)*s*(c+s-1)+c*s*(c+s+1) := by grind

def alphaGtL (r s b q n : Rat) : Rat :=
  s*(2*r+s+1)*b*(b+s)
  + n*r*q*(r+1)*(b+s)
  - n*b*q*(r+1)*(b+s)
  - n*b*r*q*(r+1)
  + n*b*r*(r+1)*(b+s)

def alphaGtR (r s b q n : Rat) : Rat :=
  n*s*r*q*(r+1)-s*b*r*q*(b+s)

theorem alpha_gt_cross (r s b q n : Rat)
    (hq : q = r+s) (hn : n = q+1) :
    alphaGtL r s b q n = alphaGtR r s b q n := by
  dsimp [alphaGtL, alphaGtR]
  subst q
  subst n
  grind

def alphaLeL (r s b q n : Rat) : Rat :=
  s*(2*r+s+1)*b*(b+s)*(r-1)*(q-1)
  + n*s*(2*r+s-1)*b*(b+s)*(r+1)
  + n*(r-1)*r*q*(q-1)*(r+1)*(b+s)
  - n*b*(b+s)*r*q*(q-1)*(r+1)
  - n*b*(r-1)*r*q*(q-1)*(r+1)
  + n*b*(b+s)*(r-1)*r*q*(r+1)

def alphaLeR (r s b q n : Rat) : Rat :=
  n*s*(r-1)*r*q*(q-1)*(r+1)-s*b*(b+s)*(r-1)*r*q*(q-1)

theorem alpha_le_cross (r s b q n : Rat)
    (hq : q = r+s) (hn : n = q+1) :
    alphaLeL r s b q n = alphaLeR r s b q n := by
  dsimp [alphaLeL, alphaLeR]
  subst q
  subst n
  grind

def gammaGtL (r s b q n : Rat) : Rat :=
  s*(2*r+s+1)*(q-1)*(b+s)*(b+s-1)
  + s*(r-s+1)*(r+1)*(b+s)*(b+s-1)
  - n*r*s*(r+1)*(b+s)*(b+s-1)
  + n*b*s*q*(q-1)*(r+1)

def gammaGtR (r s b q n : Rat) : Rat :=
  s*q*(q-1)*(b+s)*(b+s-1)
  - r*s*(q-1)*(r+1)*(b+s)*(b+s-1)
  + n*b*s*q*(q-1)*(r+1)

theorem gamma_gt_cross (r s b q n : Rat)
    (hq : q = r+s) (hn : n = q+1) :
    gammaGtL r s b q n = gammaGtR r s b q n := by
  dsimp [gammaGtL, gammaGtR]
  subst q
  subst n
  grind

def gammaLeL (r s b q n : Rat) : Rat :=
  s*(2*r+s+1)*(q-1)*(q-2)*(b+s)*(b+s-1)
  + s*(r-s+1)*(q-2)*(r+1)*(b+s)*(b+s-1)
  + n*s*(r-s)*(r+1)*(b+s)*(b+s-1)
  - n*(r-1)*s*q*(r+1)*(b+s)*(b+s-1)
  + n*b*s*q*(q-1)*(q-2)*(r+1)

def gammaLeR (r s b q n : Rat) : Rat :=
  s*q*(q-1)*(q-2)*(b+s)*(b+s-1)
  - r*s*(q-1)*(q-2)*(r+1)*(b+s)*(b+s-1)
  + n*b*s*q*(q-1)*(q-2)*(r+1)

theorem gamma_le_cross (r s b q n : Rat)
    (hq : q = r+s) (hn : n = q+1) :
    gammaLeL r s b q n = gammaLeR r s b q n := by
  dsimp [gammaLeL, gammaLeR]
  subst q
  subst n
  grind

end RowCoreOffdiagAssembly
