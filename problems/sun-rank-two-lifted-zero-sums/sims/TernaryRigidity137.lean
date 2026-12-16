import Std

namespace TernaryRigidity137
abbrev F3 := Fin 3

def signed (a : F3) : Int := if a.val = 2 then -1 else Int.ofNat a.val

def carry (a b : F3) : F3 := Fin.ofNat 3 (((signed a + signed b - signed (a+b)) / 3) % 3).toNat

theorem carry_identity : ∀ a b : F3, carry a b = -(a*b*(a+b)) := by decide

theorem carry_difference : ∀ a b : F3, carry a b - carry a (-b) = a*a*b := by decide

theorem product_nonzero : ∀ a b : F3, a ≠ 0 → b ≠ 0 → a*a*b ≠ 0 := by decide

theorem product_zero_left : ∀ a : F3, 0*0*a = 0 := by decide

theorem product_zero_right : ∀ a : F3, a*a*0 = 0 := by decide

def vcarry {ι : Type} (x y : ι → F3) : ι → F3 := fun i => carry (x i) (y i)
def vneg {ι : Type} (x : ι → F3) : ι → F3 := fun i => -(x i)
def vsub {ι : Type} (x y : ι → F3) : ι → F3 := fun i => x i - y i
def projection {ι : Type} (x y : ι → F3) : ι → F3 := fun i => x i * x i * y i

theorem carry_closed_to_projection {ι : Type} (K : (ι → F3) → Prop)
    (neg_closed : ∀ x, K x → K (vneg x))
    (sub_closed : ∀ x y, K x → K y → K (vsub x y))
    (carry_closed : ∀ x y, K x → K y → K (vcarry x y)) :
    ∀ x y, K x → K y → K (projection x y) := by
  intro x y hx hy
  have h := sub_closed (vcarry x y) (vcarry x (vneg y))
    (carry_closed x y hx hy) (carry_closed x (vneg y) hx (neg_closed y hy))
  have he : vsub (vcarry x y) (vcarry x (vneg y)) = projection x y := by
    funext i
    exact carry_difference (x i) (y i)
  exact he ▸ h

-- J are independent pivot positions and N are nonbasis positions. Each
-- fundamental relation is supported at its own nonbasis position and
-- has nonempty support on the pivots.
theorem distinct_fundamental_pivot_supports {d q : Nat}
    (K : (Fin d ⊕ Fin q → F3) → Prop)
    (rel : Fin q → (Fin d ⊕ Fin q → F3))
    (projection_closed : ∀ x y, K x → K y → K (projection x y))
    (pivot_independent : ∀ x, K x → (∀ j, x (Sum.inr j) = 0) → ∀ i, x (Sum.inl i) = 0)
    (relations : ∀ j, K (rel j))
    (fundamental : ∀ j k, j ≠ k → rel j (Sum.inr k) = 0) :
    ∀ j k, j ≠ k → ∀ i, rel j (Sum.inl i) ≠ 0 → rel k (Sum.inl i) = 0 := by
  intro j k hjk i hji
  have h := projection_closed (rel j) (rel k) (relations j) (relations k)
  have hzero : ∀ l, projection (rel j) (rel k) (Sum.inr l) = 0 := by
    intro l
    by_cases hjl : j = l
    · have hkl : k ≠ l := by intro e; exact hjk (hjl.trans e.symm)
      simp only [projection, fundamental k l hkl]
      exact product_zero_right _
    · simp only [projection, fundamental j l hjl]
      exact product_zero_left _
  have hz := pivot_independent (projection (rel j) (rel k)) h hzero i
  by_cases hki : rel k (Sum.inl i) = 0
  · exact hki
  · exact False.elim (product_nonzero _ _ hji hki hz)

theorem fin_injection_bound {q d : Nat} (f : Fin q → Fin d) (hf : Function.Injective f) : q ≤ d := by
  have hn : (List.map f (List.finRange q)).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    apply (List.nodup_finRange q).imp
    intro a b hab he
    exact hab (hf he)
  have hs : List.map f (List.finRange q) ⊆ List.finRange d := by
    intro i hi
    exact List.mem_finRange i
  have h := hn.length_le_of_subset hs
  simpa using h

theorem signed_kernel_length_bound {d q : Nat}
    (K : (Fin d ⊕ Fin q → F3) → Prop)
    (rel : Fin q → (Fin d ⊕ Fin q → F3))
    (neg_closed : ∀ x, K x → K (vneg x))
    (sub_closed : ∀ x y, K x → K y → K (vsub x y))
    (carry_closed : ∀ x y, K x → K y → K (vcarry x y))
    (pivot_independent : ∀ x, K x → (∀ j, x (Sum.inr j) = 0) → ∀ i, x (Sum.inl i) = 0)
    (relations : ∀ j, K (rel j))
    (fundamental : ∀ j k, j ≠ k → rel j (Sum.inr k) = 0)
    (nonempty_pivot_support : ∀ j, ∃ i, rel j (Sum.inl i) ≠ 0) : d+q ≤ 2*d := by
  classical
  let f : Fin q → Fin d := fun j => Classical.choose (nonempty_pivot_support j)
  have hf : ∀ j, rel j (Sum.inl (f j)) ≠ 0 := fun j => Classical.choose_spec (nonempty_pivot_support j)
  have hinj : Function.Injective f := by
    intro j k he
    by_cases hne : j = k
    · exact hne
    · have h := distinct_fundamental_pivot_supports K rel
        (carry_closed_to_projection K neg_closed sub_closed carry_closed)
        pivot_independent relations fundamental j k hne (f j) (hf j)
      exact False.elim (hf k (he ▸ h))
  have h := fin_injection_bound f hinj
  omega

#print axioms carry_identity
#print axioms carry_difference
#print axioms distinct_fundamental_pivot_supports
#print axioms signed_kernel_length_bound
end TernaryRigidity137
