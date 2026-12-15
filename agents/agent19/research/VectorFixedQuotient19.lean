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

#print axioms augmentationLine
#print axioms augmentationZero
#print axioms localTupleInjection
#print axioms localTupleLine
#print axioms normalizedCount
#print axioms countBound
end VectorFixedQuotient19
