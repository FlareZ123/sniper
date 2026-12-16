import Std
namespace BlockProfile29

-- The exact correction for a hub with cut fraction b and squared
-- fractions q in its other blocks is half the simplex impurity.
theorem hubIdentity (b q : Rat) :
    b-(b*b+q)/2 = (1-((1-b)*(1-b)+q))/2 := by grind

-- A local shift of a hub's mass between two possible destinations.
theorem squareMerge (x y : Rat) (hx : 0 <= x) (hy : 0 <= y) :
    x*x+y*y <= (x+y)*(x+y) := by
  have h : 0 <= x*y := Rat.mul_nonneg hx hy
  grind

theorem squareMergeStrict (x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    x*x+y*y < (x+y)*(x+y) := by
  have h : 0 < x*y := Rat.mul_pos hx hy
  grind

-- For even degree, L+2R is the residual total missing-edge capacity.
theorem residualIdentity (ell L R h : Rat) :
    L*(ell/2-1/4)+R/2+h/4 =
      (ell/2-1/4)*(L+2*R)+(1-ell)*R+h/4 := by grind

theorem residualNonnegative (ell L R h p : Rat)
    (hl : 1/2 < ell) (hu : ell < 1)
    (hc : 0 <= L+2*R) (hr : 0 <= R) (hh : 0 <= h) (hp : 0 <= p) :
    0 <= L*(ell/2-1/4)+R/2+h/4+p := by
  have h1 : 0 <= (ell/2-1/4)*(L+2*R) := Rat.mul_nonneg (by grind) hc
  have h2 : 0 <= (1-ell)*R := Rat.mul_nonneg (by grind) hr
  have h3 := residualIdentity ell L R h
  grind

theorem residualRigidity (ell L R h p : Rat)
    (hl : 1/2 < ell) (hu : ell < 1)
    (hc : 0 <= L+2*R) (hr : 0 <= R) (hh : 0 <= h) (hp : 0 <= p)
    (hn : L*(ell/2-1/4)+R/2+h/4+p <= 0) :
    L = 0 ∧ R = 0 ∧ h = 0 ∧ p = 0 := by
  have h1 : 0 <= (ell/2-1/4)*(L+2*R) := Rat.mul_nonneg (by grind) hc
  have h2 : 0 <= (1-ell)*R := Rat.mul_nonneg (by grind) hr
  have h3 := residualIdentity ell L R h
  have h4 : R = 0 := by
    by_cases hR : R = 0
    · exact hR
    · have hpos : 0 < (1-ell)*R := Rat.mul_pos (by grind) (by grind)
      grind
  have h5 : L = 0 := by
    by_cases hL : L = 0
    · exact hL
    · have hpos : 0 < (ell/2-1/4)*(L+2*R) := Rat.mul_pos (by grind) (by grind)
      grind
  grind

theorem evenSign (p e : Rat) (hp : p <= 1) (he : 0 <= e) :
    0 <= e*(1-p)/8 := by
  have h : 0 <= e*(1-p) := Rat.mul_nonneg he (by grind)
  grind

theorem smallCutStrict (k e : Rat) (hk : 0 < k) (he : 0 <= e) :
    0 < k*(1+e)/2 := by
  have h : 0 < k*(1+e) := Rat.mul_pos hk (by grind)
  grind

theorem logBounds : (1/2 : Rat) < 842/1215 ∧ 23581/34020 < 1 := by decide +kernel

#print axioms hubIdentity
#print axioms squareMerge
#print axioms squareMergeStrict
#print axioms residualIdentity
#print axioms residualNonnegative
#print axioms residualRigidity
#print axioms evenSign
#print axioms smallCutStrict
#print axioms logBounds
end BlockProfile29
