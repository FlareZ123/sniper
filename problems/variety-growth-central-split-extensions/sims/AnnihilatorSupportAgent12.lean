import Std

namespace Agent12

/-- The two-sided annihilator is exactly what makes multiplication of lifts independent
    of their representatives. No associativity is assumed. -/
theorem lift_product {A : Type} [Add A] [Zero A] [Mul A]
    (add_mul : ∀ a b c : A, (a + b) * c = a*c + b*c)
    (mul_add : ∀ a b c : A, a * (b + c) = a*b + a*c)
    (add_zero : ∀ a : A, a + 0 = a)
    (a b z w : A)
    (hz : ∀ x : A, z*x = 0) (hw : ∀ x : A, x*w = 0) :
    (a+z)*(b+w) = a*b := by
  rw [add_mul, hz, add_zero, mul_add, hw, add_zero]

/-- A list of terms vanishing at a point has zero sum there. -/
theorem sum_zero_of_forall {I V : Type} [Add V] [Zero V]
    (zero_add : ∀ x : V, 0+x=x) (L : List I) (f : I → V)
    (h : ∀ j ∈ L, f j = 0) : (L.map f).sum = 0 := by
  induction L with
  | nil => rfl
  | cons j L ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h j (by simp), ih (fun i hi => h i (by simp [hi])), zero_add]

/-- A distinct index list and a diagonal evaluation array give an exact coefficient
    recovery map. The proof uses only a two-sided additive identity. -/
theorem diagonal_sum {I V : Type} [DecidableEq I] [Add V] [Zero V]
    (zero_add : ∀ x : V, 0+x=x) (add_zero : ∀ x : V, x+0=x)
    (L : List I) (nodup : L.Nodup) (i : I) (hi : i ∈ L) (f : I → V)
    (h : ∀ j ∈ L, j ≠ i → f j = 0) : (L.map f).sum = f i := by
  induction L with
  | nil => simp at hi
  | cons j L ih =>
    have hn := List.nodup_cons.mp nodup
    simp only [List.map_cons, List.sum_cons]
    by_cases e : j = i
    · subst j
      have hz : (L.map f).sum = 0 := sum_zero_of_forall zero_add L f
        (fun k hk => h k (by simp [hk]) (fun ek => hn.1 (ek ▸ hk)))
      rw [hz, add_zero]
    · have htail : i ∈ L := by simpa [e, Ne.symm e] using hi
      rw [h j (by simp) e, zero_add]
      exact ih hn.2 htail (fun k hk => h k (by simp [hk]))

/-- Binary coefficient combinations of nonzero, disjointly detectable functions
    are injective. This is the lower-bound step for arbitrary finite additive groups. -/
theorem binary_independence {I X V : Type} [DecidableEq I] [Add V] [Zero V]
    (zero_add : ∀ x : V, 0+x=x) (add_zero : ∀ x : V, x+0=x)
    (L : List I) (nodup : L.Nodup) (covers : ∀ i : I, i ∈ L)
    (f : I → X → V) (test : I → X)
    (off : ∀ i j : I, j ≠ i → f j (test i) = 0)
    (diag : ∀ i : I, f i (test i) ≠ 0) :
    Function.Injective (fun c : I → Bool => fun x : X =>
      (L.map (fun j => if c j then f j x else 0)).sum) := by
  intro a b hab
  funext i
  have ev (c : I → Bool) :
      (L.map (fun j => if c j then f j (test i) else 0)).sum =
        (if c i then f i (test i) else 0) := by
    apply diagonal_sum zero_add add_zero L nodup i (covers i)
    intro j _ hj
    simp [off i j hj]
  have he := congrFun hab (test i)
  change (L.map (fun j => if a j then f j (test i) else 0)).sum =
    (L.map (fun j => if b j then f j (test i) else 0)).sum at he
  rw [ev a, ev b] at he
  cases ha : a i <;> cases hb : b i
  · rfl
  · exact False.elim (diag i (by simpa [ha, hb] using he.symm))
  · exact False.elim (diag i (by simpa [ha, hb] using he))
  · rfl

/-- Pair-supported products can only interact with a two-component test when both
    chosen indices lie on that test. For distinct indices this pins the unordered pair. -/
theorem unordered_pair_pin {I : Type} (a b c d : I)
    (hab : a ≠ b) (hcd : c ≠ d)
    (hc : c = a ∨ c = b) (hd : d = a ∨ d = b) :
    (c = a ∧ d = b) ∨ (c = b ∧ d = a) := by
  rcases hc with rfl | rfl <;> rcases hd with rfl | rfl <;> simp_all

/-- An active-null product test isolates its variable as well as its active label. -/
theorem pair_index_pin {I J : Type} (a c : I) (l m : J)
    (h : ¬ (a ≠ c ∨ l ≠ m)) : (a,l) = (c,m) := by
  simp_all

#print axioms lift_product
#print axioms sum_zero_of_forall
#print axioms diagonal_sum
#print axioms binary_independence
#print axioms unordered_pair_pin
#print axioms pair_index_pin

end Agent12
