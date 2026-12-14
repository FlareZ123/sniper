import Lean

/-!
Exact four-rank-one-direction obstruction with both direction spans equal to three.
The matrix entries are correlated through the common parameter t. This is NOT
an independent-entry interval-box counterexample in dimension three.
-/
namespace FourDirections133

abbrev Mat3 (R : Type) := Fin 3 → Fin 3 → R

def rankLE1 {R : Type} [Zero R] [Mul R] [Sub R] (M : Mat3 R) : Prop :=
  ∀ i j a b : Fin 3, M i a * M j b - M i b * M j a = 0

def outer {R : Type} [Mul R] (u v : Fin 3 → R) : Mat3 R :=
  fun i j => u i * v j

def basis {R : Type} [Zero R] [OfNat R 1] (a : Fin 3) : Fin 3 → R :=
  fun i => if i = a then 1 else 0

def ones {R : Type} [OfNat R 1] : Fin 3 → R := fun _ => 1

def base {R : Type} [Lean.Grind.CommRing R] (i j : Fin 3) : R :=
  if i = 0 ∧ j = 1 then 1
  else if i = 1 ∧ j = 0 then 2
  else if i = 1 ∧ j = 2 then 1
  else if i = 2 ∧ j = 0 then 1
  else 0

def family {R : Type} [Lean.Grind.CommRing R] (x y z t : R) (i j : Fin 3) : R :=
  base i j + x * outer (basis 0) (basis 0) i j +
  y * outer (basis 1) (basis 1) i j + z * outer (basis 2) (basis 2) i j +
  t * outer ones ones i j

theorem outer_minors_zero {R : Type} [Lean.Grind.CommRing R]
    (u v : Fin 3 → R) : rankLE1 (outer u v) := by
  intro i j a b
  unfold outer
  grind

theorem three_direction_vectors_independent {R : Type} [Lean.Grind.CommRing R]
    (a b c : R)
    (h : ∀ i : Fin 3, a*basis 0 i + b*basis 1 i + c*basis 2 i = 0) :
    a=0 ∧ b=0 ∧ c=0 := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  simp [basis] at h0 h1 h2
  grind

theorem four_direction_matrices_independent {R : Type} [Lean.Grind.CommRing R]
    (a b c d : R)
    (h : ∀ i j : Fin 3, a*outer (basis 0) (basis 0) i j +
      b*outer (basis 1) (basis 1) i j + c*outer (basis 2) (basis 2) i j +
      d*outer ones ones i j = 0) : a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by
  have h00 := h 0 0
  have h11 := h 1 1
  have h22 := h 2 2
  have h01 := h 0 1
  simp [outer,basis,ones] at h00 h11 h22 h01
  grind

theorem rank_one_forces_quadratic {R : Type} [Lean.Grind.CommRing R]
    (x y z t : R) (h : rankLE1 (family x y z t)) : t*t+3*t+1=0 := by
  have h1 := h 0 1 1 2
  have h2 := h 1 2 0 1
  simp [family,base,outer,basis,ones] at h1 h2
  grind

theorem rank_one_forces_diagonals {R : Type} [Lean.Grind.CommRing R]
    (x y z t : R) (h : rankLE1 (family x y z t)) :
    x = -t-1 ∧ y = -t-1 ∧ z=t+1 := by
  have hq := rank_one_forces_quadratic x y z t h
  have h12 := h 0 1 1 2
  have h00 := h 0 1 0 1
  have h02 := h 0 2 0 2
  simp [family,base,outer,basis,ones] at h12 h00 h02
  grind

def witness {R : Type} [Lean.Grind.CommRing R] (t : R) : Mat3 R :=
  family (-t-1) (-t-1) (t+1) t

def leftFactor {R : Type} [Lean.Grind.CommRing R] (t : R) (i : Fin 3) : R :=
  if i=0 then -1 else if i=1 then t+2 else t+1

def rightFactor {R : Type} [Lean.Grind.CommRing R] (t : R) (j : Fin 3) : R :=
  if j=0 then 1 else if j=1 then -t-1 else -t

theorem witness_factor {R : Type} [Lean.Grind.CommRing R]
    (t : R) (hq : t*t+3*t+1=0) : witness t = outer (leftFactor t) (rightFactor t) := by
  funext i j
  have hi : i=0 ∨ i=1 ∨ i=2 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 := by omega
  rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl | rfl <;>
    simp [witness,family,base,outer,basis,ones,leftFactor,rightFactor] <;> grind

theorem witness_rankLE1 {R : Type} [Lean.Grind.CommRing R]
    (t : R) (hq : t*t+3*t+1=0) : rankLE1 (witness t) := by
  rw [witness_factor t hq]
  exact outer_minors_zero _ _

theorem complete_rank_one_parameter_classification {R : Type} [Lean.Grind.CommRing R]
    (x y z t : R) : rankLE1 (family x y z t) ↔
    t*t+3*t+1=0 ∧ x = -t-1 ∧ y = -t-1 ∧ z=t+1 := by
  constructor
  · intro h
    exact ⟨rank_one_forces_quadratic x y z t h,rank_one_forces_diagonals x y z t h⟩
  · rintro ⟨hq,rfl,rfl,rfl⟩
    exact witness_rankLE1 t hq

theorem no_rational_square_five (a : Rat) : a^2 ≠ 5 := by
  intro h
  have hn := congrArg Rat.num h
  simp at hn
  have hn2 : a.num * a.num = 5 := by simpa [Int.pow_succ] using hn
  have hm := congrArg (fun z : Int => z % 3) hn2
  rw [Int.mul_emod] at hm
  have hc : a.num % 3 = 0 ∨ a.num % 3 = 1 ∨ a.num % 3 = 2 := by omega
  rcases hc with h0 | h1 | h2 <;> simp_all

theorem no_rational_rank_one (x y z t : Rat) : ¬ rankLE1 (family x y z t) := by
  intro h
  have hq := rank_one_forces_quadratic x y z t h
  have h5 : (2*t+3)^2=5 := by grind
  exact no_rational_square_five (2*t+3) h5

section Ordered
variable {R : Type} [Lean.Grind.Field R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

def rootPlus (s : R) : R := (-3+s)/2
def rootMinus (s : R) : R := (-3-s)/2

theorem roots_satisfy_quadratic (s : R) (hs : s*s=5) :
    rootPlus s * rootPlus s + 3*rootPlus s+1=0 ∧
    rootMinus s * rootMinus s + 3*rootMinus s+1=0 := by
  unfold rootPlus rootMinus
  grind

theorem root_bounds (s : R) (hl : (2:R)<s) (hu : s<3) :
    -3 < rootPlus s ∧ rootPlus s < 0 ∧ -3 < rootMinus s ∧ rootMinus s < 0 := by
  unfold rootPlus rootMinus
  grind

theorem witness_in_parameter_box (t : R) (hl : -3<t) (hu : t<0) :
    (-3 < -t-1 ∧ -t-1 < 3) ∧ (-3 < t+1 ∧ t+1 < 3) ∧ (-3<t ∧ t<3) := by
  grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R] in
theorem witness_nonzero_anchor (t : R) : witness t 0 0 ≠ 0 := by
  have h01 := Lean.Grind.Field.zero_ne_one (α:=R)
  simp [witness,family,base,outer,basis,ones]
  grind

theorem ordered_witness_pair (s : R) (hs : s*s=5) (hl : (2:R)<s) (hu : s<3) :
    rankLE1 (witness (rootPlus s)) ∧ witness (rootPlus s) 0 0 ≠ 0 ∧
    rankLE1 (witness (rootMinus s)) ∧ witness (rootMinus s) 0 0 ≠ 0 ∧
    (-3 < rootPlus s ∧ rootPlus s < 0 ∧ -3 < rootMinus s ∧ rootMinus s < 0) := by
  have hq := roots_satisfy_quadratic s hs
  exact ⟨witness_rankLE1 _ hq.1,witness_nonzero_anchor _,witness_rankLE1 _ hq.2,
    witness_nonzero_anchor _,root_bounds s hl hu⟩
end Ordered

#print axioms outer_minors_zero
#print axioms three_direction_vectors_independent
#print axioms four_direction_matrices_independent
#print axioms rank_one_forces_quadratic
#print axioms rank_one_forces_diagonals
#print axioms witness_factor
#print axioms witness_rankLE1
#print axioms complete_rank_one_parameter_classification
#print axioms no_rational_square_five
#print axioms no_rational_rank_one
#print axioms roots_satisfy_quadratic
#print axioms root_bounds
#print axioms witness_in_parameter_box
#print axioms witness_nonzero_anchor
#print axioms ordered_witness_pair
end FourDirections133
