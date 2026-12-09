import Lean
open Lean.Grind

/-! Algebraic kernel of the three conjugate projectivity graph descent.
The finite-field geometry, projectivity inverse argument, rank-nullity,
and Hasse bound remain analytic in the accompanying manuscript. -/
namespace Club3Descent48
variable {F : Type} [Field F]

def graphForm (a b c d p r s t u v : F) : F :=
  u*(a*(p*u+r*v)+b*(s*u+t*v)) +
  v*(c*(p*u+r*v)+d*(s*u+t*v))

-- Restriction of a bilinear form to a projectivity graph is a binary quadratic.
theorem graphExpansion (a b c d p r s t u v : F) :
    graphForm a b c d p r s t u v =
    (a*p+b*s)*u^2 + (a*r+b*t+c*p+d*s)*u*v + (c*r+d*t)*v^2 := by
  simp [graphForm]
  grind only

-- All three coefficients vanish when the form vanishes identically; testing
-- (1,0), (0,1), (1,1) works in characteristic two as well.
theorem graphAlternating (a b c d p r s t : F)
    (h : ∀ u v : F, graphForm a b c d p r s t u v = 0) :
    a*p+b*s=0 ∧ c*r+d*t=0 ∧ a*r+b*t= -(c*p+d*s) := by
  have h0 := h 1 0
  have h1 := h 0 1
  have h2 := h 1 1
  simp [graphForm] at h0 h1 h2
  grind only

-- Explicit inverse multiplication. The restrictions of a vanishing form
-- are uniquely determined by the single alternating coefficient.
theorem graphOneParameter (a b c d p r s t : F)
    (hdet : p*t-r*s ≠ 0)
    (h : ∀ u v : F, graphForm a b c d p r s t u v = 0) :
    ∃ k : F, a = -k*s ∧ b = k*p ∧ c = -k*t ∧ d = k*r := by
  obtain ⟨h0,h1,h2⟩ := graphAlternating a b c d p r s t h
  let det := p*t-r*s
  let z := a*r+b*t
  have hdi : det*det⁻¹ = 1 := Field.mul_inv_cancel hdet
  have ha : a*det = -z*s := by dsimp [det,z]; grind only
  have hb : b*det = z*p := by dsimp [det,z]; grind only
  have hc : c*det = -z*t := by dsimp [det,z]; grind only
  have hd : d*det = z*r := by dsimp [det,z]; grind only
  refine ⟨z*det⁻¹, ?_⟩
  constructor
  · calc
      a = a*(det*det⁻¹) := by rw [hdi]; grind only
      _ = (a*det)*det⁻¹ := by grind only
      _ = -(z*det⁻¹)*s := by rw [ha]; grind only
  constructor
  · calc
      b = b*(det*det⁻¹) := by rw [hdi]; grind only
      _ = (b*det)*det⁻¹ := by grind only
      _ = (z*det⁻¹)*p := by rw [hb]; grind only
  constructor
  · calc
      c = c*(det*det⁻¹) := by rw [hdi]; grind only
      _ = (c*det)*det⁻¹ := by grind only
      _ = -(z*det⁻¹)*t := by rw [hc]; grind only
  · calc
      d = d*(det*det⁻¹) := by rw [hdi]; grind only
      _ = (d*det)*det⁻¹ := by grind only
      _ = (z*det⁻¹)*r := by rw [hd]; grind only

-- A nonzero binary quadratic cannot vanish on every rational point.
theorem threePointTest (a b c : F) (h0 : a=0) (h1 : c=0)
    (h2 : a+b+c=0) : a=0 ∧ b=0 ∧ c=0 := by grind only

-- The three complementary 2-by-2 rectangles together see all nine entries.
theorem rectangleCover : ∀ i j : Fin 3, ∃ k : Fin 3, k ≠ i ∧ k ≠ j := by decide

theorem rectanglesInjective (M N : Fin 3 → Fin 3 → F)
    (h : ∀ k i j : Fin 3, i ≠ k → j ≠ k → M i j = N i j) : M = N := by
  funext i j
  obtain ⟨k, hi, hj⟩ := rectangleCover i j
  exact h k i j (Ne.symm hi) (Ne.symm hj)

-- The kernel-union bound forces relation dimension at least four.
theorem relationDimension (q d : Nat) (hq : 2 ≤ q)
    (h : q^2+q+1 ≤ q^(d-1)) : 4 ≤ d := by
  by_cases hn : 4 ≤ d
  · exact hn
  · have hd : d ≤ 3 := by omega
    have hp : q^(d-1) ≤ q^2 := Nat.pow_le_pow_right (by omega) (by omega)
    omega

-- Exact rectangular affine-line avoidance: if only q-1 lines of q points
-- can occur, they cannot cover q^2 points.
theorem affineLineAvoidance (q : Nat) (hq : 2 ≤ q) : (q-1)*q < q^2 := by
  have h := Nat.mul_lt_mul_of_pos_right (show q-1 < q by omega) (show 0 < q by omega)
  simpa [Nat.pow_two] using h

#print axioms graphExpansion
#print axioms graphAlternating
#print axioms graphOneParameter
#print axioms threePointTest
#print axioms rectangleCover
#print axioms rectanglesInjective
#print axioms relationDimension
#print axioms affineLineAvoidance
end Club3Descent48
