import Std

/-! Core identities for the characteristic-two quadratic relation model.
The subspace-lattice, orbit-counting and group-realization arguments are in
quadratic-relation-spectra-agent7.md; these are coordinate-level lemmas. -/
namespace QuadraticRelations7

abbrev Vec (ι : Type) := ι → Bool
abbrev Mat (ι : Type) := ι → ι → Bool

def vadd {ι : Type} (v w : Vec ι) : Vec ι := fun i => v i ^^ w i
def madd {ι : Type} (A B : Mat ι) : Mat ι := fun i j => A i j ^^ B i j

def tensorSquare {ι : Type} (v : Vec ι) : Mat ι := fun i j => v i && v j

def tensorPolar {ι : Type} (v w : Vec ι) : Mat ι :=
  fun i j => (v i && w j) ^^ (w i && v j)

def cocycle {ι : Type} (mask : ι → ι → Bool) (v w : Vec ι) : Mat ι :=
  fun i j => mask i j && (v j && w i)

theorem square_polar {ι : Type} (v w : Vec ι) :
    tensorSquare (vadd v w) = madd (madd (tensorSquare v) (tensorSquare w))
      (tensorPolar v w) := by
  funext i j
  simp only [tensorSquare, vadd, madd, tensorPolar]
  cases v i <;> cases v j <;> cases w i <;> cases w j <;> decide

theorem tensor_square_symmetric {ι : Type} (v : Vec ι) (i j : ι) :
    tensorSquare v i j = tensorSquare v j i := by
  simp only [tensorSquare]
  cases v i <;> cases v j <;> decide

theorem tensor_polar_diagonal {ι : Type} (v w : Vec ι) (i : ι) :
    tensorPolar v w i i = false := by
  simp only [tensorPolar]
  cases v i <;> cases w i <;> decide

theorem cocycle_identity {ι : Type} (m : ι → ι → Bool) (v w u : Vec ι) :
    madd (cocycle m v w) (cocycle m (vadd v w) u) =
      madd (cocycle m w u) (cocycle m v (vadd w u)) := by
  funext i j
  simp only [madd, cocycle, vadd]
  cases m i j <;> cases v j <;> cases w i <;> cases w j <;> cases u i <;> decide

theorem cocycle_square {ι : Type} (m : ι → ι → Bool) (v : Vec ι) (i j : ι) :
    cocycle m v v i j = (m i j && tensorSquare v i j) := by
  simp only [cocycle, tensorSquare]
  cases m i j <;> cases v i <;> cases v j <;> decide

theorem cocycle_commutator {ι : Type} (m : ι → ι → Bool) (v w : Vec ι) (i j : ι) :
    madd (cocycle m v w) (cocycle m w v) i j =
      (m i j && tensorPolar v w i j) := by
  simp only [madd, cocycle, tensorPolar]
  cases m i j <;> cases v i <;> cases v j <;> cases w i <;> cases w j <;> decide

/-- Coordinate-adapted support: a matrix has all rows/columns outside S zero. -/
def Supported {ι : Type} (S : ι → Prop) (A : Mat ι) : Prop :=
  ∀ i j, (¬ S i ∨ ¬ S j) → A i j = false

theorem symmetric_column_support {ι : Type} (S : ι → Prop) (A : Mat ι)
    (hs : ∀ i j, A i j = A j i) :
    Supported S A ↔ ∀ i j, ¬ S i → A i j = false := by
  constructor
  · intro h i j hi
    exact h i j (Or.inl hi)
  · intro h i j hh
    cases hh with
    | inl hi => exact h i j hi
    | inr hj => rw [hs i j]; exact h j i hj

def block {ι κ : Type} (A : Mat ι) (B : Mat κ) : Mat (Sum ι κ) :=
  fun i j => match i, j with
  | .inl a, .inl b => A a b
  | .inr a, .inr b => B a b
  | _, _ => false

def ssum {ι κ : Type} (S : ι → Prop) (T : κ → Prop) : Sum ι κ → Prop
  | .inl i => S i
  | .inr j => T j

theorem block_support {ι κ : Type} (S : ι → Prop) (T : κ → Prop)
    (A : Mat ι) (B : Mat κ) :
    Supported (ssum S T) (block A B) ↔ Supported S A ∧ Supported T B := by
  constructor
  · intro h
    constructor
    · intro i j hh
      exact h (.inl i) (.inl j) hh
    · intro i j hh
      exact h (.inr i) (.inr j) hh
  · intro h i j hh
    cases i <;> cases j
    · exact h.1 _ _ hh
    · rfl
    · rfl
    · exact h.2 _ _ hh

/-- A radical anisotropic direction toggles an arbitrary linear functional
    on a scalar quadratic form without changing its polarization. -/
def twist {ι : Type} (q l : Vec ι) : Vec ι := vadd q l

theorem linear_twist_polar (qv qw qvw lv lw : Bool) :
    (qvw ^^ (lv ^^ lw)) ^^ (qv ^^ lv) ^^ (qw ^^ lw) =
      qvw ^^ qv ^^ qw := by
  cases qv <;> cases qw <;> cases qvw <;> cases lv <;> cases lw <;> decide

/-- The noncommutative rank-one obstruction for a too-small generator:
    six is not a power of two modulo seven. -/
theorem two_cycle_seven (n : Nat) : 2^n % 7 = 1 ∨ 2^n % 7 = 2 ∨ 2^n % 7 = 4 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_mod]
    rcases ih with h | h | h <;> rw [h] <;> decide

theorem six_not_power_two (n : Nat) : 2^n % 7 ≠ 6 := by
  intro h
  rcases two_cycle_seven n with h1 | h1 | h1 <;> omega

#print axioms square_polar
#print axioms tensor_square_symmetric
#print axioms tensor_polar_diagonal
#print axioms cocycle_identity
#print axioms cocycle_square
#print axioms cocycle_commutator
#print axioms symmetric_column_support
#print axioms block_support
#print axioms linear_twist_polar
#print axioms two_cycle_seven
#print axioms six_not_power_two

end QuadraticRelations7
