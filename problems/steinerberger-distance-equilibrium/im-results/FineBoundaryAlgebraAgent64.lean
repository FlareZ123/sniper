import Std

/-! Finite algebra for the polynomial-weighted Riesz sweep obstruction.
The row weights encode a nonnegative joint measure in a finite model.
No claim is made here about constructing the analytic sweep, capacities,
Fischer decomposition, or passing from sums to integrals. -/
namespace FineBoundaryAlgebra
open Lean.Grind Std

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

structure Row (R : Type) where
  w : R
  y : R
  z : R

def yy : List (Row R) → R
  | [] => 0
  | a :: as => a.w*a.y*a.y + yy as

def yz : List (Row R) → R
  | [] => 0
  | a :: as => a.w*a.y*a.z + yz as

def zz : List (Row R) → R
  | [] => 0
  | a :: as => a.w*a.z*a.z + zz as

def gap : List (Row R) → R
  | [] => 0
  | a :: as => a.w*(a.y-a.z)*(a.y-a.z) + gap as

/-- The diagonal defect is precisely the difference of the second
source moment, twice the mixed moment, and the second target moment. -/
theorem gap_identity (xs : List (Row R)) :
    gap xs = yy xs - 2*yz xs + zz xs := by
  induction xs with
  | nil => simp [gap, yy, yz, zz]; grind
  | cons a xs ih => simp only [gap, yy, yz, zz, ih]; grind

theorem row_nonneg (a : Row R) (hw : 0 ≤ a.w) :
    0 ≤ a.w*(a.y-a.z)*(a.y-a.z) := by
  have h : 0 ≤ (a.y-a.z)*(a.y-a.z) := by
    by_cases h0 : 0 ≤ a.y-a.z
    · exact OrderedRing.mul_nonneg h0 h0
    · have hp : 0 < -(a.y-a.z) := by grind
      have hh := OrderedRing.mul_pos hp hp
      grind
  have h' := OrderedRing.mul_nonneg hw h
  grind

theorem row_pos (a : Row R) (hw : 0 < a.w) (hne : a.y ≠ a.z) :
    0 < a.w*(a.y-a.z)*(a.y-a.z) := by
  have h : 0 < (a.y-a.z)*(a.y-a.z) := by
    by_cases h0 : 0 < a.y-a.z
    · exact OrderedRing.mul_pos h0 h0
    · have hp : 0 < -(a.y-a.z) := by grind
      have hh := OrderedRing.mul_pos hp hp
      grind
  have h' := OrderedRing.mul_pos hw h
  grind

theorem gap_nonneg (xs : List (Row R))
    (hw : ∀ a ∈ xs, 0 ≤ a.w) : 0 ≤ gap xs := by
  induction xs with
  | nil => simp [gap]
  | cons a xs ih =>
    have ha := row_nonneg a (hw a (by simp))
    have ht := ih (fun b hb => hw b (by simp [hb]))
    simp only [gap]
    grind

/-- Equal first/mixed and second moments of a nonnegative kernel force
its positive-weight rows onto the diagonal. This is the exact finite
counterpart of the integrated square-distance obstruction. -/
theorem positive_rows_diagonal (xs : List (Row R))
    (hw : ∀ a ∈ xs, 0 ≤ a.w)
    (hyy : yy xs = zz xs) (hyz : yz xs = zz xs) :
    ∀ a ∈ xs, 0 < a.w → a.y = a.z := by
  have hg := gap_identity xs
  have hzero : gap xs = 0 := by grind
  clear hg hyy hyz
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := row_nonneg a (hw a (by simp))
    have hwt : ∀ b ∈ xs, 0 ≤ b.w := fun b hb => hw b (by simp [hb])
    have ht := gap_nonneg xs hwt
    have hsum : a.w*(a.y-a.z)*(a.y-a.z) + gap xs = 0 := by
      simpa only [gap] using hzero
    have htail : gap xs = 0 := by grind
    intro b hb hbp
    simp only [List.mem_cons] at hb
    rcases hb with hab | hb
    · subst b
      apply Classical.byContradiction
      intro hn
      have hp := row_pos a hbp hn
      grind
    · exact ih hwt htail b hb hbp

structure VectorRow (R : Type) (n : Nat) where
  w : R
  y : Fin n → R
  z : Fin n → R

def flatten {n : Nat} (xs : List (VectorRow R n)) : List (Row R) :=
  xs.flatMap (fun a => List.ofFn (fun i => ⟨a.w, a.y i, a.z i⟩))

/-- The actual second-moment premise is the aggregate squared Euclidean
norm, not separate equalities of every second coordinate moment. -/
theorem vector_rows_diagonal {n : Nat} (xs : List (VectorRow R n))
    (hw : ∀ a ∈ xs, 0 ≤ a.w)
    (hyy : yy (flatten xs) = zz (flatten xs))
    (hyz : yz (flatten xs) = zz (flatten xs)) :
    ∀ a ∈ xs, 0 < a.w → a.y = a.z := by
  have hwf : ∀ b ∈ flatten xs, 0 ≤ b.w := by
    intro b hb
    obtain ⟨a, ha, hab⟩ := List.mem_flatMap.mp hb
    obtain ⟨i, hi⟩ := List.mem_ofFn.mp hab
    rw [← hi]
    exact hw a ha
  have h := positive_rows_diagonal (flatten xs) hwf hyy hyz
  intro a ha hpa
  funext i
  let b : Row R := ⟨a.w, a.y i, a.z i⟩
  have hb : b ∈ flatten xs := List.mem_flatMap.mpr
    ⟨a, ha, List.mem_ofFn.mpr ⟨i, rfl⟩⟩
  exact h b hb hpa

/-- The ceiling choice for the Riesz reduction: beta is positive and less
than dimension, and alpha lies in (0,2]. Here k is the cast of the
nonnegative integer Laplacian count. -/
theorem exponent_window (d p k : R)
    (hp0 : 0 < p) (hp2 : p < 2) (hk : 1 ≤ k)
    (hlo : 2*k < d+p) (hhi : d+p ≤ 2*(k+1)) :
    0 < 2*k-p ∧ 2*k-p < d ∧ 0 < d+p-2*k ∧ d+p-2*k ≤ 2 := by
  grind

/-- The first coordinate multiplication and radial multiplication preserve
admissible harmonic/radial indices with the indicated spare level.
These are index bounds only, not proofs of the harmonic identities. -/
def Allowed (k m l : Nat) : Prop := m+l ≤ k ∧ ¬ (m=k ∧ l=0)

theorem radial_spare {k m l : Nat} (h : Allowed k m l) :
    Allowed (k+1) (m+1) l := by
  unfold Allowed at *
  omega

theorem coordinate_higher_spare {k m l : Nat} (h : Allowed k m l) :
    Allowed (k+1) m (l+1) := by
  unfold Allowed at *
  omega

theorem coordinate_lower_spare {k m l : Nat} (h : Allowed k m l) (hl : 1 ≤ l) :
    Allowed (k+1) (m+1) (l-1) := by
  unfold Allowed at *
  omega

#print axioms gap_identity
#print axioms positive_rows_diagonal
#print axioms vector_rows_diagonal
#print axioms exponent_window
#print axioms radial_spare
#print axioms coordinate_higher_spare
#print axioms coordinate_lower_spare
end FineBoundaryAlgebra
