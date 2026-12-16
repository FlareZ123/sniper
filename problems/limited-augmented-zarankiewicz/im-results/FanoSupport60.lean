import Std

namespace FanoSupport60

abbrev Cell := Fin 9 × Fin 7
abbrev SetC := Cell → Prop
abbrev Edge := Cell → Cell → Prop

def subset (S T : SetC) : Prop := ∀ x, S x → T x

def occupied (B S : SetC) (x : Cell) : Prop := B x ∨ S x

-- Exactly Definition 2.1 C2/C3, including degenerate pairs. A repeated
-- cell in C3 is harmless because containment is a universal proposition.
inductive Pattern (u v : Cell) : List Cell → Prop
| cross (hr : u.1 ≠ v.1) (hc : u.2 ≠ v.2) :
    Pattern u v [(u.1,v.2),(v.1,u.2)]
| third (k : Fin 9) (l : Fin 7) (hki : k ≠ u.1) (hkp : k ≠ v.1)
    (hlj : l ≠ u.2) (hlq : l ≠ v.2) :
    Pattern u v [(k,l),(k,u.2),(k,v.2),(u.1,l),(v.1,l)]

def literalBad (B S : SetC) (u v : Cell) : Prop :=
  ∃ ps, Pattern u v ps ∧ ∀ x, x ∈ ps → occupied B S x

def residualBad (B S : SetC) (u v : Cell) : Prop :=
  ∃ ps, Pattern u v ps ∧ ∀ x, x ∈ ps → B x ∨ x = u ∨ x = v ∨ S x

-- Swapping the two halves preserves literal legality. The order of the
-- entries in the pattern list is immaterial.
theorem literal_symm (B S : SetC) (u v : Cell) :
    literalBad B S u v ↔ literalBad B S v u := by
  have forward (a b : Cell) : literalBad B S a b → literalBad B S b a := by
    rintro ⟨ps,hp,ho⟩
    cases hp with
    | cross hr hc =>
      refine ⟨_,Pattern.cross (Ne.symm hr) (Ne.symm hc),?_⟩
      intro x hx
      apply ho
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx ⊢
      exact hx.elim Or.inr Or.inl
    | third k l hi hp hj hq =>
      refine ⟨_,Pattern.third k l hp hi hq hj,?_⟩
      intro x hx
      apply ho
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx ⊢
      grind
  exact ⟨forward u v,forward v u⟩

-- The finite list enumerates the literal predicates with no hidden cases.
def patterns (u v : Cell) : List (List Cell) :=
  (if u.1 ≠ v.1 ∧ u.2 ≠ v.2 then [[(u.1,v.2),(v.1,u.2)]] else []) ++
  (List.finRange 9).flatMap (fun k =>
    (List.finRange 7).filterMap (fun l =>
      if k ≠ u.1 ∧ k ≠ v.1 ∧ l ≠ u.2 ∧ l ≠ v.2 then
        some [(k,l),(k,u.2),(k,v.2),(u.1,l),(v.1,l)] else none))

theorem patterns_exact (u v : Cell) (ps : List Cell) :
    ps ∈ patterns u v ↔ Pattern u v ps := by
  constructor
  · intro hm
    simp only [patterns,List.mem_append,List.mem_flatMap,List.mem_finRange,
      true_and,List.mem_filterMap] at hm
    rcases hm with hm | ⟨k,l,hm⟩
    · split at hm
      next h =>
        simp only [List.mem_singleton] at hm
        subst ps
        exact Pattern.cross h.1 h.2
      next h => simp at hm
    · split at hm
      next h =>
        simp only [Option.some.injEq] at hm
        rw [← hm]
        exact Pattern.third k l h.1 h.2.1 h.2.2.1 h.2.2.2
      next h => simp at hm
  · intro hp
    cases hp with
    | cross hr hc => simp [patterns,hr,hc]
    | third k l hi hp hj hq =>
      apply List.mem_append.mpr
      right
      apply List.mem_flatMap.mpr
      refine ⟨k,by simp,?_⟩
      apply List.mem_filterMap.mpr
      exact ⟨l,by simp,by simp [hi,hp,hj,hq]⟩

-- The actual literal condition agrees with removal of base and own endpoints.
theorem residual_exact (B S : SetC) (u v : Cell) (hu : S u) (hv : S v) :
    literalBad B S u v ↔ residualBad B S u v := by
  constructor
  · rintro ⟨ps,hp,h⟩
    exact ⟨ps,hp,fun x hx => (h x hx).elim Or.inl (fun hs => Or.inr (Or.inr (Or.inr hs)))⟩
  · rintro ⟨ps,hp,h⟩
    refine ⟨ps,hp,?_⟩
    intro x hx
    rcases h x hx with hb | he | he | hs
    · exact Or.inl hb
    · exact Or.inr (he.symm ▸ hu)
    · exact Or.inr (he.symm ▸ hv)
    · exact Or.inr hs

theorem residual_mono (B S T : SetC) (u v : Cell) (h : subset S T) :
    residualBad B S u v → residualBad B T u v := by
  rintro ⟨ps,hp,hbad⟩
  refine ⟨ps,hp,?_⟩
  intro x hx
  rcases hbad x hx with hb | he | he | hs
  · exact Or.inl hb
  · exact Or.inr (Or.inl he)
  · exact Or.inr (Or.inr (Or.inl he))
  · exact Or.inr (Or.inr (Or.inr (h x hs)))

-- A perfect matching of exactly the occupied holes is a fixed-point-free
-- involution with legal pairs. Its undirected orbits are the added 2-edges.
structure Augmentation (B S : SetC) where
  mate : Cell → Cell
  outside : ∀ x, S x → ¬ B x
  closed : ∀ x, S x → S (mate x)
  involution : ∀ x, S x → mate (mate x) = x
  distinct : ∀ x, S x → mate x ≠ x
  legal : ∀ x, S x → ¬ literalBad B S x (mate x)

def liveEdge (B L U : SetC) (u v : Cell) : Prop :=
  U u ∧ U v ∧ ¬ B u ∧ ¬ B v ∧ u ≠ v ∧ ¬ residualBad B L u v

-- Every edge of any completion survives the lower-occupancy / upper-set filter.
theorem live_complete (B L S U : SetC) (hLS : subset L S) (hSU : subset S U)
    (a : Augmentation B S) (u : Cell) (hu : S u) :
    liveEdge B L U u (a.mate u) := by
  have hv := a.closed u hu
  refine ⟨hSU u hu,hSU _ hv,a.outside u hu,a.outside _ hv,Ne.symm (a.distinct u hu),?_⟩
  intro hb
  exact a.legal u hu ((residual_exact B S u (a.mate u) hu hv).mpr (residual_mono B L S u _ hLS hb))

-- At a fully fixed support, perfect matching in the live graph is sufficient.
theorem graph_to_augmentation (B S : SetC) (mate : Cell → Cell)
    (hm : ∀ u, S u → S (mate u)) (hi : ∀ u, S u → mate (mate u) = u)
    (hl : ∀ u, S u → liveEdge B S S u (mate u)) :
    ∃ a : Augmentation B S, a.mate = mate := by
  refine ⟨⟨mate,?_,hm,hi,?_,?_⟩,rfl⟩
  · intro u hu
    exact (hl u hu).2.2.1
  · intro u hu he
    exact (hl u hu).2.2.2.2.1 he.symm
  · intro u hu hb
    exact (hl u hu).2.2.2.2.2 ((residual_exact B S u _ hu (hm u hu)).mp hb)

-- The search may maintain an arbitrary stronger graph P, provided all
-- matching edges of every surviving completion lie in P.
def survives (B S : SetC) (a : Augmentation B S) (P : Edge) : Prop :=
  ∀ x, S x → P x (a.mate x)

theorem no_isolate (B S : SetC) (a : Augmentation B S) (P : Edge)
    (h : survives B S a P) (u : Cell) (hu : S u) : ∃ v, P u v :=
  ⟨a.mate u,h u hu⟩

-- Degree-one selected vertex forces its partner and freezes both endpoints.
theorem force_pair (B S : SetC) (a : Augmentation B S) (P : Edge)
    (h : survives B S a P) (u v : Cell) (hu : S u)
    (unique : ∀ w, P u w → w = v) :
    a.mate u = v ∧ S v ∧ a.mate v = u := by
  have huv := unique _ (h u hu)
  refine ⟨huv,huv ▸ a.closed u hu,?_⟩
  rw [← huv]
  exact a.involution u hu

theorem delete_incident_alternatives (B S : SetC) (a : Augmentation B S)
    (u v : Cell) (huv : a.mate u = v) (hvu : a.mate v = u)
    (x : Cell) (hx : S x) :
    (x = u → a.mate x = v) ∧ (x = v → a.mate x = u) ∧
    (a.mate x = u → x = v) ∧ (a.mate x = v → x = u) := by
  refine ⟨fun h => h.symm ▸ huv,fun h => h.symm ▸ hvu,?_,?_⟩
  · intro h
    have hi := a.involution x hx
    rw [h,huv] at hi
    exact hi.symm
  · intro h
    have hi := a.involution x hx
    rw [h,hvu] at hi
    exact hi.symm

-- A residual pattern with one missing cell excludes that last cell after
-- the corresponding pair has been forced. This is the new support prune.
theorem forced_last_cell (B L S : SetC) (a : Augmentation B S)
    (hLS : subset L S) (u v z : Cell) (hu : S u) (hm : a.mate u = v)
    (ps : List Cell) (hp : Pattern u v ps)
    (hrest : ∀ x, x ∈ ps → B x ∨ x = u ∨ x = v ∨ L x ∨ x = z) : ¬ S z := by
  intro hz
  have hv : S v := hm ▸ a.closed u hu
  have hb : residualBad B S u v := by
    refine ⟨ps,hp,?_⟩
    intro x hx
    rcases hrest x hx with hB | he | he | hL | he
    · exact Or.inl hB
    · exact Or.inr (Or.inl he)
    · exact Or.inr (Or.inr (Or.inl he))
    · exact Or.inr (Or.inr (Or.inr (hLS x hL)))
    · exact Or.inr (Or.inr (Or.inr (he.symm ▸ hz)))
  have bad := (residual_exact B S u v hu hv).mpr hb
  exact a.legal u hu (hm.symm ▸ bad)

-- At a leaf, deleting both endpoints of any matched pair preserves a
-- matching of the remaining vertices in the already fixed graph.
theorem remove_pair_closed (S : SetC) (m : Cell → Cell)
    (hc : ∀ x, S x → S (m x)) (hi : ∀ x, S x → m (m x) = x)
    (u v x : Cell) (huv : m u = v) (hvu : m v = u)
    (hx : S x ∧ x ≠ u ∧ x ≠ v) : S (m x) ∧ m x ≠ u ∧ m x ≠ v := by
  refine ⟨hc x hx.1,?_,?_⟩
  · intro h
    have hix := hi x hx.1
    rw [h,huv] at hix
    exact hx.2.2 hix.symm
  · intro h
    have hix := hi x hx.1
    rw [h,hvu] at hix
    exact hx.2.1 hix.symm

-- Binary support branching covers every completion, with no symmetry assumption.
theorem support_branch (L S U : SetC) (x : Cell)
    (hLS : subset L S) (hSU : subset S U) :
    (subset (fun y => L y ∨ y = x) S ∧ subset S U) ∨
    (subset L S ∧ subset S (fun y => U y ∧ y ≠ x)) := by
  classical
  by_cases hx : S x
  · left
    refine ⟨?_,hSU⟩
    intro y hy
    rcases hy with hl | he
    · exact hLS y hl
    · exact he.symm ▸ hx
  · right
    refine ⟨hLS,?_⟩
    intro y hy
    exact ⟨hSU y hy,fun he => hx (he ▸ hy)⟩

#print axioms literal_symm
#print axioms patterns_exact
#print axioms residual_exact
#print axioms residual_mono
#print axioms live_complete
#print axioms graph_to_augmentation
#print axioms no_isolate
#print axioms force_pair
#print axioms delete_incident_alternatives
#print axioms forced_last_cell
#print axioms remove_pair_closed
#print axioms support_branch

end FanoSupport60
