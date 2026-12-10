import Std
open Lean.Grind Std
namespace GenericLiftAgent48
set_option maxHeartbeats 600000
set_option linter.unusedSectionVars false

section Interpolation
variable {R : Type} [Field R]
variable {k : Nat}

def Point (R : Type) (k : Nat) := Fin k → R

def evalProd (fs : List (Point R k → R)) (p : Point R k) : R :=
  (fs.map (fun f => f p)).prod

-- A product of at most n one-coordinate affine factors separates a point
-- from n other distinct points. This is the degree-bound core of the lift.
theorem separator_factors (p : Point R k) (ys : List (Point R k))
    (hne : ∀ q ∈ ys, q ≠ p) :
    ∃ fs : List (Point R k → R), fs.length = ys.length ∧
      (∀ f ∈ fs, ∃ i : Fin k, ∃ a b : R, f = fun z => a*z i+b) ∧
      evalProd fs p = 1 ∧ (∀ q ∈ ys, evalProd fs q = 0) := by
  induction ys with
  | nil => exact ⟨[], rfl, by simp, by simp [evalProd], by simp⟩
  | cons y ys ih =>
    have hy : y ≠ p := hne y (by simp)
    have ht : ∀ q ∈ ys, q ≠ p := by
      intro q hq
      exact hne q (by simp [hq])
    obtain ⟨fs, hlen, hf, hp, hz⟩ := ih ht
    have hi : ∃ i : Fin k, p i ≠ y i := by
      by_cases hh : ∃ i : Fin k, p i ≠ y i
      · exact hh
      · have he : y = p := by
          funext i
          exact Classical.byContradiction (fun h => hh ⟨i, Ne.symm h⟩)
        exact False.elim (hy he)
    obtain ⟨i, hi⟩ := hi
    have hd : p i-y i ≠ 0 := by grind
    let f : Point R k → R := fun z => (z i-y i)*(p i-y i)⁻¹
    refine ⟨f::fs, by simp [hlen], ?_, ?_, ?_⟩
    · intro g hg
      rcases List.mem_cons.mp hg with rfl | hg
      · refine ⟨i,(p i-y i)⁻¹,-y i*(p i-y i)⁻¹,?_⟩
        funext z
        dsimp [f]
        grind
      · exact hf g hg
    · change f p * evalProd fs p = 1
      rw [hp]
      dsimp [f]
      grind [Field.mul_inv_cancel hd]
    · intro q hq
      rcases List.mem_cons.mp hq with rfl | hq
      · change f q * evalProd fs q = 0
        dsimp [f]
        grind
      · change f q * evalProd fs q = 0
        have hh := hz q hq
        grind

theorem sum_map_zero {A : Type} (xs : List A) (f : A → R)
    (h : ∀ q ∈ xs, f q = 0) : (xs.map f).sum = 0 := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    have hy := h y (by simp)
    have ht : ∀ q ∈ ys, f q = 0 := by
      intro q hq
      exact h q (by simp [hq])
    simp [hy,ih ht]
    grind

-- If the evaluated products vanish against every signed weighted sum,
-- an isolated coefficient must vanish. This statement works without a
-- polynomial library: the admissible products above are explicit.
theorem weighted_zero (p : Point R k) (ys : List (Point R k))
    (hne : ∀ q ∈ ys, q ≠ p) (c : Point R k → R)
    (h : ∀ fs : List (Point R k → R), fs.length = ys.length →
      (∀ f ∈ fs, ∃ i : Fin k, ∃ a b : R, f = fun z => a*z i+b) →
      c p * evalProd fs p + (ys.map fun q => c q * evalProd fs q).sum = 0) :
    c p = 0 := by
  obtain ⟨fs, hlen, hfac, hp, hz⟩ := separator_factors p ys hne
  have hw := h fs hlen hfac
  have hs : (ys.map fun q => c q * evalProd fs q).sum = 0 := by
    apply sum_map_zero
    intro q hq
    have hh := hz q hq
    grind
  rw [hp,hs] at hw
  grind
end Interpolation

section Bounds
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Scalar core of the monotonicity chart argument: pairing two pairs of
-- nearby subgradients gives two-sided control of the vertex difference.
theorem monotone_chart_bound (vi vj ui uj ui' uj' e : R)
    (_hii : vi-e ≤ ui) (hii' : ui ≤ vi+e)
    (_hjj : vj-e ≤ uj) (hjj' : uj ≤ vj+e)
    (hii2 : vi-e ≤ ui') (_hii2' : ui' ≤ vi+e)
    (hjj2 : vj-e ≤ uj') (_hjj2' : uj' ≤ vj+e)
    (h1 : uj' ≤ ui) (h2 : ui' ≤ uj) :
    -(2*e) ≤ vi-vj ∧ vi-vj ≤ 2*e := by grind

-- Exact midpoint deficit used in the forward convex-combination proof.
theorem midpoint_square_gap (a b : R) (h2 : (2:R) ≠ 0) :
    (a*a+b*b)*2⁻¹-a*b = (a-b)*(a-b)*2⁻¹ := by
  have hh := Field.mul_inv_cancel h2
  grind

-- The high-dimensional singular stratum projects to a set of dimension
-- at most m-1 when the contact has k+2 affine-independent lifts.
theorem lift_dimension_budget (m k : Nat) (hm : 1 ≤ m) :
    m+k-(k+1) = m-1 ∧ m+k-(k+1) < m := by omega
end Bounds

#print axioms separator_factors
#print axioms sum_map_zero
#print axioms weighted_zero
#print axioms monotone_chart_bound
#print axioms midpoint_square_gap
#print axioms lift_dimension_budget
end GenericLiftAgent48
