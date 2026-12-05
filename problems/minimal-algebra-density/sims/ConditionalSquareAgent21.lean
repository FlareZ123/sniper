import Std

namespace ConditionalSquareAgent21

-- F_2 is represented by Bool, F_4 by pairs in the basis (1,alpha),
-- with alpha^2=alpha+1.  These are coordinate identities, not a
-- declaration of a field or an assumed theorem about exterior powers.
abbrev Bit := Bool
abbrev Quad := Bit × Bit

def nonzero (x : Quad) : Prop := x ≠ (false, false)

def alpha (x : Quad) : Quad := (x.2, xor x.1 x.2)

def add (x y : Quad) : Quad := (xor x.1 y.1, xor x.2 y.2)

def mulBit (x y : Bit) : Bit := x && y

def coeff (x : Quad) (j : Bool) : Bit := if j then x.2 else x.1

-- Exterior coordinate on two distinct F_4 blocks; the first coordinate
-- of the first block is paired with coordinate j of the second block.
def mixed (x y : Quad) (j : Bool) : Bit :=
  xor (mulBit x.1 (coeff (alpha y) j)) (mulBit (alpha x).1 (coeff y j))

-- Within one block: coefficient of 1 wedge alpha.
def diag (x : Quad) : Bit :=
  xor (mulBit x.1 (alpha x).2) (mulBit x.2 (alpha x).1)

theorem alpha_relation (x : Quad) : alpha (alpha x) = add (alpha x) x := by
  rcases x with ⟨a,b⟩
  cases a <;> cases b <;> decide

theorem nonzero_diagonal (x : Quad) : diag x = true ↔ nonzero x := by
  rcases x with ⟨a,b⟩
  cases a <;> cases b <;> simp [diag, alpha, mulBit, nonzero]

theorem mixed_nonzero (x y : Quad) (hx : nonzero x) (hy : nonzero y) :
    ∃ j : Bool, mixed x y j = true := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp_all [nonzero, mixed, alpha, coeff, mulBit]

theorem mixed_zero_left (y : Quad) (j : Bool) : mixed (false,false) y j = false := by
  cases j <;> simp [mixed, alpha, coeff, mulBit]

theorem mixed_zero_right (x : Quad) (j : Bool) : mixed x (false,false) j = false := by
  cases j <;> simp [mixed, alpha, coeff, mulBit]

def basis {n : Nat} (i k : Fin n) : Quad := if i = k then (true,false) else (false,false)

theorem basis_diagonal {n : Nat} (i k : Fin n) :
    diag (basis i k) = decide (i = k) := by
  by_cases h : i = k <;> simp [basis, h, diag, alpha, mulBit]

theorem basis_mixed {n : Nat} (i k l : Fin n) (hkl : k ≠ l) (j : Bool) :
    mixed (basis i k) (basis i l) j = false := by
  by_cases h : i = k
  · have h' : i ≠ l := fun e => hkl (h.symm.trans e)
    simp [basis, h, hkl, mixed_zero_right]
  · simp [basis, h, mixed_zero_left]

-- All finite F_2 sums of diagonal-basis features vanish off the blocks.
def xorSum : List Bool → Bool
  | [] => false
  | a :: as => xor a (xorSum as)

theorem xorSum_map_zero {A : Type} (xs : List A) (f : A → Bool)
    (h : ∀ a : A, f a = false) : xorSum (xs.map f) = false := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [xorSum, h a, ih]

def basisCombination {n : Nat} (terms : List (Fin n × Bool))
    (k l : Fin n) (j : Bool) : Bool :=
  xorSum (terms.map fun t => mulBit t.2 (mixed (basis t.1 k) (basis t.1 l) j))

theorem basis_combination_zero {n : Nat} (terms : List (Fin n × Bool))
    (k l : Fin n) (hkl : k ≠ l) (j : Bool) :
    basisCombination terms k l j = false := by
  unfold basisCombination
  apply xorSum_map_zero
  intro a
  simp [mulBit, basis_mixed a.1 k l hkl j]

-- Universal rank gain: after choosing an F_4 basis of the span, a new
-- projective line has >=2 nonzero coordinates. Its wedge is not in the
-- F_2-span of the basis wedges, witnessed by an actual mixed coordinate.
theorem extra_wedge_not_in_basis_span {n : Nat} (x : Fin n → Quad)
    (k l : Fin n) (hkl : k ≠ l) (hk : nonzero (x k)) (hl : nonzero (x l)) :
    ∃ j : Bool, ∀ terms : List (Fin n × Bool),
      mixed (x k) (x l) j ≠ basisCombination terms k l j := by
  obtain ⟨j,hj⟩ := mixed_nonzero (x k) (x l) hk hl
  refine ⟨j, ?_⟩
  intro terms
  rw [hj, basis_combination_zero terms k l hkl j]
  decide

-- Symmetric bilinear square coordinate: the two equal off-diagonal
-- terms cancel over F_2, so the affine fibre fixes precisely diagonals.
theorem off_diagonal_cancels (a b c : Bool) :
    xor (a && b && c) (b && a && c) = false := by
  cases a <;> cases b <;> cases c <;> decide

-- Exponent in the union bound for k>=4. We avoid natural-number
-- division by using the doubled exponent k(k-3)(m-k).
theorem higher_space_exponent (a b : Nat) (hb : 1 ≤ b) :
    6*a + 4*b ≤ (a+4)*(a+1)*b := by
  have haa : a ≤ a*a := by
    cases a with
    | zero => simp
    | succ a =>
      have h := Nat.mul_le_mul_right (a+1) (show 1 ≤ a+1 by omega)
      simpa [Nat.mul_comm] using h
  have h1 : 6*a ≤ a*a+5*a := by omega
  have h2 : a*a+5*a ≤ (a*a+5*a)*b := by
    simpa using Nat.mul_le_mul_left (a*a+5*a) hb
  have h3 : (a+4)*(a+1)*b = (a*a+5*a)*b+4*b := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.mul_assoc]
    omega
  omega

-- Literal F_2-algebra model: vector addition is coordinatewise XOR.
-- An additive map in each variable over F_2 is bilinear, with the
-- zero conditions made explicit. No associativity/unit is assumed.
abbrev Vec (n : Nat) := Fin n → Bool

def vzero {n : Nat} : Vec n := fun _ => false
def vadd {n : Nat} (x y : Vec n) : Vec n := fun i => xor (x i) (y i)

def unitVec {n : Nat} (i : Fin n) : Vec n := fun j => decide (i = j)

theorem vadd_zero {n : Nat} (x : Vec n) : vadd x vzero = x := by
  funext i; simp [vadd, vzero]

theorem zero_vadd {n : Nat} (x : Vec n) : vadd vzero x = x := by
  funext i; simp [vadd, vzero]

theorem vadd_self {n : Nat} (x : Vec n) : vadd x x = vzero := by
  funext i; simp [vadd, vzero]

structure BinaryAlgebra (n : Nat) where
  prod : Vec n → Vec n → Vec n
  zero_left : ∀ x, prod vzero x = vzero
  zero_right : ∀ x, prod x vzero = vzero
  add_left : ∀ x y z, prod (vadd x y) z = vadd (prod x z) (prod y z)
  add_right : ∀ x y z, prod x (vadd y z) = vadd (prod x y) (prod x z)
  comm : ∀ x y, prod x y = prod y x

structure Subalgebra {n : Nat} (A : BinaryAlgebra n) (S : Vec n → Prop) : Prop where
  zero_mem : S vzero
  add_mem : ∀ x y, S x → S y → S (vadd x y)
  prod_mem : ∀ x y, S x → S y → S (A.prod x y)

def Minimal {n : Nat} (A : BinaryAlgebra n) : Prop :=
  ∀ S : Vec n → Prop, Subalgebra A S → (∃ x, x ≠ vzero ∧ S x) → ∀ y, S y

def SquareOperator {n : Nat} (A : BinaryAlgebra n) (T : Vec n → Vec n) : Prop :=
  ∀ x, A.prod x x = T x

theorem subalgebra_square_stable {n : Nat} (A : BinaryAlgebra n)
    (S : Vec n → Prop) (hS : Subalgebra A S) (T : Vec n → Vec n)
    (hT : SquareOperator A T) (x : Vec n) (hx : S x) : S (T x) := by
  rw [← hT x]
  exact hS.prod_mem x x hx hx

theorem square_additive {n : Nat} (A : BinaryAlgebra n) (T : Vec n → Vec n)
    (hT : SquareOperator A T) (x y : Vec n) :
    T (vadd x y) = vadd (T x) (T y) := by
  rw [← hT, ← hT, ← hT, A.add_left, A.add_right, A.add_right, A.comm y x]
  funext i
  simp only [vadd]
  cases (A.prod x x i) <;> cases (A.prod x y i) <;> cases (A.prod y y i) <;> decide

def line {n : Nat} (x y : Vec n) : Prop := y = vzero ∨ y = x

theorem stable_line_subalgebra {n : Nat} (A : BinaryAlgebra n)
    (T : Vec n → Vec n) (hT : SquareOperator A T) (x : Vec n)
    (hx : T x = vzero ∨ T x = x) : Subalgebra A (line x) := by
  constructor
  · exact Or.inl rfl
  · intro y z hy hz
    rcases hy with rfl | rfl <;> rcases hz with rfl | rfl <;>
      simp [line, vadd_zero, zero_vadd, vadd_self]
  · intro y z hy hz
    rcases hy with rfl | rfl <;> rcases hz with rfl | rfl
    · exact Or.inl (A.zero_left _)
    · exact Or.inl (A.zero_left _)
    · exact Or.inl (A.zero_right _)
    · rw [hT]
      exact hx

theorem unit_nonzero {n : Nat} (i : Fin n) : unitVec i ≠ vzero := by
  intro h
  have h' := congrFun h i
  simp [unitVec, vzero] at h'

theorem unit_ne {n : Nat} (i j : Fin n) (hij : i ≠ j) : unitVec i ≠ unitVec j := by
  intro h
  have h' := congrFun h i
  simp [unitVec, Ne.symm hij] at h'

theorem vector_outside_line {n : Nat} (hn : 2 ≤ n) (x : Vec n) :
    ∃ y : Vec n, y ≠ vzero ∧ y ≠ x := by
  let i : Fin n := ⟨0, by omega⟩
  let j : Fin n := ⟨1, by omega⟩
  have hij : i ≠ j := by
    intro h
    have h' := congrArg Fin.val h
    simp [i,j] at h'
  by_cases h : unitVec i = x
  · exact ⟨unitVec j, unit_nonzero j, fun e => unit_ne i j hij (h.trans e.symm)⟩
  · exact ⟨unitVec i, unit_nonzero i, h⟩

-- The literal original notion of minimality excludes nonzero proper
-- subalgebras, not the unavoidable zero subalgebra. A stable line is
-- an obstruction in every dimension >=2, independently of other entries.
theorem minimal_excludes_stable_line {n : Nat} (hn : 2 ≤ n)
    (A : BinaryAlgebra n) (T : Vec n → Vec n) (hT : SquareOperator A T)
    (hmin : Minimal A) (x : Vec n) (hx : x ≠ vzero) :
    T x ≠ vzero ∧ T x ≠ x := by
  have hbad : ¬ (T x = vzero ∨ T x = x) := by
    intro h
    have hall := hmin (line x) (stable_line_subalgebra A T hT x h)
      ⟨x, hx, Or.inr rfl⟩
    obtain ⟨y, hy0, hyx⟩ := vector_outside_line hn x
    exact (hall y).elim hy0 hyx
  exact ⟨fun h => hbad (Or.inl h), fun h => hbad (Or.inr h)⟩

theorem trace_degree {h i : Nat} (hi : i < h) : 2^i < 2^h :=
  Nat.pow_lt_pow_right (by decide) hi

#print axioms alpha_relation
#print axioms nonzero_diagonal
#print axioms mixed_nonzero
#print axioms basis_diagonal
#print axioms extra_wedge_not_in_basis_span
#print axioms off_diagonal_cancels
#print axioms higher_space_exponent
#print axioms square_additive
#print axioms subalgebra_square_stable
#print axioms minimal_excludes_stable_line
#print axioms trace_degree
end ConditionalSquareAgent21
