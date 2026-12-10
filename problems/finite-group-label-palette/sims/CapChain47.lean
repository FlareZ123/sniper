import Std

namespace CapChain47

def bit (b : Bool) : Nat := if b then 1 else 0

def residue (B t i : Bool) : Fin 4 :=
  ⟨(2 * bit B + 3 + 2 * bit t + bit i) % 4, Nat.mod_lt _ (by decide)⟩

/-- The two available cap-root residues are disjoint between different B's,
and distinct within one B. This is the literal mod-four comparison. -/
theorem residue_ne : ∀ B C t i j : Bool,
    residue B t i ≠ residue C t j ↔ B ≠ C ∨ i ≠ j := by decide

/-- A chain of root choices: the first and last choice bits are specified.
A neighboring pair with equal B must alternate, and a B-change releases
that comparison. -/
inductive Chain : List Bool -> Bool -> Bool -> Prop
  | one (B i : Bool) : Chain [B] i i
  | cons {B C : Bool} {bs : List Bool} {i j k : Bool} :
      (B ≠ C ∨ i ≠ j) -> Chain (C :: bs) j k -> Chain (B :: C :: bs) i k

def alternatingEnd (i : Bool) (n : Nat) : Bool :=
  if n % 2 = 0 then i else !i

private theorem alt_succ (i : Bool) (n : Nat) :
    alternatingEnd (!i) n = alternatingEnd i (n+1) := by
  unfold alternatingEnd
  by_cases h : n % 2 = 0
  · have h' : (n+1)%2 ≠ 0 := by omega
    simp [h,h']
  · have h' : (n+1)%2 = 0 := by omega
    simp [h,h']

private theorem alt_invol (i : Bool) (n : Nat) :
    alternatingEnd (alternatingEnd i n) n = i := by
  unfold alternatingEnd
  by_cases h : n%2=0 <;> simp [h]

private theorem bool_ne_eq_not {i j : Bool} : i ≠ j ↔ j = !i := by
  cases i <;> cases j <;> decide

/-- Exact, unbounded chain response. If a B-change occurs, both endpoints
are independently selectable; otherwise the parity of the number of
inter-root edges determines the last choice. -/
theorem chain_iff (bs : List Bool) (B i k : Bool) :
    Chain (B :: bs) i k ↔ (∃ C ∈ bs, C ≠ B) ∨ k = alternatingEnd i bs.length := by
  induction bs generalizing B i k with
  | nil =>
    constructor
    · intro h
      cases h
      simp [alternatingEnd]
    · intro h
      simp [alternatingEnd] at h
      subst k
      exact Chain.one B i
  | cons C cs ih =>
    by_cases hBC : B = C
    · subst C
      constructor
      · intro h
        cases h with
        | cons hstep htail =>
          have hdiff : _ ≠ _ := hstep.resolve_left (fun h => h rfl)
          have hj := bool_ne_eq_not.mp hdiff
          rw [hj] at htail
          have hrec := (ih _ _ _).mp htail
          rcases hrec with ⟨D,hD,hne⟩ | heq
          · exact Or.inl ⟨D, List.mem_cons_of_mem _ hD, hne⟩
          · right
            simpa [List.length_cons, alt_succ] using heq
      · intro h
        have hs : Chain (B :: cs) (!i) k := (ih _ _ _).mpr (by
          rcases h with ⟨D,hD,hne⟩ | heq
          · rcases List.mem_cons.mp hD with hD | hD
            · exact False.elim (hne hD)
            · exact Or.inl ⟨D,hD,hne⟩
          · right
            simpa [List.length_cons, alt_succ] using heq)
        exact Chain.cons (Or.inr (bool_ne_eq_not.mpr rfl)) hs
    · constructor
      · intro _
        exact Or.inl ⟨C, List.mem_cons_self, Ne.symm hBC⟩
      · intro _
        let j := alternatingEnd k cs.length
        have hj : k = alternatingEnd j cs.length := (alt_invol k cs.length).symm
        have hs := (ih C j k).mpr (Or.inr hj)
        exact Chain.cons (Or.inl hBC) hs

/-- If there is a B-change, both endpoint choices are possible independently. -/
theorem changed_chain (bs : List Bool) (B i k : Bool)
    (h : ∃ C ∈ bs, C ≠ B) : Chain (B::bs) i k :=
  (chain_iff bs B i k).mpr (Or.inl h)

/-- Uniform B chains alternate; an even number of roots has opposite choices. -/
theorem uniform_even_roots (bs : List Bool) (B i k : Bool)
    (h : ∀ C ∈ bs, C = B) (hodd : bs.length % 2 = 1) :
    Chain (B::bs) i k ↔ k = !i := by
  have hn : ¬ (∃ C ∈ bs, C ≠ B) := by
    rintro ⟨C,hC,hne⟩
    exact hne (h C hC)
  simp only [chain_iff, hn, false_or, alternatingEnd,
    show bs.length%2≠0 by omega, ite_false]

/-- Uniform B chains with an odd number of roots have the same endpoints. -/
theorem uniform_odd_roots (bs : List Bool) (B i k : Bool)
    (h : ∀ C ∈ bs, C = B) (heven : bs.length % 2 = 0) :
    Chain (B::bs) i k ↔ k = i := by
  have hn : ¬ (∃ C ∈ bs, C ≠ B) := by
    rintro ⟨C,hC,hne⟩
    exact hne (h C hC)
  simp only [chain_iff, hn, false_or, alternatingEnd, heven, ite_true]

/-- A distinct pair of exterior residues always permits opposite endpoint
choices for a uniform even-length chain. -/
theorem opposite_choices_avoid_distinct : ∀ B t : Bool, ∀ A D : Fin 4,
    A ≠ D -> ∃ i : Bool, residue B t i ≠ A ∧ residue B t (!i) ≠ D := by decide

/-- A run with only one constrained endpoint always has a choice. -/
theorem one_end_avoid : ∀ B t : Bool, ∀ A : Fin 4,
    ∃ i : Bool, residue B t i ≠ A := by decide

#print axioms residue_ne
#print axioms chain_iff
#print axioms changed_chain
#print axioms uniform_even_roots
#print axioms uniform_odd_roots
#print axioms opposite_choices_avoid_distinct
#print axioms one_end_avoid

end CapChain47
