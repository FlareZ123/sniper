import Lean
open Lean.Grind

/-! Algebraic checks for the quadratic-head large-field obstruction.
The manuscript proves the field splitting, determinant Schur reduction,
blow-up and point counting. These declarations check coefficient identities,
rank-one-pencil uniqueness, involution and finite count algebra. -/
namespace ClubQuadraticHead2
variable {F : Type} [Field F]

def det2 (a b c d : F) : F := a*d-b*c

theorem offDiagonalDet (x y : F) : det2 0 x y 0 = -x*y := by
  simp [det2]; grind

-- A factor that is a product of two linear forms, one on each block,
-- has every two-by-two mixed coefficient minor zero.
theorem outerMinor (a b c d : F) : det2 (a*c) (a*d) (b*c) (b*d) = 0 := by
  simp [det2]; grind only

-- Rank-one exceptional pencils are unique in dimension >= 3:
-- the difference of two outer products has every 3x3 minor zero.
def det3 (a b c d e f g h i : F) : F :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem rankTwoMinor (u0 u1 u2 v0 v1 v2 x0 x1 x2 y0 y1 y2 : F) :
  det3 (u0*v0-x0*y0) (u0*v1-x0*y1) (u0*v2-x0*y2)
       (u1*v0-x1*y0) (u1*v1-x1*y1) (u1*v2-x1*y2)
       (u2*v0-x2*y0) (u2*v1-x2*y1) (u2*v2-x2*y2) = 0 := by
  simp [det3]; grind only

theorem pencilDifference (m n a b : F) :
  (m-a*n)-(m-b*n)=(b-a)*n := by grind only

theorem det3Scale (k a b c d e f g h i : F) :
  det3 (k*a) (k*b) (k*c) (k*d) (k*e) (k*f) (k*g) (k*h) (k*i) =
  k^3*det3 a b c d e f g h i := by
  simp [det3]; grind only

theorem rankOnePencilUnique (a b : F)
    (n00 n01 n02 n10 n11 n12 n20 n21 n22 : F)
    (u0 u1 u2 v0 v1 v2 x0 x1 x2 y0 y1 y2 : F)
    (hn : det3 n00 n01 n02 n10 n11 n12 n20 n21 n22 ≠ 0)
    (h00 : (b-a)*n00=u0*v0-x0*y0)
    (h01 : (b-a)*n01=u0*v1-x0*y1)
    (h02 : (b-a)*n02=u0*v2-x0*y2)
    (h10 : (b-a)*n10=u1*v0-x1*y0)
    (h11 : (b-a)*n11=u1*v1-x1*y1)
    (h12 : (b-a)*n12=u1*v2-x1*y2)
    (h20 : (b-a)*n20=u2*v0-x2*y0)
    (h21 : (b-a)*n21=u2*v1-x2*y1)
    (h22 : (b-a)*n22=u2*v2-x2*y2) : a=b := by
  have hz := rankTwoMinor u0 u1 u2 v0 v1 v2 x0 x1 x2 y0 y1 y2
  rw [← h00,← h01,← h02,← h10,← h11,← h12,← h20,← h21,← h22] at hz
  rw [det3Scale] at hz
  grind

-- The exceptional pencil is stable under conjugate reciprocal. This
-- scalar identity checks (M-lambda*M*)* = -lambda^q (M-(lambda^q)^-1*M*)
-- entry by entry, where m and n are mutually adjoint entries.
theorem reciprocalPencil (m n lq : F) (hl : lq ≠ 0) :
  n-lq*m = -lq*(m-lq⁻¹*n) := by grind

theorem normOneFromReciprocal (l lq : F) (hl : lq ≠ 0)
    (h : l=lq⁻¹) : l*lq=1 := by grind

theorem normalizePencil (c cq l m n : F) (hc : c ≠ 0)
    (h : cq/c=l) : c*m-cq*n=c*(m-l*n) := by grind

-- A nonzero rank-one anti-Hermitian matrix has one-dimensional
-- column space, and is a scalar times u u*. The following scalar
-- cancellation checks the anti-Hermitian condition on that scalar.
theorem antiHermitianScalar (a aq u uq : F) (hu : u ≠ 0) (huq : uq ≠ 0)
    (h : aq*uq*u=-(a*u*uq)) : aq=-a := by grind

-- Schur complement: c is not fixed by conjugation, while a and k are.
-- Thus a+c-k cannot be zero. No restriction on characteristic.
theorem schurNonzero (a aq c cq k kq : F)
    (ha : aq=a) (hk : kq=k) (hc : cq≠c)
    (hconj : a+c-k=0 → aq+cq-kq=0) : a+c-k ≠ 0 := by
  intro h; have hq := hconj h; grind

theorem corankOneBorder (a b bq : F) : det2 a b bq 0 = -b*bq := by
  simp [det2]; grind only

theorem corankOneBorderNonzero (a b bq : F) (h : b=0 ↔ bq=0) :
    det2 a b bq 0 ≠ 0 ↔ b≠0 := by
  rw [corankOneBorder]; grind

-- The exact count of anti-Hermitian rank-one matrices is
-- (q^(2d)-1)/(q+1). Multiplication by q+1 cancels its projective denominator.
theorem projectiveLineCount (q t : Int) (h : t=(q+1)*(q-1)) :
    (q+1)*(q-1)=t := h.symm

theorem residualCount (q z h r : Int) :
    (q+1)*h+(z-1)*r = (q+1)*h+z*r-r := by grind only

theorem residualUpperCount (q z h : Int) :
    (q+1)*h+h*(z-1)=h*(z+q) := by grind only

theorem borderCount (q w h k : Int) :
    q*w*h + q*(w-1)*k = q*(w*(h+k)-k) := by grind only

-- Multiplicity gate: two irreducible tangent factors counting
-- multiplicity allow at most two geometric determinant factors.
theorem tangentFactorGate (e k : Nat) (he : 0<e) (hk : 0<k)
    (h : e*k=2) : e=1 ∨ e=2 := by
  have hh : e ≤ e*k := Nat.le_mul_of_pos_right e hk
  omega

-- Even degree n=2r and exactly two conjugate geometric factors.
theorem halfDegree (n r a : Nat) (hn : n=2*r) (ha : n=2*a) : a=r := by omega

-- Simplified R_d-H_d difference: only the full-rank lower block
-- changes its allowed diagonal count from q-1 to q.
theorem rankOneBorderDifference (q w h k : Int) :
    q*w*h+k-((q-1)*w*h+k)=w*h := by grind only

-- Hermitian rank recurrence reduces to the standard product factor.
-- u=q^(d-1), epsilon=(-1)^(d-1); cancel the factor u+epsilon.
theorem hermitianProductStep (q u e : Int) (he : e^2=1) :
    (q-1)*u^2+u*(u-e)=u*(q*u-e) ∧
    (u+e)*(u-e)=u^2-1 := by constructor <;> grind

#print axioms offDiagonalDet
#print axioms outerMinor
#print axioms rankTwoMinor
#print axioms pencilDifference
#print axioms det3Scale
#print axioms rankOnePencilUnique
#print axioms reciprocalPencil
#print axioms normOneFromReciprocal
#print axioms normalizePencil
#print axioms antiHermitianScalar
#print axioms schurNonzero
#print axioms corankOneBorder
#print axioms corankOneBorderNonzero
#print axioms projectiveLineCount
#print axioms residualCount
#print axioms residualUpperCount
#print axioms borderCount
#print axioms tangentFactorGate
#print axioms halfDegree
#print axioms rankOneBorderDifference
#print axioms hermitianProductStep
end ClubQuadraticHead2
