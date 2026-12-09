import Lean
open Lean.Grind

/-! Algebraic components of the cubic-subfield determinant obstruction and
rank-seven pencil reduction. This file checks the coefficient identities,
tensor-factor proportionality, and the coordinate square contradiction over
an arbitrary field. The geometric splitting, finite-field point estimates,
and exact C++ census remain in the corresponding mathematical proofs. -/
namespace ClubDetCubic23
variable {F : Type} [Field F]

-- All mixed coefficients of the product of three two-block linear forms.
theorem tripleExpansion (a1 a2 b0 b2 c0 c1 : F) :
    (a1+a2)*(b0+b2)*(c0+c1) =
      (a1*b2*c0 + a2*b0*c1) +
      a1*b0*c0 + a1*b0*c1 + a1*b2*c1 +
      a2*b0*c0 + a2*b2*c0 + a2*b2*c1 := by grind

-- A sum of two nonzero pure three-tensors can vanish only if all three
-- pairs of linear forms are proportional. No division by 2 or 3 occurs.
theorem proportionalTensors {X Y Z : Type} (a0 b0 : X → F)
    (a1 b1 : Y → F) (a2 b2 : Z → F) (x0 : X) (y0 : Y) (z0 : Z)
    (ha0 : a0 x0 ≠ 0) (ha1 : a1 y0 ≠ 0) (ha2 : a2 z0 ≠ 0)
    (h : ∀ x y z, a0 x * a1 y * a2 z + b0 x * b1 y * b2 z = 0) :
    ∃ k0 k1 k2 : F, k0 ≠ 0 ∧ k1 ≠ 0 ∧ k2 ≠ 0 ∧
      (∀ x, b0 x = k0 * a0 x) ∧ (∀ y, b1 y = k1 * a1 y) ∧
      (∀ z, b2 z = k2 * a2 z) ∧ k0*k1*k2 = -1 := by
  have hbase := h x0 y0 z0
  have hb0 : b0 x0 ≠ 0 := by intro hb; grind
  have hb1 : b1 y0 ≠ 0 := by intro hb; grind
  have hb2 : b2 z0 ≠ 0 := by intro hb; grind
  let k0 := b0 x0 / a0 x0
  let k1 := b1 y0 / a1 y0
  let k2 := b2 z0 / a2 z0
  have hk0 : k0 * a0 x0 = b0 x0 := by dsimp [k0]; grind
  have hk1 : k1 * a1 y0 = b1 y0 := by dsimp [k1]; grind
  have hk2 : k2 * a2 z0 = b2 z0 := by dsimp [k2]; grind
  have kn0 : k0 ≠ 0 := by intro hz; grind
  have kn1 : k1 ≠ 0 := by intro hz; grind
  have kn2 : k2 ≠ 0 := by intro hz; grind
  have hkprod : k0*k1*k2 = -1 := by grind
  refine ⟨k0,k1,k2,kn0,kn1,kn2,?_,?_,?_,hkprod⟩
  · intro x
    have hx := h x y0 z0
    grind
  · intro y
    have hy := h x0 y z0
    grind
  · intro z
    have hz := h x0 y0 z
    grind

-- If two independent coordinate functions occur in a fixed output vector,
-- a coordinatewise product of two linear maps cannot be that vector times
-- the square of a nonzero linear functional. This kernel proof works also
-- in characteristic two. 'add' and 'smul' need only their indicated laws.
theorem coordinateSquareImpossible {V : Type}
    (add : V → V → V) (smul : F → V → V)
    (x y ell jx jy : V → F) (a b : F) (ha : a ≠ 0) (hb : b ≠ 0)
    (xadd : ∀ v w, x (add v w) = x v + x w)
    (xsmul : ∀ c v, x (smul c v) = c*x v)
    (ladd : ∀ v w, ell (add v w) = ell v + ell w)
    (lsmul : ∀ c v, ell (smul c v) = c*ell v)
    (h1 : ∀ v, x v * jx v = a * ell v^2)
    (h2 : ∀ v, y v * jy v = b * ell v^2)
    (v : V) (hx : x v = 1) (hy : y v = 0)
    (w : V) (hw : ell w ≠ 0) : False := by
  have hv := h2 v
  have lv : ell v = 0 := by grind
  let u := add w (smul (-x w) v)
  have xu : x u = 0 := by dsimp [u]; rw [xadd,xsmul,hx]; grind
  have hu := h1 u
  have lu : ell u = 0 := by grind
  have hwu : ell u = ell w := by dsimp [u]; rw [ladd,lsmul,lv]; grind
  grind

-- Nonzero rank-one square cannot vanish on a spanning collection of vectors.
theorem diagonalRankOne (c u : F) (hc : c ≠ 0) (h : c*u^2 = 0) : u=0 := by grind

-- Odd degree and cubic tangent: the only nontrivial geometric orbit has size 3.
theorem oddCubicGate (n e d : Nat) (hn : n % 2 = 1)
    (he : 0 < e) (hmax : e ≤ 3) (hprod : n=e*d) : e=1 ∨ e=3 := by
  have h : e=1 ∨ e=2 ∨ e=3 := by omega
  rcases h with h | h | h
  · exact Or.inl h
  · subst e; omega
  · exact Or.inr h

-- For rank seven: expansion of A(uX^i,vX^j) - A(vX^i,uX^j)
-- in terms of the adjacent displacement and Pluecker coordinates of u,v.
def qpair (A : Nat → Nat → F) (i j : Nat)
    (u0 u1 u2 v0 v1 v2 : F) : F :=
  u0*v0*A i j + u0*v1*A i (j+1) + u0*v2*A i (j+2) +
  u1*v0*A (i+1) j + u1*v1*A (i+1) (j+1) + u1*v2*A (i+1) (j+2) +
  u2*v0*A (i+2) j + u2*v1*A (i+2) (j+1) + u2*v2*A (i+2) (j+2)
def disp (A : Nat → Nat → F) (i j : Nat) : F := A i (j+1) - A (i+1) j

theorem pencilIdentity (A : Nat → Nat → F) (i j : Nat)
    (u0 u1 u2 v0 v1 v2 : F) :
    qpair A i j u0 u1 u2 v0 v1 v2 - qpair A i j v0 v1 v2 u0 u1 u2 =
      (u0*v1-u1*v0)*disp A i j +
      (u0*v2-u2*v0)*(disp A i (j+1)+disp A (i+1) j) +
      (u1*v2-u2*v1)*disp A (i+1) (j+1) := by
  simp [qpair, disp, Nat.add_assoc]
  grind

-- A common homogeneous linear factor gives exactly the Pluecker conic.
theorem conicIdentity (l0 l1 a0 a1 b0 b1 : F) :
    let u0 := l0*a0
    let u1 := l0*a1+l1*a0
    let u2 := l1*a1
    let v0 := l0*b0
    let v1 := l0*b1+l1*b0
    let v2 := l1*b1
    (u0*v1-u1*v0)*(u1*v2-u2*v1) = (u0*v2-u2*v0)^2 := by
  dsimp
  grind

-- The degree-2 pencil condition is invariant under scaling u and v.
theorem pluckerScale (c d u0 u1 u2 v0 v1 v2 : F) :
    (c*u0*(d*v1)-c*u1*(d*v0))*(c*u1*(d*v2)-c*u2*(d*v1)) -
      (c*u0*(d*v2)-c*u2*(d*v0))^2 =
    (c*d)^2*((u0*v1-u1*v0)*(u1*v2-u2*v1)-(u0*v2-u2*v0)^2) := by grind

#print axioms tripleExpansion
#print axioms proportionalTensors
#print axioms coordinateSquareImpossible
#print axioms diagonalRankOne
#print axioms oddCubicGate
#print axioms pencilIdentity
#print axioms conicIdentity
#print axioms pluckerScale
end ClubDetCubic23
