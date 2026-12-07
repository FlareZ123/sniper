import Std

/- Arithmetic/valuation core of the square AU irreducible-head rigidity theorem.
   No linear-algebra or finite-field theorem is imported or claimed formalized. -/
namespace AUValuation15

-- A four-point toric valuation has additive half-weights.
def weights {A : Type} [DecidableEq A] (v : A → A → Int) (a b c : A) (i : A) : Int :=
  if i = a then v a b + v a c - v b c
  else if i = b then v a b + v b c - v a c
  else v i a + v i b - v a b

theorem weightPair {A : Type} [DecidableEq A] (v : A → A → Int)
    (sym : ∀ i j, v i j = v j i)
    (tor : ∀ i j k l : A, i ≠ j → i ≠ k → i ≠ l → j ≠ k → j ≠ l → k ≠ l →
      v i j + v k l = v i k + v j l)
    (a b c : A) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (i j : A) (hij : i ≠ j) :
    weights v a b c i + weights v a b c j = 2 * v i j := by
  have ha : weights v a b c a = v a b + v a c - v b c := by simp [weights]
  have hb : weights v a b c b = v a b + v b c - v a c := by simp [weights, Ne.symm hab]
  have hh : ∀ x : A, x ≠ a → x ≠ b →
      v x a + v b c = v x b + v a c := by
    intro x hxa hxb
    by_cases hxc : x = c
    · subst x
      rw [sym c a, sym c b]
      omega
    · exact tor x a b c hxa hxb hxc hab hac hbc
  have hleft : ∀ x : A, x ≠ a → x ≠ b →
      weights v a b c a + weights v a b c x = 2 * v a x := by
    intro x hxa hxb
    have H := hh x hxa hxb
    have S := sym x a
    rw [ha]
    simp only [weights, ite_eq_right hxa, ite_eq_right hxb]
    omega
  have hright : ∀ x : A, x ≠ a → x ≠ b →
      weights v a b c b + weights v a b c x = 2 * v b x := by
    intro x hxa hxb
    have H := hh x hxa hxb
    have S := sym x b
    rw [hb]
    simp only [weights, ite_eq_right hxa, ite_eq_right hxb]
    omega
  by_cases hia : i = a
  · subst i
    by_cases hjb : j = b
    · subst j
      rw [ha, hb]
      omega
    · exact hleft j (Ne.symm hij) hjb
  by_cases hib : i = b
  · subst i
    by_cases hja : j = a
    · subst j
      rw [ha, hb, sym b a]
      omega
    · exact hright j hja (Ne.symm hij)
  by_cases hja : j = a
  · subst j
    have H := hleft i hia hib
    have S := sym i a
    omega
  by_cases hjb : j = b
  · subst j
    have H := hright i hia hib
    have S := sym i b
    omega
  · have H1 := tor i j a b hij hia hib hja hjb hab
    have H2 := tor i j b a hij hib hia hjb hja (Ne.symm hab)
    have S := sym b a
    simp only [weights, ite_eq_right hia, ite_eq_right hib, ite_eq_right hja, ite_eq_right hjb]
    omega

-- Nonnegative weights with a zero pair have no half-integer part.
theorem positiveEven {A : Type} (s : A → Int) (v : A → A → Int)
    (pair : ∀ i j, i ≠ j → s i + s j = 2 * v i j)
    (nonneg : ∀ i, 0 ≤ s i) (a b : A) (hab : a ≠ b)
    (zero : v a b = 0) : ∀ i, ∃ t : Int, 0 ≤ t ∧ s i = 2*t := by
  have H := pair a b hab
  have Ha := nonneg a
  have Hb := nonneg b
  have Sa : s a = 0 := by omega
  intro i
  by_cases h : i = a
  · subst i
    exact ⟨0, by omega, by omega⟩
  · have H2 := pair i a h
    have Hi := nonneg i
    exact ⟨v i a, by omega, by omega⟩

-- A negative index is unique, and all other weights are at least its magnitude.
theorem negativeUnique {A : Type} (s : A → Int) (v : A → A → Int)
    (pair : ∀ i j, i ≠ j → s i + s j = 2 * v i j)
    (nonneg : ∀ i j, i ≠ j → 0 ≤ v i j) (a : A) (_ha : s a < 0) :
    ∀ i, i ≠ a → -s a ≤ s i := by
  intro i hi
  have H := pair i a hi
  have H2 := nonneg i a hi
  omega

theorem sumLower (l : List Int) (a : Int) (h : ∀ b ∈ l, a ≤ b) :
    a * (l.length : Int) ≤ l.sum := by
  induction l with
  | nil => simp
  | cons b l ih =>
    have hb := h b (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, Int.natCast_add, Int.natCast_one, List.sum_cons, Int.mul_add, Int.mul_one]
    omega

theorem sumEquality (l : List Int) (a : Int) (h : ∀ b ∈ l, a ≤ b)
    (eq : l.sum = a * (l.length : Int)) : ∀ b ∈ l, b = a := by
  induction l with
  | nil => simp
  | cons b l ih =>
    have hb := h b (by simp)
    have ht : ∀ x ∈ l, a ≤ x := fun x hx => h x (by simp [hx])
    have H := sumLower l a ht
    simp only [List.length_cons, Int.natCast_add, Int.natCast_one, List.sum_cons, Int.mul_add, Int.mul_one] at eq
    have he : b = a := by omega
    have he2 : l.sum = a * (l.length : Int) := by omega
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · simpa [hx] using he
    · exact ih ht he2 x hx

-- The degree budget n-2 forces the unique saturated negative orbit.
-- l contains n-1 nonexceptional doubled weights, a is magnitude of the
-- negative weight and d is the degree of the irreducible polynomial factor.
theorem saturatedNegative (l : List Int) (a d : Int)
    (len : 2 ≤ l.length) (ha : 1 ≤ a) (hd : 1 ≤ d)
    (h : ∀ b ∈ l, a ≤ b)
    (budget : d * (l.sum - a) ≤ (l.length : Int) - 1) :
    a = 1 ∧ d = 1 ∧ ∀ b ∈ l, b = 1 := by
  have L := sumLower l a h
  let m : Int := (l.length : Int) - 1
  have hm : 1 ≤ m := by dsimp [m]; omega
  have hl : (l.length : Int) = m + 1 := by dsimp [m]; omega
  rw [hl, Int.mul_add, Int.mul_one] at L
  have hma : m ≤ a*m := by
    have H := Int.mul_le_mul_of_nonneg_right ha (show 0 ≤ m by omega)
    simpa using H
  have H : m ≤ l.sum - a := by omega
  have Hb : l.sum - a ≤ d * (l.sum - a) := by
    have HH := Int.mul_le_mul_of_nonneg_right hd (show 0 ≤ l.sum - a by omega)
    simpa using HH
  change d * (l.sum - a) ≤ m at budget
  have eqs : l.sum - a = m := by omega
  have ea : a = 1 := by
    by_cases hn : a = 1
    · exact hn
    · have H2 : 2 ≤ a := by omega
      have H3 := Int.mul_le_mul_of_nonneg_right H2 (show 0 ≤ m by omega)
      omega
  have ed : d = 1 := by
    by_cases hn : d = 1
    · exact hn
    · have H2 : 2 ≤ d := by omega
      have H3 := Int.mul_le_mul_of_nonneg_right H2 (show 0 ≤ l.sum-a by omega)
      omega
  refine ⟨ea, ed, ?_⟩
  have el : l.sum = a * (l.length : Int) := by rw [ea, Int.one_mul, hl]; omega
  have he := sumEquality l a h el
  intro b hb
  rw [he b hb, ea]

-- Degree <= n-2 gives positive-factor degree (n-2)/2. Restriction to
-- a line spans at most d+1, strictly below n when n>=3.
theorem positiveSpanGap (n d q : Nat) (hn : 3 ≤ n) (hdeg : 2*d = n-2)
    (hq : n ≤ q+1) : d+1 < n ∧ d+1 < q+1 := by omega

#print axioms weightPair
#print axioms positiveEven
#print axioms negativeUnique
#print axioms sumLower
#print axioms sumEquality
#print axioms saturatedNegative
#print axioms positiveSpanGap
end AUValuation15
