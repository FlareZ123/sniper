import Std

/-! Agent7. Abstract associative Peirce multiplication rules and the
arithmetic core of the monolith-action dimension obstruction.
These are universal proofs, not native-decide table tests. The manuscript
supplies finite-dimensional vector-space theory, HSP minimality, and the
classification of the small factor tables. -/
namespace CriticalPeirceAgent7

structure ASemigroup (X : Type) where
  zero : X
  mul : X → X → X
  zero_mul : ∀ a, mul zero a = zero
  mul_zero : ∀ a, mul a zero = zero
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)

variable {X : Type} (A : ASemigroup X)

def bitAct (b : Bool) (x : X) : X := if b then x else A.zero

def Peirce (e : X) (i j : Bool) (x : X) : Prop :=
  A.mul e x = bitAct A i x ∧ A.mul x e = bitAct A j x

/-- The nonmatching middle Peirce components have zero product.
The two cases are obtained by associativity at the middle idempotent. -/
theorem mismatch_zero {e x y : X} {i j k l : Bool}
    (hx : Peirce A e i j x) (hy : Peirce A e k l y) (h : j ≠ k) :
    A.mul x y = A.zero := by
  have hxy := A.assoc x e y
  rw [hx.2, hy.1] at hxy
  cases j <;> cases k <;> simp_all [bitAct, A.zero_mul, A.mul_zero]

/-- In fact the two outer eigenvalues always pass to the product. -/
theorem outer_eigenvalues {e x y : X} {i j k l : Bool}
    (hx : Peirce A e i j x) (hy : Peirce A e k l y) :
    Peirce A e i l (A.mul x y) := by
  constructor
  · rw [← A.assoc, hx.1]
    cases i <;> simp [bitAct, A.zero_mul]
  · rw [A.assoc, hy.2]
    cases l <;> simp [bitAct, A.mul_zero]

/-- Multiplication of matching Peirce components has the claimed bidegree. -/
theorem matching_product {e x y : X} {i j l : Bool}
    (hx : Peirce A e i j x) (hy : Peirce A e j l y) :
    Peirce A e i l (A.mul x y) :=
  outer_eigenvalues A hx hy

/-- The idempotent itself belongs to the (1,1) component. -/
theorem idempotent_11 (e : X) (he : A.mul e e = e) : Peirce A e true true e := by
  simp [Peirce, bitAct, he]

/-- An element lying in two different Peirce components is zero. -/
theorem components_disjoint {e x : X} {i j k l : Bool}
    (hx : Peirce A e i j x) (hy : Peirce A e k l x)
    (h : i ≠ k ∨ j ≠ l) : x = A.zero := by
  rcases h with h | h
  · have hh := hx.1.symm.trans hy.1
    cases i <;> cases k <;> simp_all [bitAct]
  · have hh := hx.2.symm.trans hy.2
    cases j <;> cases l <;> simp_all [bitAct]

/-- If either off-diagonal component is zero, a product with an element
of non-(0,0) bidegree cannot land in a nonzero (0,0) component.
This is the multiplication rule used in the annihilator-monolith case. -/
theorem no_return_to_00 {e x y : X} {i j k l : Bool}
    (hx : Peirce A e i j x) (hy : Peirce A e k l y)
    (hxy : Peirce A e false false (A.mul x y))
    (h : i = true ∨ j = true ∨ k = true ∨ l = true)
    (hoff : (∀ u, Peirce A e false true u → u = A.zero) ∨
            (∀ u, Peirce A e true false u → u = A.zero)) :
    A.mul x y = A.zero := by
  by_cases hjk : j = k
  · subst k
    by_cases houter : i = false ∧ l = false
    · obtain ⟨rfl, rfl⟩ := houter
      have hj : j = true := by simpa using h
      subst j
      rcases hoff with hz | hz
      · rw [hz x hx, A.zero_mul]
      · rw [hz y hy, A.mul_zero]
    · have hdiff : i ≠ false ∨ l ≠ false := by
        by_cases hi : i = false
        · right
          intro hl
          exact houter ⟨hi, hl⟩
        · exact Or.inl hi
      exact components_disjoint A (outer_eigenvalues A hx hy) hxy hdiff
  · exact mismatch_zero A hx hy hjk

/-- Numeric rank-nullity contradiction, abstracting the linear algebra.
If all factor dimension bounds saturate, the common action kernel would
have dimension at most m, impossible in an algebra of dimension > d. -/
theorem rank_obstruction (D d m t k : Nat)
    (hD : d < D) (hmt : m+t ≤ d) (hrank : k+t = D)
    (hsaturation : m+t = d → k ≤ m) : m+t ≤ d-1 := by
  have hne : m+t ≠ d := by
    intro heq
    have hk := hsaturation heq
    omega
  omega

/-- For d=3, a nonzero minimal ideal with zero action must be a line.
Combining that fact with rank_obstruction leaves only (m,t)=(1,0),(1,1). -/
theorem dim_three_cases (m t : Nat) (hm : 0 < m) (hmt : m+t ≤ 2)
    (hann : t=0 → m=1) : m=1 ∧ t≤1 := by
  by_cases ht : t=0
  · have he := hann ht
    omega
  · omega

/-- The Peirce lower bound for an annihilator monolith, once both
nonzero off-diagonal components and the nonzero idempotent are counted. -/
theorem annihilator_dimension_bound (d d00 d01 d10 d11 m : Nat)
    (hsum : d=d00+d01+d10+d11) (hm : m≤d00)
    (h01 : 0<d01) (h10 : 0<d10) (h11 : 0<d11) : m+3≤d := by
  omega

#print axioms mismatch_zero
#print axioms outer_eigenvalues
#print axioms matching_product
#print axioms idempotent_11
#print axioms components_disjoint
#print axioms no_return_to_00
#print axioms rank_obstruction
#print axioms dim_three_cases
#print axioms annihilator_dimension_bound

end CriticalPeirceAgent7
