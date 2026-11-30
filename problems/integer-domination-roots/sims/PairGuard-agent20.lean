import Std

/-! Agent 20: kernel-checked combinatorial and ring identities for the
pair-guard reversible seed. This file does not formalize the number-field
Minkowski expansion or the entire classification theorem. -/
namespace PairGuard

universe u v w

def Dominates {V : Type u} (adj : V → V → Prop) (selected : V → Prop) (x : V) : Prop :=
  selected x ∨ ∃ z, selected z ∧ adj x z

structure System (V : Type u) (I : Type v) where
  adj : V → V → Prop
  symm : ∀ {x y}, adj x y → adj y x
  mark : I → V
  guard : I → I → V
  mark_injective : ∀ {i j}, mark i = mark j → i = j
  guard_unmarked : ∀ i j k, i ≠ j → guard i j ≠ mark k
  guard_neighbours : ∀ i j, i ≠ j → ∀ x,
    adj (guard i j) x ↔ x = mark i ∨ x = mark j

variable {V : Type u} {I : Type v}

/-- An undominated mark forces the opposite endpoint of each pair guard to
be selected whenever the guard must be dominated. -/
theorem other_mark_selected (G : System V I) (S : V → Prop) {i j : I}
    (hne : i ≠ j) (hi : ¬ Dominates G.adj S (G.mark i))
    (hg : Dominates G.adj S (G.guard i j)) : S (G.mark j) := by
  have hnotSelI : ¬ S (G.mark i) := fun h => hi (Or.inl h)
  have hnotSelG : ¬ S (G.guard i j) := by
    intro h
    apply hi
    exact Or.inr ⟨G.guard i j, h, G.symm ((G.guard_neighbours i j hne _).2 (Or.inl rfl))⟩
  rcases hg with h | ⟨x, hsx, hax⟩
  · exact False.elim (hnotSelG h)
  · rcases (G.guard_neighbours i j hne x).1 hax with hx | hx
    · exact False.elim (hnotSelI (hx ▸ hsx))
    · exact hx ▸ hsx

/-- Full domination except marks in a finite list. -/
def Partial (G : System V I) (S : V → Prop) (R : List I) : Prop :=
  ∀ x, (∀ i ∈ R, x ≠ G.mark i) → Dominates G.adj S x

def Full (G : System V I) (S : V → Prop) : Prop := ∀ x, Dominates G.adj S x

def Missing (G : System V I) (S : V → Prop) (i : I) : Prop :=
  ¬ Dominates G.adj S (G.mark i) ∧
  ∀ x, x ≠ G.mark i → Dominates G.adj S x

/-- The guards make the full case and the single-missing cases exhaustive. -/
theorem partial_iff (G : System V I) (S : V → Prop) (R : List I) :
    Partial G S R ↔ Full G S ∨ ∃ i ∈ R, Missing G S i := by
  classical
  constructor
  · intro hp
    by_cases hf : Full G S
    · exact Or.inl hf
    · right
      have hx : ∃ x, ¬ Dominates G.adj S x := by
        apply Classical.byContradiction
        intro hn
        apply hf
        intro x
        apply Classical.byContradiction
        intro h
        exact hn ⟨x,h⟩
      obtain ⟨x,hx⟩ := hx
      have hi : ∃ i ∈ R, x = G.mark i := by
        apply Classical.byContradiction
        intro hn
        apply hx
        apply hp
        intro i hir heq
        exact hn ⟨i,hir,heq⟩
      obtain ⟨i,hir,heq⟩ := hi
      subst x
      refine ⟨i,hir,hx,?_⟩
      intro z hne
      apply Classical.byContradiction
      intro hz
      have hj : ∃ j ∈ R, z = G.mark j := by
        apply Classical.byContradiction
        intro hn
        apply hz
        apply hp
        intro j hjr heq
        exact hn ⟨j,hjr,heq⟩
      obtain ⟨j,hjr,heq⟩ := hj
      subst z
      have hij : i ≠ j := by
        intro e
        exact hne (e ▸ rfl)
      have hg : Dominates G.adj S (G.guard i j) :=
        hp _ (fun k _ => G.guard_unmarked i j k hij)
      exact hz (Or.inl (other_mark_selected G S hij hx hg))
  · rintro (hf | ⟨i,hir,hm⟩) x hnm
    · exact hf x
    · exact hm.2 x (hnm i hir)

/-- Distinct one-missing events are mutually exclusive. -/
theorem missing_disjoint (G : System V I) (S : V → Prop) {i j : I}
    (hij : i ≠ j) : ¬ (Missing G S i ∧ Missing G S j) := by
  intro h
  exact h.1.1 (h.2.2 _ (fun h => hij (G.mark_injective h)))

variable {C : Type w} {K : Type} [Lean.Grind.CommRing K]

noncomputable def eval (P : C → Prop) (weight : C → K) (cs : List C) : K := by
  classical
  exact (cs.map (fun x => if P x then weight x else 0)).sum

/-- Weighted finite disjoint-union identity over an arbitrary commutative ring. -/
theorem eval_or (P Q : C → Prop) (weight : C → K) (cs : List C)
    (hd : ∀ x, ¬ (P x ∧ Q x)) :
    eval (fun x => P x ∨ Q x) weight cs = eval P weight cs + eval Q weight cs := by
  classical
  induction cs with
  | nil => simp [eval]; grind
  | cons x xs ih =>
    simp only [eval, List.map_cons, List.sum_cons] at ih ⊢
    by_cases hp : P x <;> by_cases hq : Q x
    · exact False.elim (hd x ⟨hp,hq⟩)
    · simp [hp,hq]; grind
    · simp [hp,hq]; grind
    · simp [hp,hq]; grind

/-- Sum of a list of mutually exclusive weighted events. -/
theorem eval_union (P : I → C → Prop) (weight : C → K) (cs : List C)
    (R : List I) (hn : R.Nodup) (hd : ∀ i j, i ≠ j → ∀ x, ¬ (P i x ∧ P j x)) :
    eval (fun x => ∃ i ∈ R, P i x) weight cs =
      (R.map (fun i => eval (P i) weight cs)).sum := by
  classical
  induction R with
  | nil => simp [eval]; induction cs <;> simp_all; grind
  | cons i is ih =>
    have hn' := List.nodup_cons.mp hn
    have heq : (fun x => ∃ j ∈ i :: is, P j x) =
        (fun x => P i x ∨ ∃ j ∈ is, P j x) := by
      funext x
      apply propext
      simp only [List.mem_cons]
      constructor
      · rintro ⟨j,(e | hj),hp⟩
        · subst j; exact Or.inl hp
        · exact Or.inr ⟨j,hj,hp⟩
      · rintro (hp | ⟨j,hj,hp⟩)
        · exact ⟨i,Or.inl rfl,hp⟩
        · exact ⟨j,Or.inr hj,hp⟩
    rw [heq, eval_or, ih hn'.2]
    · rfl
    · rintro x ⟨hi,⟨j,hj,hp⟩⟩
      exact hd i j (fun e => hn'.1 (e ▸ hj)) x ⟨hi,hp⟩

/-- Equation (1) of the manuscript, with arbitrary ring-valued configuration
weights. Every finite list of configurations is allowed; applying this to
all vertex subsets with weights a^|S| is the domination-polynomial case. -/
theorem additive_increments (G : System V I) (sel : C → V → Prop)
    (weight : C → K) (cs : List C) (R : List I) (hn : R.Nodup) :
    eval (fun x => Partial G (sel x) R) weight cs =
      eval (fun x => Full G (sel x)) weight cs +
      (R.map (fun i => eval (fun x => Missing G (sel x) i) weight cs)).sum := by
  classical
  have heq : (fun x => Partial G (sel x) R) =
      (fun x => Full G (sel x) ∨ ∃ i ∈ R, Missing G (sel x) i) := by
    funext x; exact propext (partial_iff G (sel x) R)
  rw [heq, eval_or, eval_union]
  · exact hn
  · intro i j h x; exact missing_disjoint G (sel x) h
  · rintro x ⟨hf,⟨i,_,hm⟩⟩
    exact hm.1 (hf (G.mark i))

/-- The polynomial identities that give the exact reciprocal pair after
pair-guard additivity, valid in every commutative ring. The four expressions
are the independent hub-conditioned full/partial sums in Section 2.3. -/
theorem reciprocal_hub_identities (a y D C : K) :
    a * (y*(D-C)+(D+y*C)) = a*(1+y)*D ∧
    a * (y*D+(D-y*C)) = a*(y*(D-C)+D) ∧
    a*(1+y)*D - a*(y*(D-C)+D) = a*y*C := by
  grind

/-- A general hub partition, after factoring the product of nonzero partial
branch weights. The value t encodes the private-leaf contribution. -/
theorem hub_partition (aL T P t r : K) :
    aL*T*(P*r-t) - aL*T*(P-t) = aL*T*P*(r-1) := by grind

end PairGuard

#print axioms PairGuard.other_mark_selected
#print axioms PairGuard.partial_iff
#print axioms PairGuard.additive_increments
#print axioms PairGuard.reciprocal_hub_identities
#print axioms PairGuard.hub_partition
