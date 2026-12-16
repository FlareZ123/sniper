import Std

namespace OrthogonalComponents127

-- A coordinate array has an oriented light-to-heavy move when exactly one
-- formal coordinate may change and the destination is selected by H.
def agreesOff {I A : Type} (x z : I → A) (i : I) : Prop :=
  ∀ j, j ≠ i → x j = z j

def out {I A : Type} (H : I → (I → A) → (I → A)) (x z : I → A) : Prop :=
  ∃ i, z = H i x ∧ agreesOff x z i

-- Two distinct arrays have at most two common selected destinations.
-- In fact one differing coordinate k already determines the two candidates.
theorem commonOutTargets {I A : Type} (H : I → (I → A) → (I → A))
    (x y z : I → A) (k : I) (hxy : x k ≠ y k)
    (hx : out H x z) (hy : out H y z) :
    z = H k x ∨ z = H k y := by
  classical
  obtain ⟨i, hi, hxi⟩ := hx
  obtain ⟨j, hj, hyj⟩ := hy
  by_cases hik : i = k
  · subst i
    exact Or.inl hi
  by_cases hjk : j = k
  · subst j
    exact Or.inr hj
  exact False.elim (hxy ((hxi k (Ne.symm hik)).trans (hyj k (Ne.symm hjk)).symm))

-- A common target must change at least one endpoint at a differing coordinate.
theorem commonOutNoThree {I A : Type} (H : I → (I → A) → (I → A))
    (x y z1 z2 z3 : I → A) (k : I) (hxy : x k ≠ y k)
    (h1x : out H x z1) (h1y : out H y z1)
    (h2x : out H x z2) (h2y : out H y z2)
    (h3x : out H x z3) (h3y : out H y z3) :
    z1 = z2 ∨ z1 = z3 ∨ z2 = z3 := by
  rcases commonOutTargets H x y z1 k hxy h1x h1y with h1|h1 <;>
  rcases commonOutTargets H x y z2 k hxy h2x h2y with h2|h2 <;>
  rcases commonOutTargets H x y z3 k hxy h3x h3y with h3|h3 <;>
  simp_all

variable {R : Type} [Lean.Grind.CommRing R]

-- The perpendicular-plane point-line incidence equivalence.
theorem perpendicularPlaneIdentity (a b x y z w : R)
    (h : (x-a)^2+(y-b)^2+(z-w)^2=1) :
    (y-b)^2+z^2 = 2*w*z+(1-(x-a)^2-w^2) := by
  grind

-- Orthogonal-block sphere section: if the total displacement is u+v+w,
-- and u is orthogonal to the other two components, its dot product with
-- the total displacement is |u|^2.
theorem fixedBlockPlane (ux uy uz vx vy vz wx wy wz : R)
    (huv : ux*vx+uy*vy+uz*vz=0)
    (huw : ux*wx+uy*wy+uz*wz=0) :
    ux*(ux+vx+wx)+uy*(uy+vy+wy)+uz*(uz+vz+wz)=ux^2+uy^2+uz^2 := by
  grind

-- Squared norm of the remaining components in an orthogonal decomposition.
theorem orthogonalResidual (ux uy uz vx vy vz wx wy wz : R)
    (huv : ux*vx+uy*vy+uz*vz=0)
    (huw : ux*wx+uy*wy+uz*wz=0)
    (hvw : vx*wx+vy*wy+vz*wz=0)
    (h : (ux+vx+wx)^2+(uy+vy+wy)^2+(uz+vz+wz)^2=1) :
    (vx^2+vy^2+vz^2)+(wx^2+wy^2+wz^2)=1-(ux^2+uy^2+uz^2) := by
  grind

-- Binary-norm reduction used for the scalar arithmetic specialization.
theorem binaryNormIdentity (a b x y N : R) (h : a*x^2+b*y^2=N) :
    (a*x)^2+(a*b)*y^2=a*N := by
  grind

-- The midpoint map is injective on the unit edges of a no-four set;
-- this identity supplies the equal-radius part of its geometric proof.
theorem midpointRadius (x y m : R) (h : x+y=2*m) :
    (x-m)^2=(y-m)^2 := by
  grind

-- Row moment arithmetic and exact exponent thresholds (integer form).
theorem rowMoment (L S D R0 : Nat) (hs : L*S≤R0^2) (hd : D≤2*R0^2) :
    L*S+D≤3*R0^2 := by
  have h := Nat.add_le_add hs hd
  omega

theorem exponentChecks :
    3*98=294 ∧ 3*295>4*197 ∧ 2*295<3*197 ∧
    3*393<4*295 ∧ 295-294=1 ∧ 4*11=44 ∧ 3*4*11=11*12 ∧
    3*27+7=4*22 ∧ 3*9<4*7 ∧ 3*(7*9+7)<4*6*9 := by decide

end OrthogonalComponents127

#print axioms OrthogonalComponents127.commonOutTargets
#print axioms OrthogonalComponents127.commonOutNoThree
#print axioms OrthogonalComponents127.perpendicularPlaneIdentity
#print axioms OrthogonalComponents127.fixedBlockPlane
#print axioms OrthogonalComponents127.orthogonalResidual
#print axioms OrthogonalComponents127.binaryNormIdentity
#print axioms OrthogonalComponents127.midpointRadius
#print axioms OrthogonalComponents127.rowMoment
#print axioms OrthogonalComponents127.exponentChecks
