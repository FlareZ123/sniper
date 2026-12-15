import Std

/-! Abstract finite signed coefficient proof for the private-mask lemma.
The ambient finite group is represented by its carrier and addition operation;
only cancellation at the distinguished term is needed. The supplied
`q_A(a)=1+beta(a)` and `q_(A\a)(0)=1` are the group-algebra premises. -/
namespace PrivateMask

abbrev F := Fin 3

def coeff [DecidableEq G] (t : G) : List (G × F) → F
  | [] => 0
  | (x,w)::xs => (if x = t then w else 0) + coeff t xs

def shift (add : G → G → G) (a : G) (xs : List (G × F)) : List (G × F) :=
  xs.map (fun p => (add a p.1, -p.2))

def signed (add : G → G → G) (zero : G) : List G → List (G × F)
  | [] => [(zero,1)]
  | a::as => let l := signed add zero as; l ++ shift add a l

theorem add_assoc3 : ∀ x y z : F, x+(y+z)=(x+y)+z := by decide

theorem coeff_append [DecidableEq G] (t : G) (l r : List (G × F)) :
    coeff t (l ++ r) = coeff t l + coeff t r := by
  induction l with
  | nil => simp [coeff]
  | cons p l ih =>
    rcases p with ⟨x,w⟩
    simp only [List.cons_append, coeff, ih]
    exact add_assoc3 _ _ _

theorem neg_zero3 : -(0:F) = 0 := by decide

theorem neg_add : ∀ x y : F, -(x+y) = -x + -y := by decide

theorem coeff_shift [DecidableEq G] (add : G → G → G) (zero a : G)
    (cancel : ∀ x, add a x = a ↔ x = zero) (l : List (G × F)) :
    coeff a (shift add a l) = -coeff zero l := by
  induction l with
  | nil => simp [shift, coeff, neg_zero3]
  | cons p l ih =>
    rcases p with ⟨x,w⟩
    simp only [shift, List.map_cons, coeff]
    rw [show (List.map (fun p : G × F => (add a p.1, -p.2)) l) = shift add a l from rfl, ih]
    rw [neg_add]
    by_cases h : x = zero
    · subst x
      have h2 := (cancel zero).2 rfl
      simp [h2]
    · have h2 : add a x ≠ a := fun e => h ((cancel x).1 e)
      simp [h,h2,neg_zero3]

theorem coeff_nonzero [DecidableEq G] (t : G) (l : List (G × F)) :
    coeff t l ≠ 0 → ∃ p ∈ l, p.1 = t := by
  induction l with
  | nil => simp [coeff]
  | cons p l ih =>
    rcases p with ⟨x,w⟩
    intro h
    by_cases he : x = t
    · exact ⟨(x,w), by simp, he⟩
    · have htail : coeff t l ≠ 0 := by
        simpa [coeff, he] using h
      obtain ⟨q,hq,hqt⟩ := ih htail
      exact ⟨q, by simp [hq], hqt⟩

theorem scalar_recover : ∀ f b : F, f + -(1:F) = 1+b → f = 2+b := by decide

theorem scalar_nonzero : ∀ b : F, b ≠ 1 → 2+b ≠ 0 := by decide

/-- The nonempty-mask witness is expressed as membership in the exact signed
subset enumeration of the remaining list. Since a≠zero, the empty mask
cannot supply it. -/
theorem private_mask [DecidableEq G] (add : G → G → G) (zero a : G)
    (cancel : ∀ x, add a x = a ↔ x = zero) (as : List G) (b : F)
    (q0 : coeff zero (signed add zero as) = 1)
    (qa : coeff a (signed add zero (a::as)) = 1+b)
    (hb : b ≠ 1) :
    ∃ p ∈ signed add zero as, p.1 = a := by
  rw [signed, coeff_append, coeff_shift add zero a cancel, q0] at qa
  have h := scalar_recover _ _ qa
  apply coeff_nonzero
  rw [h]
  exact scalar_nonzero b hb

/-- The coefficient of the private masks is known even if there is more
than one such mask. -/
theorem private_signed_sum [DecidableEq G] (add : G → G → G) (zero a : G)
    (cancel : ∀ x, add a x = a ↔ x = zero) (as : List G) (b : F)
    (q0 : coeff zero (signed add zero as) = 1)
    (qa : coeff a (signed add zero (a::as)) = 1+b) :
    coeff a (signed add zero as) = 2+b := by
  rw [signed, coeff_append, coeff_shift add zero a cancel, q0] at qa
  exact scalar_recover _ _ qa

/-- A proper nonempty projected zero block of the complement of the
removed pair must lift to the scalar one: zero is forbidden directly,
two is forbidden after adjoining that pair. -/
theorem forced_one : ∀ x : F, x ≠ 0 → x + 1 ≠ 0 → x = 1 := by decide

theorem no_split_one : ∀ x y : F, x ≠ 0 → x+1 ≠ 0 → y ≠ 0 → y+1 ≠ 0 → x+y ≠ 1 := by decide

theorem complement_one : ∀ x : F, x=1 → (2:F)+(-x)=1 := by decide

#print axioms private_mask
#print axioms private_signed_sum
#print axioms forced_one
#print axioms no_split_one
#print axioms complement_one
end PrivateMask
