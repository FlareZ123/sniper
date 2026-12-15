import Std

/-! Finite-field and integer parts of Agent19's fixed-quotient length-one
stratum theorem.  The group-ring and group-theoretic identifications are
analytic in the companion manuscript.  `Fin 3` is the literal field of
residues modulo three; no external enumeration is an assumption. -/
namespace VectorFixedQuotient19

abbrev F3 := Fin 3

private theorem scalarCancel : forall a b x y : F3,
    a ≠ 0 → a * x = b * y → x = (a * b) * y := by decide

private theorem cancelRight : forall a x y : F3,
    a ≠ 0 → x * a = y * a → x = y := by decide

private theorem nonzeroTimesZero : forall a x : F3,
    a ≠ 0 → a * x = 0 → x = 0 := by decide

/-- Coefficients of a nonzero quadratic generator force every first
    augmentation direction to lie on one line.  `coord` can be any
    coordinate system for the first augmentation quotient. -/
theorem augmentationLine {ι coord : Type} (alpha : ι → ι → F3)
    (t : ι → coord → F3) (j b : ι) (hne : alpha j b ≠ 0)
    (hs : ∀ i c, alpha j b * t i c = alpha i b * t j c) :
    ∀ i c, t i c = (alpha j b * alpha i b) * t j c := by
  intro i c
  exact scalarCancel _ _ _ _ hne (hs i c)

/-- If all quadratic generator coefficients vanish, the 3-generator
    relation forces every first augmentation direction to vanish. -/
theorem augmentationZero {ι coord : Type} (alpha3 : F3)
    (t : ι → coord → F3) (hne : alpha3 ≠ 0)
    (hs : ∀ i c, alpha3 * t i c = 0) : ∀ i c, t i c = 0 := by
  intro i c
  exact nonzeroTimesZero _ _ hne (hs i c)

/-- For a fixed lift u of the one-dimensional L, b_i is the action
    difference modulo Z. The pair equations determine the entire
    coefficient tuple from a single coordinate whenever b_j ≠ 0. -/
theorem localTupleInjection {ι coord : Type} (b : ι → coord → F3)
    (j : ι) (c : coord) (hne : b j c ≠ 0)
    (f g : ι → F3)
    (hf : ∀ i, f j * b i c = f i * b j c)
    (hg : ∀ i, g j * b i c = g i * b j c)
    (heq : f j = g j) : f = g := by
  funext i
  apply cancelRight (b j c) (f i) (g i) hne
  calc
    f i * b j c = f j * b i c := (hf i).symm
    _ = g j * b i c := by rw [heq]
    _ = g i * b j c := hg i

/-- Explicit proportionality of any compatible tuple, without assuming
    the entire matrix has rank one. -/
theorem localTupleLine {ι coord : Type} (b : ι → coord → F3)
    (j : ι) (c : coord) (hne : b j c ≠ 0) (f : ι → F3)
    (hf : ∀ i, f j * b i c = f i * b j c) :
    ∀ i, f i = (b j c * f j) * b i c := by
  intro i
  have hcomm : ∀ a z : F3, a*z = z*a := by decide
  apply scalarCancel (b j c) (f j) (f i) (b i c) hne
  rw [hcomm (b j c) (f i)]
  exact (hf i).symm

/-- Three translation-orbit cosets, each with 0,1 or 3 primitive
    subgroups per stratum; the base coset is occupied. -/
theorem normalizedCount (a b c : Nat)
    (ha : a = 1 ∨ a = 3)
    (hb : b = 0 ∨ b = 1 ∨ b = 3)
    (hc : c = 0 ∨ c = 1 ∨ c = 3) :
    1 ≤ a+b+c ∧ a+b+c ≤ 9 ∧ a+b+c ≠ 8 := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
    rcases hc with rfl | rfl | rfl <;> decide

/-- Numerical implication: if q > 0 and the primitive count is the
    exact normalized count times 3^(q-1), it is at most 3^(q+1). -/
theorem countBound (q a b c : Nat) (hq : 0 < q)
    (ha : a = 1 ∨ a = 3)
    (hb : b = 0 ∨ b = 1 ∨ b = 3)
    (hc : c = 0 ∨ c = 1 ∨ c = 3) :
    3^(q-1) * (a+b+c) ≤ 3^(q+1) := by
  have h := (normalizedCount a b c ha hb hc).2.1
  cases q with
  | zero => exact (Nat.not_lt_zero 0 hq).elim
  | succ q =>
    simp only [Nat.succ_sub_one]
    rw [show q.succ + 1 = q + 2 from rfl, Nat.pow_add]
    exact Nat.mul_le_mul_left _ h

/-- Symmetry makes the quadratic coefficients a single rank-one matrix. -/
theorem quadraticRankOne {ι : Type} (alpha : ι → ι → F3)
    (lam : ι → F3) (j : ι)
    (hs : ∀ i b, alpha i b = alpha b i)
    (hl : ∀ i b, alpha i b = lam i * alpha j b) :
    ∀ i b, alpha i b = (lam i * lam b) * alpha j j := by
  have hm : ∀ a b c : F3, a * (b * c) = (a*b)*c := by decide
  intro i b
  calc
    alpha i b = lam i * alpha j b := hl i b
    _ = lam i * alpha b j := by rw [hs j b]
    _ = lam i * (lam b * alpha j j) := by rw [hl b j]
    _ = (lam i * lam b) * alpha j j := hm _ _ _

/-- Every local compatible tuple on the line satisfies the cube constraint. -/
theorem rootLine : ∀ s lam : F3, (s*lam)*(lam*lam+2) = 0 := by decide

/-- A determinant whose order divides three in F3 is one. -/
theorem determinantOrderThree : ∀ d : F3, d*d*d = 1 → d = 1 := by decide

/-- In a two-dimensional Jordan basis, the alternating form on (k,xk)
    is the coefficient of the form times the square of the top coordinate. -/
def wedge (a b c d : F3) : F3 := a*d + 2*(b*c)

theorem alternatingSquare : ∀ a b scale : F3,
    scale * wedge a b 0 a = scale*(a*a) := by decide

/-- The nontrivial Jordan action preserves the scalar bracket. -/
theorem shearPreservesWedge : ∀ a b c d : F3,
    wedge a (a+b) c (c+d) = wedge a b c d := by decide

/-- A rank-one local pair system has exactly the parametrized solutions. -/
theorem pairLineIff {ι : Type} (lam f : ι → F3) (j : ι)
    (hj : lam j = 1) :
    (∀ i, f j * lam i = f i * lam j) ↔ (∀ i, f i = f j * lam i) := by
  have h : ∀ a : F3, a*1 = a := by decide
  constructor
  · intro hp i
    have hi := hp i
    rw [hj, h] at hi
    exact hi.symm
  · intro hp i
    rw [hj, h]
    exact (hp i).symm

def rootCount (a b : F3) : Nat :=
    ([0, 1, 2] : List F3).countP (fun t => decide (a*t+b*(t*t) = 0))

/-- Exact number of roots of the scalar quadratic, including the zero root. -/
theorem quadraticRootCount : ∀ a b : F3,
    rootCount a b =
      if a = 0 ∧ b = 0 then 3 else if a ≠ 0 ∧ b ≠ 0 then 2 else 1 := by decide

/-- Once every occupied stratum has multiplicity three, the only possible
    total counts are 3^q, 2*3^q, and 3^(q+1). -/
theorem exactCount (q a : Nat) (ha : a = 1 ∨ a = 2 ∨ a = 3) :
    a*3^q = 3^q ∨ a*3^q = 2*3^q ∨ a*3^q = 3^(q+1) := by
  rcases ha with rfl | rfl | rfl
  · exact Or.inl (Nat.one_mul _)
  · exact Or.inr (Or.inl rfl)
  · apply Or.inr; apply Or.inr
    rw [Nat.pow_succ, Nat.mul_comm]

#print axioms quadraticRankOne
#print axioms rootLine
#print axioms determinantOrderThree
#print axioms alternatingSquare
#print axioms shearPreservesWedge
#print axioms pairLineIff
#print axioms quadraticRootCount
#print axioms exactCount
#print axioms augmentationLine
#print axioms augmentationZero
#print axioms localTupleInjection
#print axioms localTupleLine
#print axioms normalizedCount
#print axioms countBound
end VectorFixedQuotient19
