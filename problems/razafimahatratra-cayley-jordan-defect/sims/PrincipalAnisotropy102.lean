import Std

/-! Core algebra of the principal-series exclusion in Agent 102's exact
rank-defect theorem.  The field is the character cyclotomic field, not C.
The Gauss-sum and cyclotomic descent arguments supply the explicit non-square
and ratio hypotheses in the analytic proof.  We use Lean's core Field class,
so the result is universally quantified over a field, rather than a test over
rational or floating-point numbers. -/
namespace Principal102
open Lean.Grind

variable {K : Type} [Lean.Grind.Field K]

def form (A C : K) (v w : K × K) : K :=
  A * v.1 * w.1 - C * v.2 * w.2

-- The exact equality q*A = C*L^2 is the Jacobi/Gauss sum square-class identity.
theorem diagonal_form_anisotropic (q A C L : K)
    (hA : A ≠ 0) (hC : C ≠ 0)
    (hratio : q*A = C*L*L) (hns : ∀ t : K, t*t ≠ q)
    (v : K × K) (hv : form A C v v = 0) : v = (0,0) := by
  rcases v with ⟨x,y⟩
  simp only [form] at hv
  have heq : A*x*x = C*y*y := by grind
  by_cases hy : y = 0
  · have hx : x = 0 := by grind
    simp [hx,hy]
  · have heq' : q*y*y = L*x*(L*x) := by
      have h : q*(A*x*x) = C*(L*x*(L*x)) := by grind
      rw [heq] at h
      grind
    have hinv := Lean.Grind.Field.mul_inv_cancel hy
    have hroot : (L*x*y⁻¹)*(L*x*y⁻¹) = q := by grind
    exact False.elim (hns _ hroot)

-- A self-adjoint operator for an anisotropic bilinear form cannot have a
-- nonzero vector in its image intersect kernel.  This formulation does not
-- assume the operator is diagonalizable, or a particular choice of basis.
theorem no_defective_zero (q A C L : K)
    (hA : A ≠ 0) (hC : C ≠ 0)
    (hratio : q*A = C*L*L) (hns : ∀ t : K, t*t ≠ q)
    (T : (K × K) → K × K)
    (hsa : ∀ v w, form A C (T v) w = form A C v (T w))
    (v : K × K) (hchain : T (T v) = (0,0)) : T v = (0,0) := by
  apply diagonal_form_anisotropic q A C L hA hC hratio hns
  rw [hsa v (T v), hchain]
  simp only [form]
  grind

-- Explicit 2x2 matrix version: the adjoint condition is precisely A*b=-C*c.
def mulVec (a b c d : K) (v : K × K) : K × K :=
  (a*v.1+b*v.2,c*v.1+d*v.2)

theorem matrix_self_adjoint (A C a b c d : K) (h : A*b = -C*c) :
    ∀ v w, form A C (mulVec a b c d v) w = form A C v (mulVec a b c d w) := by
  intro v w
  simp only [form, mulVec]
  grind

theorem matrix_no_defective_zero (q A C L a b c d : K)
    (hA : A ≠ 0) (hC : C ≠ 0)
    (hratio : q*A = C*L*L) (hns : ∀ t : K, t*t ≠ q)
    (hsa : A*b = -C*c)
    (v : K × K) (hchain : mulVec a b c d (mulVec a b c d v) = (0,0)) :
    mulVec a b c d v = (0,0) :=
  no_defective_zero q A C L hA hC hratio hns _ (matrix_self_adjoint A C a b c d hsa) v hchain

-- Algebraic Gauss-sum identity before and after descent.  U and U' are
-- G(lambda), G(lambda^-1); V,V' are G(lambda chi), G(lambda^-1 chi);
-- X=G(lambda^-2); Z=G(chi); A,C are the two Jacobi sums and L=Z*U/V.
theorem gauss_ratio_square (q U Up V Vp X Z A C L : K)
    (hV : V ≠ 0) (hU : U*Up = q) (hVV : V*Vp = -q)
    (hZ : Z*Z = -q) (hA : A*Up = U*X) (hC : C*Vp = V*X)
    (hL : L*V = Z*U) : q*A = C*L*L := by
  have h1 : q*A = U*U*X := by grind
  have h2 : (C*L*L)*(V*V) = (U*U*X)*(V*V) := by grind
  grind

-- A repeated root in a 2x2 block over K is trace/2 in K.  The determinant
-- and trace equations imply the square of M-t I is zero; anisotropy makes
-- M-t I zero.  This excludes defective nonzero eigenvalues as well.
theorem repeated_root_implies_scalar (q A C L a b c d t : K)
    (hA : A ≠ 0) (hC : C ≠ 0)
    (hratio : q*A = C*L*L) (hns : ∀ x : K, x*x ≠ q)
    (hsa : A*b = -C*c) (htr : a+d = t+t) (hdet : a*d-b*c = t*t) :
    a=t /\ b=0 /\ c=0 /\ d=t := by
  have hsq : ∀ v : K × K, mulVec (a-t) b c (d-t) (mulVec (a-t) b c (d-t) v) = (0,0) := by
    intro v
    simp only [mulVec, Prod.mk.injEq]
    constructor <;> grind
  have he1 := matrix_no_defective_zero q A C L (a-t) b c (d-t) hA hC hratio hns hsa (1,0) (hsq (1,0))
  have he2 := matrix_no_defective_zero q A C L (a-t) b c (d-t) hA hC hratio hns hsa (0,1) (hsq (0,1))
  simp only [mulVec, Prod.mk.injEq] at he1 he2
  grind

-- Finite exact overlap count for the normalizer: the two non-swappable orbits
-- meeting the endpoint pair and the (k-1)/2 inverse pairs of rotations exhaust
-- the mixed multiplicity budget.  Given the orbit count and known contributions,
-- no remaining nonzero mixed multiplicity is possible.
theorem mixed_budget_exhausted (q m a b extra : Nat)
    (hq : q = 4*m+3) (ha : a = m) (hb : b = 2)
    (htotal : a+b+extra = 2+(q-3)/4) : extra = 0 := by omega

#print axioms diagonal_form_anisotropic
#print axioms no_defective_zero
#print axioms matrix_self_adjoint
#print axioms matrix_no_defective_zero
#print axioms gauss_ratio_square
#print axioms repeated_root_implies_scalar
#print axioms mixed_budget_exhausted
end Principal102
