import Std

/- Discrete core of the retained-rank and projected marked-word reduction.
   Graph/Fourier arguments and QF_BV exclusion remain separate. -/
namespace ProjectedWord85

def rankSum (x y z : Nat) : Prop :=
  if x = y then z <= x else z = max x y

theorem rankSum_transport (f : Nat -> Nat)
    (strict : ∀ a b, a < b -> f a < f b) (x y z : Nat) :
    rankSum x y z ↔ rankSum (f x) (f y) (f z) := by
  have inj : ∀ a b, f a = f b -> a = b := by
    intro a b h
    by_cases hn : a = b
    · exact hn
    · rcases Nat.lt_or_gt_of_ne hn with hlt | hgt
      · have h' := strict a b hlt; omega
      · have h' := strict b a hgt; omega
  have leiff : ∀ a b, f a <= f b ↔ a <= b := by
    intro a b
    constructor
    · intro h
      by_cases hn : a <= b
      · exact hn
      · have h' := strict b a (by omega)
        omega
    · intro h
      rcases Nat.lt_or_eq_of_le h with hlt | heq
      · exact Nat.le_of_lt (strict a b hlt)
      · rw [heq]; omega
  by_cases h : x = y
  · subst y
    simp [rankSum, leiff]
  · have hh : f x ≠ f y := fun h' => h (inj x y h')
    simp only [rankSum, h, hh, ite_false]
    rcases Nat.lt_or_gt_of_ne h with hlt | hgt
    · rw [Nat.max_eq_right (Nat.le_of_lt hlt), Nat.max_eq_right (Nat.le_of_lt (strict x y hlt))]
      constructor
      · intro e; rw [e]
      · exact inj z y
    · rw [Nat.max_eq_left (Nat.le_of_lt hgt), Nat.max_eq_left (Nat.le_of_lt (strict y x hgt))]
      constructor
      · intro e; rw [e]
      · exact inj z x

-- A marked list admits removal of one marked letter, preserving all other
-- letters in their original order and losing exactly one degree.
theorem remove_marked {α : Type} (mark : α -> Bool) (xs : List α)
    (h : xs.any mark = true) :
    ∃ a pre post, xs = pre ++ a :: post ∧ mark a = true ∧
      (pre ++ post).length + 1 = xs.length := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.any_cons, Bool.or_eq_true] at h
    rcases h with hx | hs
    · refine ⟨x, [], xs, ?_, hx, ?_⟩ <;> simp
    · obtain ⟨a, pre, post, he, hm, hl⟩ := ih hs
      refine ⟨a, x :: pre, post, ?_, hm, ?_⟩
      · simp [he]
      · simp only [List.cons_append, List.length_cons]
        omega

-- Abstract exact marked min-plus formula. The two lifting/removal hypotheses
-- are the Fourier word facts: appending a unit letter realizes the target,
-- and removing one unit letter from a shortest word gives a projected prefix.
theorem marked_min_plus {α : Type} (firstUnit : α -> Prop)
    (sumRel : α -> α -> α -> Prop) (G U : α -> Nat) (m : α)
    (lift : ∀ a b, firstUnit a -> sumRel a b m -> U m <= G b + 1)
    (remove : ∃ a b, firstUnit a ∧ sumRel a b m ∧ G b + 1 <= U m) :
    ∃ a b, firstUnit a ∧ sumRel a b m ∧ U m = G b + 1 := by
  obtain ⟨a,b,ha,hb,h⟩ := remove
  exact ⟨a,b,ha,hb,Nat.le_antisymm (lift a b ha hb) h⟩

-- If a two-copy orbit product reaches every lower rank, upper bounds persist
-- when arbitrary actual ranks are retained in increasing order.
theorem retained_two_copy (f : Nat -> Nat)
    (strict : ∀ a b, a < b -> f a < f b) (j r : Nat) (h : r <= j) :
    rankSum (f j) (f j) (f r) := by
  have hr : f r <= f j := by
    rcases Nat.lt_or_eq_of_le h with hlt | heq
    · exact Nat.le_of_lt (strict r j hlt)
    · rw [heq]; omega
  simpa [rankSum] using hr

-- All required residue pair comparisons involve nonprincipal labels.
-- Refinement of a residue equivalence relation preserves unordered pairs.
def pairEq {α : Type} (rel : α -> α -> Prop) (a b c d : α) : Prop :=
  (rel a c ∧ rel b d) ∨ (rel a d ∧ rel b c)

theorem pair_refinement {α : Type} (r s : α -> α -> Prop)
    (h : ∀ a b, r a b -> s a b) {a b c d : α} :
    pairEq r a b c d -> pairEq s a b c d := by
  intro p
  rcases p with ⟨u,v⟩ | ⟨u,v⟩
  · exact Or.inl ⟨h _ _ u,h _ _ v⟩
  · exact Or.inr ⟨h _ _ u,h _ _ v⟩

#print axioms rankSum_transport
#print axioms remove_marked
#print axioms marked_min_plus
#print axioms retained_two_copy
#print axioms pair_refinement
end ProjectedWord85
