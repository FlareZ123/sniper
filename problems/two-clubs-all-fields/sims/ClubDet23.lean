import Lean
open Lean.Grind

/-! Core identities for the rank-n determinant obstruction.
The manuscript proves the finite-field geometry, determinant Schur reduction,
Chevalley-Warning and point-count steps. Here we verify the field algebra and
index induction underlying the tangent/alternating obstruction. -/
namespace ClubDet23
variable {F : Type} [Field F]

-- If the skew part of a truncated-power matrix is balanced and vanishes
-- on the diagonal and adjacent entries, all its upper entries vanish.
theorem upperZero (N : Nat) (S : Nat → Nat → F)
    (diag : ∀ i, i ≤ N → S i i = 0)
    (adj : ∀ i, i < N → S i (i+1) = 0)
    (shift : ∀ i j, i < N → j < N → S i (j+1) = S (i+1) j) :
    ∀ i j, i ≤ j → j ≤ N → S i j = 0 := by
  have aux : ∀ k i j, j-i = k → i ≤ j → j ≤ N → S i j = 0 := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro i j hk hij hj
      by_cases he : j=i
      · subst j
        exact diag i hj
      by_cases ha : j=i+1
      · subst j
        exact adj i (by omega)
      have hi : i < N := by omega
      have hj' : j-1 < N := by omega
      have hEq : j-1+1=j := by omega
      have hs := shift i (j-1) hi hj'
      rw [hEq] at hs
      rw [hs]
      apply ih ((j-1)-(i+1)) (by omega) (i+1) (j-1)
      all_goals omega
  intro i j h1 h2
  exact aux (j-i) i j rfl h1 h2

-- The skew part of A is forced to be zero by an alternating displacement,
-- including in characteristic two where skew-symmetry alone is insufficient.
def skewPart (A : Nat → Nat → F) (i j : Nat) : F := A i j - A j i
def displacement (A : Nat → Nat → F) (i j : Nat) : F := A i (j+1)-A (i+1) j

theorem alternatingDisplacementSymmetric (N : Nat) (A : Nat → Nat → F)
    (diag : ∀ i, i < N → displacement A i i = 0)
    (anti : ∀ i j, i < N → j < N → displacement A i j + displacement A j i = 0) :
    ∀ i j, i ≤ N → j ≤ N → A i j = A j i := by
  have hd : ∀ i, i ≤ N → skewPart A i i=0 := by
    intro i hi
    simp [skewPart]
    grind
  have ha : ∀ i, i < N → skewPart A i (i+1)=0 := by
    intro i hi
    exact diag i hi
  have hs : ∀ i j, i < N → j < N → skewPart A i (j+1)=skewPart A (i+1) j := by
    intro i j hi hj
    have h := anti i j hi hj
    simp [skewPart,displacement] at *
    grind
  have hz := upperZero N (skewPart A) hd ha hs
  intro i j hi hj
  by_cases hij : i ≤ j
  · have h := hz i j hij hj
    simp [skewPart] at h
    grind
  · have h := hz j i (by omega) hi
    simp [skewPart] at h
    grind

-- The exact identity behind restriction of the Schur-complement form to
-- the corrected basis vectors x_i - b_i/b_0 x_0 (denominator cleared).
theorem correctedBilinear (b bi bj c00 c0j ci0 cij : F) :
    b*(b*cij-bi*c0j-bj*ci0)+bi*bj*c00 =
      b^2*cij-b*bi*c0j-b*bj*ci0+bi*bj*c00 := by grind

-- If Q(x)=x^T B x vanishes identically, its two-basis-vector expansion
-- forces B skew with zero diagonal; this is valid in every characteristic.
theorem quadraticPolar (bii bij bji bjj : F)
    (hi : bii=0) (hj : bjj=0) (hp : bii+bij+bji+bjj=0) : bij+bji=0 := by grind

-- An invertible bilinear form and its inverse have identical alternating
-- status: formalize using the underlying map and scalar evaluations.
theorem alternatingInverse {V : Type} (b c : V → V → F) (T : V → V)
    (onto : ∀ x, ∃ y, T y=x)
    (link : ∀ x, c (T x) (T x)=b x x) :
    (∀ x, c x x=0) ↔ (∀ x, b x x=0) := by
  constructor
  · intro h x
    rw [← link x]
    exact h (T x)
  · intro h x
    obtain ⟨y,hy⟩ := onto x
    rw [←hy, link]
    exact h y

-- Chevalley-Warning degree gate after restricting to a zero-free space:
-- if each nonconstant factor has degree >= n-c, two factors cannot fit.
theorem degreeGate (n c a b : Nat) (hn : 2*c < n)
    (ha : n-c ≤ a) (hb : n-c ≤ b) (hs : a+b=n) : False := by omega

-- Rational singularity multiplicity bounds number of conjugate factors;
-- odd degree and multiplicity two force absolute irreducibility.
theorem oddFactorGate (n e d : Nat) (hn : n % 2 = 1)
    (he : 0 < e) (hmax : e ≤ 2) (hprod : n=e*d) : e=1 := by
  have h : e=1 ∨ e=2 := by omega
  rcases h with h|h
  · exact h
  · subst e
    omega

-- Rank-one tangent square: if factors have proportional first terms,
-- restricting to their common tangent hyperplane kills all cubic terms.
theorem cubicProduct (l1 l2 q1 q2 : F) (h1 : l1=0) (h2 : l2=0) :
    l1*q2+l2*q1=0 := by grind

#print axioms upperZero
#print axioms alternatingDisplacementSymmetric
#print axioms correctedBilinear
#print axioms quadraticPolar
#print axioms alternatingInverse
#print axioms degreeGate
#print axioms oddFactorGate
#print axioms cubicProduct
end ClubDet23
