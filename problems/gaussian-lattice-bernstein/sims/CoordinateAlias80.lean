import Std

/-! Supporting exact algebra for the coordinate-hyperplane Gaussian lattice
stability proof. The analytic Mellin, Laplace-transform, Banach-angle and
Fourier-multiplier arguments are not formalized. -/
namespace CoordinateAlias80

-- In a Fourier alias cell, 3|x| <= P and |l| >= 1 imply
-- l^2 P^2 + 2 l P x >= l^2 P^2 / 3.
-- This is the unsigned magnitude reduction, in integer-scaled coordinates.
theorem aliasMagnitude (l P x : Nat) (hl : 1 <= l) (hx : 3*x <= P) :
    6*l*P*x + l*l*P*P <= 3*l*l*P*P := by
  have h1 : l*P*(3*x) <= l*P*P := Nat.mul_le_mul_left (l*P) hx
  have h2 : l*P*P <= l*l*P*P := by
    have H : l <= l*l := by
      simpa using Nat.mul_le_mul_left l hl
    exact Nat.mul_le_mul_right P (Nat.mul_le_mul_right P H)
  calc
    6*l*P*x + l*l*P*P = 2*(l*P*(3*x)) + l*l*P*P := by ac_rfl
    _ <= 2*(l*P*P)+l*l*P*P := Nat.add_le_add_right (Nat.mul_le_mul_left 2 h1) _
    _ <= 2*(l*l*P*P)+l*l*P*P := Nat.add_le_add_right (Nat.mul_le_mul_left 2 h2) _
    _ = 3*l*l*P*P := by
      calc
        2*(l*l*P*P)+l*l*P*P = 3*(l*l*P*P) := by
          simp only [show (3:Nat) = 2+1 by rfl, Nat.add_mul, Nat.one_mul]
        _ = 3*l*l*P*P := by ac_rfl

abbrev Mask (d : Nat) := Fin d -> Bool

def Sub {d : Nat} (I J : Mask d) : Prop := ∀ i, I i = true → J i = true

theorem sub_antisymm {d : Nat} {I J : Mask d} (hIJ : Sub I J) (hJI : Sub J I) : I = J := by
  funext i
  cases hI : I i <;> cases hJ : J i
  · rfl
  · have H := hJI i hJ
    simp [hI] at H
  · have H := hIJ i hI
    simp [hJ] at H
  · rfl

-- Formal mask-selection rule: a Q-projection kills a centered g factor;
-- the projection on mask I can retain a term indexed by J only if I ⊆ J.
-- When I is maximal in the residual support it selects exactly that mask.
theorem maximal_survivor {d : Nat} {I J : Mask d} {active : Mask d → Prop}
    (hmax : ∀ K, active K → Sub I K → Sub K I)
    (ha : active J) (hs : Sub I J) : J = I :=
  sub_antisymm (hmax J ha hs) hs

-- Exact scalar summation of the projected residual. Values stand for
-- arbitrary coordinate coefficients after the analytic tensor projections.
open Classical in
theorem sum_projected_residual {d : Nat} (I : Mask d) (xs : List (Mask d × Int))
    (active : Mask d → Prop) (hmax : ∀ K, active K → Sub I K → Sub K I)
    (hs : ∀ x ∈ xs, active x.1)
    (v : Mask d × Int → Int)
    (hv : ∀ x ∈ xs, ¬ Sub I x.1 → v x = 0) :
    (xs.map v).sum = ((xs.filter (fun x => decide (x.1 = I))).map v).sum := by
  classical
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : active x.1 := hs x (by simp)
    have ht := ih (fun y hy => hs y (by simp [hy])) (fun y hy hn => hv y (by simp [hy]) hn)
    by_cases h : x.1 = I
    · simp [h, ht]
    · have hnot : ¬ Sub I x.1 := fun H => h (maximal_survivor hmax hx H)
      have hz := hv x (by simp) hnot
      simp [h, hz, ht]

-- The complementary-coordinate condition gives disjoint scale-label support
-- even after the unrestricted coordinates are expanded into all scale labels.
theorem pairwise_label_disjoint {d : Nat} (I J : Mask d) (labels : Fin d → Int)
    (a b : Int) (hab : a ≠ b)
    (hc : ∃ i, I i = false ∧ J i = false)
    (ha : ∀ i, I i = false → labels i = a)
    (hb : ∀ i, J i = false → labels i = b) : False := by
  obtain ⟨i, hI, hJ⟩ := hc
  exact hab ((ha i hI).symm.trans (hb i hJ))

-- If the complements do not meet, assign each coordinate to exactly one
-- permitted active mask. This is the partition used by the counterexample.
theorem partition_cover {d : Nat} (I J : Mask d)
    (h : ∀ i, I i = true ∨ J i = true) :
    ∃ U V : Mask d, Sub U I ∧ Sub V J ∧
      (∀ i, U i = true ∨ V i = true) ∧
      (∀ i, ¬ (U i = true ∧ V i = true)) := by
  refine ⟨I, fun i => !(I i), ?_, ?_, ?_, ?_⟩
  · intro i hi; exact hi
  · intro i hi
    cases hI : I i
    · exact (h i).resolve_left (by simp [hI])
    · simp [hI] at hi
  · intro i; cases hI : I i <;> simp [hI]
  · intro i; cases hI : I i <;> simp [hI]

#print axioms pairwise_label_disjoint
#print axioms partition_cover
#print axioms aliasMagnitude
#print axioms maximal_survivor
#print axioms sum_projected_residual
end CoordinateAlias80
