import Std
namespace ForestTripleFine22

-- d <= 40 makes every residual > 60, and three residuals do not fit in 242.
theorem residualCapacity (d : Int) (hd : 1 <= d) (hd' : d <= 40) :
    2*(121-d)>121 ∧ 3*(121-d)>242 ∧ (242-d)+(121-d)>242 ∧ d<121-d := by omega

-- P=5, all 121: at least one residual zero; the zero budget allows exactly one.
theorem oneResidualZero (d z : Int) (hd : 1 <= d) (hd' : d <= 40)
    (hz : 1 <= z) (hbudget : z*(121-d) <= 121) : z=1 := by
  have hr : 0 <= 121-d := by omega
  have hz' : z=1 ∨ 2 <= z := by omega
  rcases hz' with h | h
  · exact h
  · have hh := Int.mul_le_mul_of_nonneg_right h hr
    omega

-- With two positive core regions, eps indicates the zero arm attaches to a positive region.
-- At most one zero region can be pendant, and only if eps=0.
theorem all121ZeroRegion (t eps : Int) (ht : 1 <= t)
    (he : eps=0 ∨ eps=1) (hdeg : 2*t-(1-eps)<=t+1)
    (hpar : (1+t+eps)%2=0) : t=1 ∧ eps=0 := by omega

-- P=5 doubled block with included light: every zero-core region is nonpendant.
theorem includedLightZeroRegion (t : Int) (ht : 1 <= t)
    (hdeg : 2*t<=t+2) (hpar : t%2=1) : t=1 := by omega

-- A full suffix plus a positive core vertex leaves less than d for the included light.
theorem includedLightSmall (d w c : Int) (hc : 1 <= c)
    (h : 242-d+w+c=242) : w<d := by omega

-- Merging its zero region restores a balanced core mass and even parity.
theorem mergeMassParity (d w p : Int) (hp : p%2=1) :
    (d-w)+w=d ∧ (p-1)%2=0 := by omega

-- Three balanced regions: if both maximum parents lie in one region, its width <110.
theorem sameRegionWidth (d : Nat) (hd : d <= 15) : d*(d-1)<220 := by
  have h : d*(d-1) <= 15*(15-1) := Nat.mul_le_mul hd (Nat.sub_le_sub_right hd 1)
  omega

#print axioms residualCapacity
#print axioms oneResidualZero
#print axioms all121ZeroRegion
#print axioms includedLightZeroRegion
#print axioms includedLightSmall
#print axioms mergeMassParity
#print axioms sameRegionWidth
end ForestTripleFine22
