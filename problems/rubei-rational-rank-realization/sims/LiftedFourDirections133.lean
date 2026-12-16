import FourDirections133

/-!
Semantic certificate for the literal fixed-ambient spans-(3,4) obstruction.
The four-by-four family has a fixed last row (-1,-1,-1,1). Adding its last
column to each earlier column exposes the correlated three-by-three core.
This file proves the exact border-minor identity, the complete parameter
classification, rational nonexistence, and a two-row span with a nonzero
2-minor. Matrix rank is expressed by explicit minors and row factorization.
The imported companion is an exact dependency, not an additional axiom.
-/
namespace LiftedFourDirections133

abbrev Mat4 (R : Type) := Fin 4 → Fin 4 → R

def det2 {R : Type} [Mul R] [Sub R] (M : Mat4 R) (i j a b : Fin 4) : R :=
  M i a * M j b - M i b * M j a

def det3 {R : Type} [Add R] [Sub R] [Mul R] (M : Mat4 R)
    (i j k a b c : Fin 4) : R :=
  M i a * (M j b * M k c - M j c * M k b) -
  M i b * (M j a * M k c - M j c * M k a) +
  M i c * (M j a * M k b - M j b * M k a)

def RankLE2 {R : Type} [Zero R] [Add R] [Sub R] [Mul R] (M : Mat4 R) : Prop :=
  ∀ i j k a b c : Fin 4, det3 M i j k a b c = 0

def compress {R : Type} [Add R] (M : Mat4 R) : FourDirections133.Mat3 R :=
  fun i j => M i.castSucc j.castSucc + M i.castSucc 3

-- The actual matrix in the fixed-ambient classification, with zero-based indices.
def M34 {R : Type} [Lean.Grind.CommRing R] (x y z t : R) (i j : Fin 4) : R :=
  if i=3 then (if j=3 then 1 else -1)
  else if j=3 then t
  else if i=0 then (if j=0 then x else if j=1 then 1 else 0)
  else if i=1 then (if j=0 then 2 else if j=1 then y else 1)
  else (if j=0 then 1 else if j=1 then 0 else z)

theorem M34_bottom_row {R : Type} [Lean.Grind.CommRing R] (x y z t : R) :
    (∀ j : Fin 3, M34 x y z t 3 j.castSucc = -1) ∧ M34 x y z t 3 3 = 1 := by
  constructor
  · intro j
    have hj : j=0 ∨ j=1 ∨ j=2 := by omega
    rcases hj with rfl | rfl | rfl <;> simp [M34]
  · simp [M34]

theorem column_addition_exposes_literal_core {R : Type} [Lean.Grind.CommRing R]
    (x y z t : R) : compress (M34 x y z t) = FourDirections133.family x y z t := by
  funext i j
  have hi : i=0 ∨ i=1 ∨ i=2 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 := by omega
  rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl | rfl <;>
    simp [compress,M34,FourDirections133.family,FourDirections133.base,
      FourDirections133.outer,FourDirections133.basis,FourDirections133.ones] <;> grind

-- This identity is the exact determinant consequence of adding the last column.
theorem border_three_minor_eq_core_two_minor {R : Type} [Lean.Grind.CommRing R]
    (M : Mat4 R) (hb : ∀ j : Fin 3, M 3 j.castSucc = -1) (h33 : M 3 3=1)
    (i j a b : Fin 3) :
    det3 M i.castSucc j.castSucc 3 a.castSucc b.castSucc 3 =
      compress M i a * compress M j b - compress M i b * compress M j a := by
  unfold det3 compress
  rw [hb a,hb b,h33]
  grind

theorem all_three_minors_force_all_core_two_minors {R : Type} [Lean.Grind.CommRing R]
    (M : Mat4 R) (hb : ∀ j : Fin 3, M 3 j.castSucc = -1) (h33 : M 3 3=1)
    (h : RankLE2 M) : FourDirections133.rankLE1 (compress M) := by
  intro i j a b
  have hm := h i.castSucc j.castSucc 3 a.castSucc b.castSucc 3
  rw [border_three_minor_eq_core_two_minor M hb h33] at hm
  exact hm

theorem literal_rankLE2_forces_core_rankLE1 {R : Type} [Lean.Grind.CommRing R]
    (x y z t : R) (h : RankLE2 (M34 x y z t)) :
    FourDirections133.rankLE1 (FourDirections133.family x y z t) := by
  have hb := M34_bottom_row x y z t
  have hc := all_three_minors_force_all_core_two_minors _ hb.1 hb.2 h
  rw [column_addition_exposes_literal_core] at hc
  exact hc

theorem no_rational_rankLE2 (x y z t : Rat) : ¬ RankLE2 (M34 x y z t) := by
  intro h
  exact FourDirections133.no_rational_rank_one x y z t
    (literal_rankLE2_forces_core_rankLE1 x y z t h)

def witness {R : Type} [Lean.Grind.CommRing R] (t : R) : Mat4 R :=
  M34 (-t-1) (-t-1) (t+1) t

def coeffFirst {R : Type} [Lean.Grind.CommRing R] (t : R) (i : Fin 4) : R :=
  if i=0 then 1 else if i=1 then -t-2 else if i=2 then -t-1 else 0

def coeffLast {R : Type} [Lean.Grind.CommRing R] (t : R) (i : Fin 4) : R :=
  if i=0 then 0 else if i=1 then -1 else if i=2 then -t-1 else 1

-- Every actual row is expressed in the actual first and last rows.
theorem witness_two_row_factorization {R : Type} [Lean.Grind.CommRing R]
    (t : R) (hq : t*t+3*t+1=0) (i j : Fin 4) :
    witness t i j = coeffFirst t i * witness t 0 j + coeffLast t i * witness t 3 j := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
  rcases hi with rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl <;>
    simp [witness,M34,coeffFirst,coeffLast] <;> grind

theorem sum_two_products_has_zero_three_minors {R : Type} [Lean.Grind.CommRing R]
    (u v a b : Fin 4 → R) : RankLE2 (fun i j => u i*a j+v i*b j) := by
  intro i j k x y z
  unfold det3
  grind

theorem witness_rankLE2 {R : Type} [Lean.Grind.CommRing R]
    (t : R) (hq : t*t+3*t+1=0) : RankLE2 (witness t) := by
  have hf : witness t = fun i j => coeffFirst t i*witness t 0 j+coeffLast t i*witness t 3 j := by
    funext i j
    exact witness_two_row_factorization t hq i j
  rw [hf]
  exact sum_two_products_has_zero_three_minors _ _ _ _

theorem complete_lifted_parameter_classification {R : Type} [Lean.Grind.CommRing R]
    (x y z t : R) : RankLE2 (M34 x y z t) ↔
    t*t+3*t+1=0 ∧ x = -t-1 ∧ y = -t-1 ∧ z=t+1 := by
  constructor
  · intro h
    exact (FourDirections133.complete_rank_one_parameter_classification x y z t).mp
      (literal_rankLE2_forces_core_rankLE1 x y z t h)
  · rintro ⟨hq,rfl,rfl,rfl⟩
    exact witness_rankLE2 t hq

theorem witness_two_minor_value {R : Type} [Lean.Grind.CommRing R]
    (t : R) : det2 (witness t) 0 3 0 3 = -1 := by
  simp [det2,witness,M34]
  grind

theorem witness_two_minor_nonzero {R : Type} [Lean.Grind.Field R]
    (t : R) : det2 (witness t) 0 3 0 3 ≠ 0 := by
  rw [witness_two_minor_value]
  have h01 := Lean.Grind.Field.zero_ne_one (α:=R)
  grind

theorem first_and_last_rows_independent {R : Type} [Lean.Grind.CommRing R]
    (t a b : R) (h : ∀ j : Fin 4, a*witness t 0 j+b*witness t 3 j=0) : a=0 ∧ b=0 := by
  have h0 := h 0
  have h3 := h 3
  simp [witness,M34] at h0 h3
  grind

theorem every_parameter_has_nonzero_two_minor {R : Type} [Lean.Grind.Field R]
    (x y z t : R) : ∃ i j a b : Fin 4, det2 (M34 x y z t) i j a b ≠ 0 := by
  apply Classical.byContradiction
  intro h
  have h1 : det2 (M34 x y z t) 0 3 1 3 = 0 := by grind
  have h2 : det2 (M34 x y z t) 0 3 2 3 = 0 := by grind
  have h01 := Lean.Grind.Field.zero_ne_one (α:=R)
  simp [det2,M34] at h1 h2
  grind

theorem witness_exact_rank_two_certificate {R : Type} [Lean.Grind.Field R]
    (t : R) (hq : t*t+3*t+1=0) :
    RankLE2 (witness t) ∧ det2 (witness t) 0 3 0 3 ≠ 0 ∧
    (∀ i j : Fin 4, witness t i j =
      coeffFirst t i*witness t 0 j+coeffLast t i*witness t 3 j) ∧
    (∀ a b : R, (∀ j : Fin 4, a*witness t 0 j+b*witness t 3 j=0) → a=0 ∧ b=0) := by
  exact ⟨witness_rankLE2 t hq,witness_two_minor_nonzero t,
    witness_two_row_factorization t hq,first_and_last_rows_independent t⟩

section Ordered
variable {R : Type} [Lean.Grind.Field R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

theorem two_ordered_exact_rank_two_witnesses (s : R) (hs : s*s=5)
    (hl : (2:R)<s) (hu : s<3) :
    RankLE2 (witness (FourDirections133.rootPlus s)) ∧
    det2 (witness (FourDirections133.rootPlus s)) 0 3 0 3 ≠ 0 ∧
    RankLE2 (witness (FourDirections133.rootMinus s)) ∧
    det2 (witness (FourDirections133.rootMinus s)) 0 3 0 3 ≠ 0 ∧
    (-3 < FourDirections133.rootPlus s ∧ FourDirections133.rootPlus s < 0 ∧
     -3 < FourDirections133.rootMinus s ∧ FourDirections133.rootMinus s < 0) := by
  have hq := FourDirections133.roots_satisfy_quadratic s hs
  exact ⟨witness_rankLE2 _ hq.1,witness_two_minor_nonzero _,witness_rankLE2 _ hq.2,
    witness_two_minor_nonzero _,FourDirections133.root_bounds s hl hu⟩
end Ordered

#print axioms M34_bottom_row
#print axioms column_addition_exposes_literal_core
#print axioms border_three_minor_eq_core_two_minor
#print axioms all_three_minors_force_all_core_two_minors
#print axioms literal_rankLE2_forces_core_rankLE1
#print axioms no_rational_rankLE2
#print axioms witness_two_row_factorization
#print axioms sum_two_products_has_zero_three_minors
#print axioms witness_rankLE2
#print axioms complete_lifted_parameter_classification
#print axioms witness_two_minor_value
#print axioms witness_two_minor_nonzero
#print axioms first_and_last_rows_independent
#print axioms every_parameter_has_nonzero_two_minor
#print axioms witness_exact_rank_two_certificate
#print axioms two_ordered_exact_rank_two_witnesses
end LiftedFourDirections133
