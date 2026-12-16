import Lean
open Lean.Grind

/-! Independent algebraic core for rectangular rank-one avoidance and the
length-six distance-three classification. The companion manuscript proves the
finite-field geometry, rank/coset reductions, cubic argument and counts. -/
namespace ClubRadiusAgent50
variable {F : Type} [Field F]

-- A rank-one matrix has this consecutive displacement identity, without division.
theorem displacementIdentity (a b c x y z : F) :
    a*(b*z-c*y)-b*((b*y-c*x)+(a*z-b*y))+c*(a*y-b*x)=0 := by
  grind

-- The prescribed 2x3 displacement [[1,0,1],[1,0,0]] cannot occur at rank one.
theorem rectangularHankel (a b c x y z w : F)
    (h00 : a*y-b*x=1) (h01 : a*z-b*y=0) (h02 : a*w-b*z=1)
    (h10 : b*y-c*x=1) (h11 : b*z-c*y=0) (h12 : b*w-c*z=0) : False := by
  have h1 := displacementIdentity a b c x y z
  have h2 := displacementIdentity a b c y z w
  rw [h11,h10,h01,h00] at h1
  rw [h12,h11,h02,h01] at h2
  have hb : b=0 := by grind
  have hc : c=0 := by grind
  grind

-- A 2x2 Hankel displacement can be lifted by an explicit rank-one matrix
-- whenever its linear consistency equation has a nonsingular coefficient pair.
theorem squareHankelLift (a b c d00 d01 d10 d11 : F)
    (hdet : a*c-b*b ≠ 0)
    (hcons : a*d11-b*(d10+d01)+c*d00=0) :
    ∃ x y z : F, a*y-b*x=d00 ∧ a*z-b*y=d01 ∧
      b*y-c*x=d10 ∧ b*z-c*y=d11 := by
  let k := (a*c-b*b)⁻¹
  have hk : (a*c-b*b)*k=1 := Field.mul_inv_cancel hdet
  let x := k*(b*d00-a*d10)
  let y := k*(c*d00-b*d10)
  let z := k*(c*d01-b*d11)
  have hy : y=k*(b*d01-a*d11) := by dsimp [y]; grind
  refine ⟨x,y,z,?_,?_,?_,?_⟩
  · dsimp [x,y]; grind
  · rw [hy]; dsimp [z]; grind
  · dsimp [x,y]; grind
  · rw [hy]; dsimp [z]; grind

-- The elementary rectangular degree-two obstruction, in the quadratic field
-- (alpha outside the base field is encoded by independence of 1 and alpha).
theorem quadraticDisplacement (a b c alpha u v d : F)
    (hD : (b-a*alpha)*u=0)
    (hE : (b-a*alpha)*v=d) (hC : c*u-a*v=d)
    (hd : d≠0) : b-a*alpha = -a := by
  have hm : b-a*alpha ≠ 0 := by grind
  have hv : v ≠ 0 := by grind
  have hu : u=0 := by grind
  grind

-- This is the two-by-two rank-one determinant condition in the census-free
-- rectangular proof: each prescribed k forces exactly one l.
theorem rectangularUniqueDiagonal (p u v s k l : F) (hp : p≠0) :
    p*(s-l)-(u-k)*(v-k)=0 ↔ l=s-(u-k)*(v-k)/p := by
  constructor <;> intro h <;> grind

-- For rank-one matrices, the antisymmetrization on coordinates 2,3 is a
-- nonzero bivector. Vanishing other two coordinates forces both first entries
-- to vanish; valid also in characteristic two.
theorem alternatingPlane (a b c x y z : F)
    (h01 : a*y-b*x=0) (h02 : a*z-c*x=0)
    (h12 : b*z-c*y≠0) : a=0 ∧ x=0 := by
  have ha : a*(b*z-c*y)=0 := by grind
  have hx : x*(b*z-c*y)=0 := by grind
  grind

-- Direct quadratic-locus proof: two independent coordinate forms have
-- determinant relation only if their images agree up to a common scalar.
-- The polynomial identity is represented by its five nontrivial coefficients
-- after choosing those two forms as the first two coordinate functions.
theorem proportionalForms (a b c d e f : F)
    (hxx : d=0) (hyy : b=0) (hxy : e-a=0)
    (hxz : f=0) (hyz : c=0) :
    (a,b,c)=(a,0,0) ∧ (d,e,f)=(0,a,0) := by
  have he : e=a := by grind
  subst d; subst b; subst e; subst f; subst c
  exact ⟨rfl,rfl⟩

-- Norm equality in the homometry lemma gives precisely the two branches
-- x'=x or x'=conjugate(x), after substituting w and its inverse.
theorem homometryNormFactor (x X w v : F) (hw : w*v=1) :
    w*((1-w*(1-x))*(1-v*(1-X))-x*X) =
      -(w-1)*((1-x)*w-(1-X)) := by
  grind

theorem homometryNormBranches (x X w v : F) (hw : w*v=1)
    (hn : (1-w*(1-x))*(1-v*(1-X))=x*X) :
    1-w*(1-x)=x ∨ 1-w*(1-x)=X := by
  have hf := homometryNormFactor x X w v hw
  rw [hn] at hf
  have hp : (w-1)*((1-x)*w-(1-X))=0 := by grind
  grind

-- The three exterior coordinates of two F-coordinate triples are the
-- coefficients of their determinant in E^2. The formula is characteristic-free.
theorem scatteredDeterminant (a b c d e f u v : F) :
    (a+c*u)*(e+f*v)-(b+c*v)*(d+f*u)=
      (a*e-b*d)+(c*e-b*f)*u+(a*f-c*d)*v := by
  grind

-- Norm of -(t^q-t)/(t^(q^2)-t) is one: the three differences cycle.
theorem cyclicDifferenceNorm (a b c : F)
    (hab : a≠b) (hbc : b≠c) (hca : c≠a) :
    (-(b-a)/(c-a))*(-(c-b)/(a-b))*(-(a-c)/(b-c))=1 := by
  have h1 : c-a≠0 := by grind
  have h2 : a-b≠0 := by grind
  have h3 : b-c≠0 := by grind
  grind

-- The total number of nonzero vectors in q^2 one-dimensional kernels is
-- strictly smaller than the nonzero vectors of F^3 (full-product coverage).
theorem kernelUnionBound (q : Nat) (hq : 2≤q) :
    q^2*(q-1)<q^3-1 := by
  have h : q^2*(q-1)+q^2=q^3 := by
    have hq1 : q-1+1=q := by omega
    calc
      _ = q^2*((q-1)+1) := by grind
      _ = q^3 := by rw [hq1]; grind
  have hq2 : 2≤q^2 := by
    calc
      2 ≤ q := hq
      _ ≤ q^2 := by rw [Nat.pow_succ, Nat.pow_one]; exact Nat.le_mul_of_pos_right _ (by omega)
  omega

-- Exact enumeration arithmetic; first two identities are the cancellation
-- in the missing-E-line double count and the degree-six Mobius orbit count.
theorem countNormUnequal (q : Int) :
    q^6-(1+(q-1)*(q^2+q+1)^2)=(q^3-1)*(q^3-q^2-q) := by grind

theorem countPowerType (q : Int) :
    q^6-q^3-q^2+q=(q^3-q)*(q^3+q-1) := by grind

theorem countRadiusFive (q I : Int) :
    q^3*(q-1)-q*(q-1)-(q^3+q-1-I)+1=q^4-2*q^3-q^2+2+I := by grind

#print axioms displacementIdentity
#print axioms rectangularHankel
#print axioms squareHankelLift
#print axioms quadraticDisplacement
#print axioms rectangularUniqueDiagonal
#print axioms alternatingPlane
#print axioms proportionalForms
#print axioms homometryNormFactor
#print axioms homometryNormBranches
#print axioms scatteredDeterminant
#print axioms cyclicDifferenceNorm
#print axioms kernelUnionBound
#print axioms countNormUnequal
#print axioms countPowerType
#print axioms countRadiusFive
end ClubRadiusAgent50
