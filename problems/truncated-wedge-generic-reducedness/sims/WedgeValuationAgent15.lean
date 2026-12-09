import Std

/-! Independent finite-sum and negative-degree separation certificate for the
    standard graded domain extension of Yuen's wedge theorem. The algebraic
    geometry facts (normalization, height-one localizations, functor and
    cotangent space) are proved/cited in the accompanying manuscript, not
    assumed to have been formalized here. -/
namespace WedgeValuationAgent15
open Lean.Grind
variable {K : Type} [Field K]

def closedAdd (P : K → Prop) : Prop :=
  P 0 ∧ (∀ x y, P x → P y → P (x+y)) ∧ (∀ x, P x → P (-x))

theorem sum_closed (P : K → Prop) (hP : closedAdd P) (xs : List K)
    (hx : ∀ x ∈ xs, P x) : P xs.sum := by
  induction xs with
  | nil => exact hP.1
  | cons x xs ih =>
    rw [List.sum_cons]
    exact hP.2.1 x xs.sum (hx x (by simp)) (ih (fun y hy => hx y (by simp [hy])))

theorem omitted_integral (P : K → Prop) (hP : closedAdd P)
    (a : K) (xs : List K) (hx : ∀ x ∈ xs, P x)
    (hzero : a + xs.sum = 0) : P a := by
  have ha : a = -xs.sum := by grind
  rw [ha]
  exact hP.2.2 _ (sum_closed P hP xs hx)

/-- The selected summand of a zero sum is in every test ring if all other
    summands are in the test ring whenever the selected one might not be. -/
theorem disjoint_poles {ι : Type} (P : ι → K → Prop)
    (hP : ∀ i, closedAdd (P i)) (a : K) (xs : List K)
    (hzero : a + xs.sum = 0)
    (hdisj : ∀ i, P i a ∨ (∀ x ∈ xs, P i x)) : ∀ i, P i a := by
  intro i
  rcases hdisj i with h | h
  · exact h
  · exact omitted_integral (P i) (hP i) a xs h hzero

/-- Abstract integral-degree filtration on the fraction field. `ord` is used
    only on nonzero arguments; zero is declared above every threshold. -/
structure DegreeOrder (K : Type) [Field K] where
  ord : K → Int
  one : ord 1 = 0
  mul : ∀ x y, x ≠ 0 → y ≠ 0 → ord (x*y) = ord x + ord y
  add : ∀ x y, x ≠ 0 → y ≠ 0 → x+y ≠ 0 → min (ord x) (ord y) ≤ ord (x+y)
  neg : ∀ x, x ≠ 0 → ord (-x) = ord x

def above (D : DegreeOrder K) (m : Int) (x : K) : Prop := x = 0 ∨ m ≤ D.ord x

theorem above_zero (D : DegreeOrder K) (m : Int) : above D m 0 := Or.inl rfl

theorem above_mono (D : DegreeOrder K) {m n : Int} (h : m ≤ n) {x : K}
    (hx : above D n x) : above D m x := by
  rcases hx with hx | hx
  · exact Or.inl hx
  · exact Or.inr (Int.le_trans h hx)

theorem above_add (D : DegreeOrder K) (m : Int) (x y : K)
    (hx : above D m x) (hy : above D m y) : above D m (x+y) := by
  by_cases hx0 : x = 0
  · subst x; simpa [show ∀ z : K, 0 + z = z by intro z; grind] using hy
  by_cases hy0 : y = 0
  · subst y; simpa [Semiring.add_zero] using hx
  by_cases hz : x+y = 0
  · exact Or.inl hz
  have h := D.add x y hx0 hy0 hz
  have hx' := hx.resolve_left hx0
  have hy' := hy.resolve_left hy0
  exact Or.inr (Int.le_trans (by omega) h)

theorem above_mul (D : DegreeOrder K) (m n : Int) (x y : K)
    (hx : above D m x) (hy : above D n y) : above D (m+n) (x*y) := by
  rcases hx with h | hx
  · subst x; exact Or.inl (Semiring.zero_mul y)
  rcases hy with h | hy
  · subst y; exact Or.inl (Semiring.mul_zero x)
  by_cases hx0 : x = 0
  · subst x; exact Or.inl (Semiring.zero_mul y)
  by_cases hy0 : y = 0
  · subst y; exact Or.inl (Semiring.mul_zero x)
  exact Or.inr (by rw [D.mul x y hx0 hy0]; omega)

theorem above_neg (D : DegreeOrder K) (m : Int) (x : K)
    (hx : above D m x) : above D m (-x) := by
  by_cases h : x = 0
  · subst x; exact Or.inl (by grind)
  exact Or.inr (by rw [D.neg x h]; exact hx.resolve_left h)

theorem above_closed (D : DegreeOrder K) (m : Int) : closedAdd (above D m) :=
  ⟨above_zero D m, above_add D m, above_neg D m⟩

-- Horner evaluation of all lower coefficients of a monic polynomial.
def lowerEval (x : K) : List K → K
  | [] => 0
  | c::cs => c + x * lowerEval x cs

theorem lowerEval_bound (D : DegreeOrder K) (x : K) (hd : D.ord x < 0)
    (cs : List K) (hc : ∀ c ∈ cs, above D 0 c) :
    above D (((cs.length : Int)-1) * D.ord x) (lowerEval x cs) := by
  induction cs with
  | nil => exact Or.inl rfl
  | cons c cs ih =>
    have ht := ih (fun y hy => hc y (by simp [hy]))
    have hx : above D (D.ord x) x := Or.inr (Int.le_refl _)
    have hmul := above_mul D _ _ x (lowerEval x cs) hx ht
    have he : D.ord x + (((cs.length : Int)-1) * D.ord x) = (cs.length : Int)*D.ord x := by
      rw [Int.sub_mul, Int.one_mul]; omega
    rw [he] at hmul
    have hc' : above D ((cs.length : Int)*D.ord x) c :=
      above_mono D (Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)) (hc c (by simp))
    have hh := above_add D _ c (x * lowerEval x cs) hc' hmul
    simpa [lowerEval, Int.natCast_succ] using hh

theorem power_nonzero (x : K) (hx : x ≠ 0) (n : Nat) : x^n ≠ 0 := by
  induction n with
  | zero => rw [Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ]
    intro h
    exact (Field.of_mul_eq_zero h).elim ih hx

theorem power_order (D : DegreeOrder K) (x : K) (hx : x ≠ 0) (n : Nat) :
    D.ord (x^n) = (n : Int) * D.ord x := by
  induction n with
  | zero => rw [Semiring.pow_zero,D.one]; simp
  | succ n ih =>
    rw [Semiring.pow_succ,D.mul _ _ (power_nonzero x hx n) hx,ih]
    simp [Int.natCast_succ, Int.add_mul]

/-- No element of strictly negative order can satisfy a monic relation whose
    lower coefficients have nonnegative order. The list includes every lower
    coefficient, including zeros. In a graded domain take the order to be the
    minimum homogeneous degree, extended to the fraction field. -/
theorem negative_not_integral (D : DegreeOrder K) (x : K) (hx : x ≠ 0)
    (hd : D.ord x < 0) (cs : List K) (hc : ∀ c ∈ cs, above D 0 c) :
    x^cs.length + lowerEval x cs ≠ 0 := by
  intro hz
  have hlow := lowerEval_bound D x hd cs hc
  have hneg := above_neg D _ _ hlow
  have he : x^cs.length = -lowerEval x cs := by grind
  rw [← he] at hneg
  have hh := hneg.resolve_left (power_nonzero x hx cs.length)
  rw [power_order D x hx] at hh
  rw [Int.sub_mul, Int.one_mul] at hh
  omega

/-- Combined separation: any candidate rational summand of negative degree
    with disjoint possible poles must vanish, once the intersection of the
    test rings is known to consist of integral elements. -/
theorem negative_disjoint_pole_zero {ι : Type} (P : ι → K → Prop)
    (hP : ∀ i, closedAdd (P i)) (D : DegreeOrder K)
    (a : K) (xs : List K) (hzero : a + xs.sum = 0)
    (hdisj : ∀ i, P i a ∨ (∀ x ∈ xs, P i x))
    (hintegral : (∀ i, P i a) → ∃ cs : List K,
      (∀ c ∈ cs, above D 0 c) ∧ a^cs.length + lowerEval a cs = 0)
    (hneg : a ≠ 0 → D.ord a < 0) : a = 0 := by
  by_cases hn : a = 0
  · exact hn
  exfalso
  obtain ⟨cs,hcs,he⟩ := hintegral (disjoint_poles P hP a xs hzero hdisj)
  exact negative_not_integral D a hn (hneg hn) cs hcs he

#print axioms disjoint_poles
#print axioms negative_not_integral
#print axioms negative_disjoint_pole_zero
end WedgeValuationAgent15
