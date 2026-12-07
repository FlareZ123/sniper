import Lean
open Lean.Grind

/-! Algebraic checks for the quadratic-head chart and four-pole rigidity.
The manuscript supplies finite-field splitting, geometric lifting, and the
explicit point estimate; these are not asserted as Lean axioms. -/
namespace ClubQuadraticChart2
variable {F : Type} [Field F]

-- The head chart x=uX, y=alpha*uX+u^2 Z; linearity decomposes f(y)
-- into alpha*u*fX+delta*u*aX+u^2*fZ.  The determinant is u^2 times
-- the equation of the rescaled chart.
theorem headChartIdentity (u X Z alpha delta fX aX fZ : F) :
  (u*X)*(alpha+(alpha*u*fX+delta*u*aX+u^2*fZ)) -
    (alpha*u*X+u^2*Z)*(1+u*fX) =
  u^2*(delta*X*aX+u*(X*fZ-Z*fX)-Z) := by grind only

theorem headChartCollision (u X Z alpha delta fX aX fZ : F)
    (hu : u ≠ 0) (hx : X ≠ 0)
    (heq : Z = delta*X*aX+u*(X*fZ-Z*fX)) :
    u*X ≠ 0 ∧
    (u*X)*(alpha+(alpha*u*fX+delta*u*aX+u^2*fZ)) =
      (alpha*u*X+u^2*Z)*(1+u*fX) := by
  have h := headChartIdentity u X Z alpha delta fX aX fZ
  constructor <;> grind

-- The chart's F-independence is a consequence of its two independent
-- head coordinates, not of its first-coordinate pair being independent.
theorem headCoordinateIndependence (c d x y fx fy alpha : F)
    (hhead : c+d*alpha=0 → c=0 ∧ d=0)
    (hh : c*x+d*y=0) (hf : c*x+d*y=0 → c*fx+d*fy=0)
    (hv : c*(1+fx)+d*(alpha+fy)=0) : c=0 ∧ d=0 := by
  apply hhead
  have h := hf hh
  grind only

-- Conjugate trace of delta times a Hermitian diagonal, and its
-- rank-one-defect replacement, in every characteristic.
theorem hermitianDiagonalTrace (delta deltaq b bq : F)
    (hd : deltaq = -delta) (hb : bq=b) :
    delta*b+deltaq*bq=0 := by grind only
theorem rankOneDiagonalTrace (delta deltaq b bq c l lq : F)
    (hd : deltaq = -delta) (hb : b-bq=c*l*lq) :
    delta*b+deltaq*bq=delta*c*l*lq := by grind only
theorem rankOneMixedTrace (bxy byx bxyq byxq c lx lxq ly lyq : F)
    (h1 : bxy-byxq=c*lx*lyq) (h2 : byx-bxyq=c*ly*lxq) :
    (bxy-byx)+(bxyq-byxq)=c*(lx*lyq-ly*lxq) := by grind only
theorem rankOneMixedTraceOnKernel (bxy byx bxyq byxq c lx lxq ly lyq : F)
    (h1 : bxy-byxq=c*lx*lyq) (h2 : byx-bxyq=c*ly*lxq)
    (h3 : lx=0) (h4 : lxq=0) :
    (bxy-byx)+(bxyq-byxq)=0 := by
  rw [rankOneMixedTrace bxy byx bxyq byxq c lx lxq ly lyq h1 h2]
  grind only

-- On the independent-scaling torus, the two mixed bidegrees (2,1)
-- and (1,2) give a unique nonzero scale ratio, and a simple root.
theorem mixedCubicScale (p q : F) (hp : p ≠ 0) (hq : q ≠ 0) :
    ∃ a b : F, a ≠ 0 ∧ b ≠ 0 ∧ a^2*b*p+a*b^2*q=0 := by
  refine ⟨q,-p,hq,?_,?_⟩ <;> grind
theorem mixedCubicScaleUnique (a b p q : F)
    (ha : a ≠ 0) (hb : b ≠ 0) (hp : p ≠ 0)
    (h : a^2*b*p+a*b^2*q=0) : a = -(b*q)/p := by grind
theorem mixedCubicEuler (p q : F) (h : p+q=0) (hp : p ≠ 0) :
    p+p+q ≠ 0 := by grind only
theorem distinctBidegreesCannotCancel (p q c : F)
    (hc : c ≠ 0) (hc1 : c ≠ 1) (h : p+q=0)
    (hh : c^2*p+c*q=0) : p=0 ∧ q=0 := by grind

-- Distinct linear hyperplanes span the ambient space.  This construction
-- works in any F-vector space, using the displayed module identities.
theorem kernelDecomposition {V : Type} (add sub : V → V → V)
    (scale : F → V → V) (phi psi : V → F)
    (hs : ∀ x y, phi (sub x y)=phi x-phi y)
    (hp : ∀ a x, phi (scale a x)=a*phi x)
    (hq : ∀ a x, psi (scale a x)=a*psi x)
    (ha : ∀ x y, add (sub x y) y=x)
    (v : V) (hv : psi v=0) (hn : phi v≠0) :
    ∀ z, ∃ x y, phi x=0 ∧ psi y=0 ∧ z=add x y := by
  intro z
  let y := scale (phi z / phi v) v
  let x := sub z y
  have hpy : phi y = phi z := by dsimp [y]; rw [hp]; grind
  have hqy : psi y = 0 := by dsimp [y]; rw [hq,hv]; grind only
  refine ⟨x,y,?_,hqy,?_⟩
  · dsimp [x]; rw [hs,hpy]; grind only
  · exact (ha z y).symm

-- If a linear map sends two spanning hyperplanes into two fixed
-- coordinate lines, its image is in their sum.  A third coordinate
-- line with a separating test vector then forces zero on that hyperplane.
theorem thirdPoleVanishing {V W : Type} (add : V → V → V)
    (L : V → W → F) (e1 e2 e3 : W → F)
    (D1 D2 D3 : V → Prop)
    (hadd : ∀ x y w, L (add x y) w = L x w+L y w)
    (hspan : ∀ z, ∃ x y, D1 x ∧ D2 y ∧ z=add x y)
    (h1 : ∀ x, D1 x → ∃ a, ∀ w, L x w=a*e1 w)
    (h2 : ∀ x, D2 x → ∃ a, ∀ w, L x w=a*e2 w)
    (h3 : ∀ x, D3 x → ∃ a, ∀ w, L x w=a*e3 w)
    (w0 : W) (h01 : e1 w0=0) (h02 : e2 w0=0) (h03 : e3 w0=1) :
    ∀ z, D3 z → ∀ w, L z w=0 := by
  intro z hz w
  obtain ⟨x,y,hx,hy,hzxy⟩ := hspan z
  obtain ⟨a,ha⟩ := h1 x hx
  obtain ⟨b,hb⟩ := h2 y hy
  obtain ⟨c,hc⟩ := h3 z hz
  have hzero : L z w0=0 := by
    rw [hzxy,hadd,ha,hb,h01,h02]; grind only
  have hc0 := hc w0
  rw [hzero,h03] at hc0
  have hcz : c=0 := by grind only
  rw [hc,hcz]; grind only

-- The four-pole conclusion used in the proof.  The separating vectors
-- are e_i-e_j in the trace-zero coordinate space, where j is the
-- fourth coordinate outside the relevant triple.  No characteristic
-- restriction is required (minus equals plus in characteristic two).
theorem fourPoleVanishing {V W : Type} (add : V → V → V)
    (L : V → W → F) (e1 e2 e3 e4 : W → F)
    (D1 D2 D3 D4 : V → Prop)
    (hadd : ∀ x y w, L (add x y) w = L x w+L y w)
    (hspan12 : ∀ z, ∃ x y, D1 x ∧ D2 y ∧ z=add x y)
    (hspan34 : ∀ z, ∃ x y, D3 x ∧ D4 y ∧ z=add x y)
    (h1 : ∀ x, D1 x → ∃ a, ∀ w, L x w=a*e1 w)
    (h2 : ∀ x, D2 x → ∃ a, ∀ w, L x w=a*e2 w)
    (h3 : ∀ x, D3 x → ∃ a, ∀ w, L x w=a*e3 w)
    (h4 : ∀ x, D4 x → ∃ a, ∀ w, L x w=a*e4 w)
    (w3 w4 : W)
    (h31 : e1 w3=0) (h32 : e2 w3=0) (h33 : e3 w3=1)
    (h41 : e1 w4=0) (h42 : e2 w4=0) (h44 : e4 w4=1) :
    ∀ z w, L z w=0 := by
  have hz3 := thirdPoleVanishing add L e1 e2 e3 D1 D2 D3 hadd hspan12 h1 h2 h3 w3 h31 h32 h33
  have hz4 := thirdPoleVanishing add L e1 e2 e4 D1 D2 D4 hadd hspan12 h1 h2 h4 w4 h41 h42 h44
  intro z w
  obtain ⟨x,y,hx,hy,rfl⟩ := hspan34 z
  rw [hadd,hz3 x hx w,hz4 y hy w]; grind only

-- A nonzero cyclic equivalence class of proportional coordinates would
-- have size at least two; r-2 cannot fit in at most r/2 classes for r>=5.
theorem cyclicCoordinateDimension (r classes size : Nat)
    (hr : 5 ≤ r) (hs : 2 ≤ size) (hcount : r=classes*size)
    (hspan : r-2 ≤ classes) : False := by
  have hle : classes*2 ≤ classes*size := Nat.mul_le_mul_left classes hs
  omega

-- Dividing the rescaled trace equation by u in the Hermitian case
-- preserves the actual equation on the u≠0 locus.
theorem dividedEquation (u p : F) (hu : u≠0) : u*p=0 ↔ p=0 := by grind

#print axioms headChartIdentity
#print axioms headChartCollision
#print axioms headCoordinateIndependence
#print axioms hermitianDiagonalTrace
#print axioms rankOneDiagonalTrace
#print axioms rankOneMixedTrace
#print axioms rankOneMixedTraceOnKernel
#print axioms mixedCubicScale
#print axioms mixedCubicScaleUnique
#print axioms mixedCubicEuler
#print axioms distinctBidegreesCannotCancel
#print axioms kernelDecomposition
#print axioms thirdPoleVanishing
#print axioms fourPoleVanishing
#print axioms cyclicCoordinateDimension
#print axioms dividedEquation
end ClubQuadraticChart2
