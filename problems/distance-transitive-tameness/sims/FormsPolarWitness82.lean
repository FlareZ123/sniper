import Std
open Lean.Grind

/-! Independent algebraic core of the all-pair forms/half-spin witness proof.
The finite-field normal forms, subspace counts, graph matching lift and graph
identification are proved on paper, not encoded as Lean objects here. -/
namespace Agent82
section Ring
variable {F : Type u} [CommRing F]

def det2 (a b c d : F) : F := a*d-b*c

def pf4 (a12 a13 a14 a23 a24 a34 : F) : F :=
  a12*a34-a13*a24+a14*a23

-- U=lambda e1 e1^T, V=(e1+e2)(delta e1^T+(lambda-delta)e2^T).
theorem bilinear_trace (lam del : F) : del + (lam-del) = lam := by grind

theorem bilinear_witness (lam del : F) (h : lam*del=(1-lam)*(1-lam)) :
    det2 (1-lam-del) (-(lam-del)) (-del) (1-lam+del) = 0 := by
  unfold det2
  grind

theorem bilinear_nilpotent : det2 (1:F) (-1) (-1) 1 = 0 := by
  unfold det2
  grind

-- U=lambda e1 wedge f1, V=(e1+e2) wedge ((lambda-delta) f1+delta f2).
theorem alternating_witness (lam del : F) (h : lam*del=2*lam-1) :
    pf4 (1-2*lam+del) 0 (-del) (lam-del) 0 (1-del) = 0 := by
  unfold pf4
  grind

theorem alternating_isotropic : pf4 (1:F) (-1) 0 0 (-1) 1 = 0 := by
  unfold pf4
  grind

-- The Gram determinant condition over the quadratic extension. In the
-- manuscript a=conjugate(b) and a*b is its norm; no characteristic restriction.
theorem hermitian_gram_witness (lam a b : F) (h : a*b=(1-lam)*(1-lam)) :
    det2 (1-lam) (-a) (-b) (1-lam) = 0 := by
  unfold det2
  grind

theorem hermitian_isotropic : det2 (1:F) (-1) (-1) 1 = 0 := by
  unfold det2
  grind

-- Trace adjustment for constructing an isotropic partner.
theorem hermitian_adjust (n r rc : F) (h : r+rc=n) : n-r-rc=0 := by grind

-- Inverse of a nonsingular alternating 2x2 block remains alternating.
theorem halfspin_inverse (t u : F) (h : t*u=1) :
    0*0+(-u)*(-t) = 1 ∧ 0*t+(-u)*0 = 0 ∧
    u*0+0*(-t) = 0 ∧ u*t+0*0 = 1 := by
  grind
end Ring

section Hall
-- The exact numerical obstruction behind the a_D<=1 theorem: if a regular
-- t graph loses at most one edge in total, a Hall deficit is impossible
-- for t>=2. `e` is the number of edges from the subset to its neighborhood.
theorem one_loss_hall (t s n e : Nat) (ht : 2 ≤ t)
    (hl : t*s ≤ e+1) (hr : e ≤ t*n) : s ≤ n := by
  by_cases h : s ≤ n
  · exact h
  · have hns : n+1 ≤ s := by omega
    have hmul := Nat.mul_le_mul_left t hns
    rw [Nat.mul_add, Nat.mul_one] at hmul
    omega

-- More general bounded missing-edge Hall test.
theorem bounded_loss_hall (t s n e loss : Nat) (ht : loss < t)
    (hl : t*s ≤ e+loss) (hr : e ≤ t*n) : s ≤ n := by
  by_cases h : s ≤ n
  · exact h
  · have hns : n+1 ≤ s := by omega
    have hmul := Nat.mul_le_mul_left t hns
    rw [Nat.mul_add, Nat.mul_one] at hmul
    omega

-- Numerator simplification for complete middle and complete zero matching.
theorem curvature_numerator (v c a b : Int) (_h : v=c+a+b) :
    2*(c-b)+a+2*b=2*c+a := by omega
end Hall

#print axioms bilinear_trace
#print axioms bilinear_witness
#print axioms bilinear_nilpotent
#print axioms alternating_witness
#print axioms alternating_isotropic
#print axioms hermitian_gram_witness
#print axioms hermitian_isotropic
#print axioms hermitian_adjust
#print axioms halfspin_inverse
#print axioms one_loss_hall
#print axioms bounded_loss_hall
#print axioms curvature_numerator
end Agent82
