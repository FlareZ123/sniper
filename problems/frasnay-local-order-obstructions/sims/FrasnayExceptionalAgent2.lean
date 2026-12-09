import UniversalConstructive79

/-! Agent 2: abstract two-colour group-generation bridge for the
exceptional-chart failure distribution. The finite permutation counts
and chart-to-split identification are proved in the accompanying text. -/
namespace FrasnayExceptionalAgent2
open FrasnayConstructive79

variable {α : Type} [DecidableEq α]

/-- A bijection preserves the equivalence relation defined by a binary colour. -/
def preserves (c : α → Bool) (f : α → α) : Prop :=
  ∀ x y, c (f x) = c (f y) ↔ c x = c y

/-- The actual setwise stabilizer of the two-colour partition. -/
def stabilizer (c : α → Bool) : PermCarrier α where
  mem f := Function.Injective f ∧ Function.Surjective f ∧ preserves c f
  one := ⟨fun _ _ h => h, fun x => ⟨x,rfl⟩, fun _ _ => Iff.rfl⟩
  mul := by
    intro f g hf hg
    refine ⟨hf.1.comp hg.1, hf.2.1.comp hg.2.1, ?_⟩
    intro x y
    exact (hf.2.2 (g x) (g y)).trans (hg.2.2 x y)
  quot := by
    intro f g hfg hg
    refine ⟨?_, ?_, ?_⟩
    · intro x y he
      obtain ⟨u, rfl⟩ := hg.2.1 x
      obtain ⟨v, rfl⟩ := hg.2.1 y
      exact congrArg g (hfg.1 he)
    · intro y
      obtain ⟨x,hx⟩ := hfg.2.1 y
      exact ⟨g x,hx⟩
    · intro x y
      obtain ⟨u, rfl⟩ := hg.2.1 x
      obtain ⟨v, rfl⟩ := hg.2.1 y
      exact (hfg.2.2 u v).trans (hg.2.2 u v).symm

/-- A cross swap together with every within-colour swap generates all swaps. -/
theorem cross_all (G : PermCarrier α) (c : α → Bool)
    (inside : ∀ x y, c x = c y → G.linked x y)
    (a b : α) (hab : c a ≠ c b) (hlink : G.linked a b) :
    ∀ x y, G.linked x y := by
  intro x y
  by_cases hxy : c x = c y
  · exact inside x y hxy
  · cases hca : c a <;> cases hcb : c b <;>
      cases hcx : c x <;> cases hcy : c y <;>
      simp_all only [Bool.false_eq_true, Bool.true_eq_false, not_false_eq_true, not_true_eq_false] <;>
      first
      | exact G.linked_trans (inside x a (hcx.trans hca.symm))
          (G.linked_trans hlink (inside b y (hcb.trans hcy.symm)))
      | exact G.linked_trans (inside x b (hcx.trans hcb.symm))
          (G.linked_trans (G.linked_symm hlink) (inside a y (hca.trans hcy.symm)))

/-- A partition-mixing permutation yields an actual cross swap by conjugation. -/
theorem mixing_all (G : PermCarrier α) (c : α → Bool)
    (inside : ∀ x y, c x = c y → G.linked x y)
    (f : α → α) (hf : G.mem f) (hi : Function.Injective f)
    (x y : α) (hxy : c x = c y) (hmix : c (f x) ≠ c (f y)) :
    ∀ u v, G.linked u v :=
  cross_all G c inside (f x) (f y) hmix
    (G.conjugate_swap hf hi (inside x y hxy))

omit [DecidableEq α] in
/-- For a surjection, failure to preserve a binary partition is always mixing
one of its parts; the reverse implication uses the Boolean codomain. -/
theorem not_preserves_iff_mixes (c : α → Bool) (f : α → α)
    (hs : Function.Surjective f) :
    ¬ preserves c f ↔ ∃ x y, c x = c y ∧ c (f x) ≠ c (f y) := by
  constructor
  · intro hn
    classical
    apply Classical.byContradiction
    intro hm
    apply hn
    have hh : ∀ x y, c x = c y → c (f x) = c (f y) := by
      intro x y hxy
      apply Classical.byContradiction
      intro he
      exact hm ⟨x,y,hxy,he⟩
    intro x y
    constructor
    · intro he
      apply Classical.byContradiction
      intro hxy
      have hc : ∀ w, c w = c x ∨ c w = c y := by
        intro w
        cases hx : c x <;> cases hy : c y <;> cases hw : c w <;> simp_all
      have hall : ∀ w, c (f w) = c (f x) := by
        intro w
        rcases hc w with hw|hw
        · exact hh w x hw
        · exact (hh w y hw).trans he.symm
      obtain ⟨u,hu⟩ := hs x
      obtain ⟨v,hv⟩ := hs y
      apply hxy
      exact (congrArg c hu).symm.trans ((hall u).trans ((hall v).symm.trans (congrArg c hv)))
    · exact hh x y
  · rintro ⟨x,y,hxy,hm⟩ hp
    exact hm ((hp x y).mpr hxy)

/-- The stabilizer is genuinely proper if a colour has two different points
and the other colour occurs. This excludes the exceptional two-singleton case. -/
theorem cross_not_in_stabilizer (c : α → Bool) (a b z : α)
    (hab : c a ≠ c b) (haz : c a = c z) (hza : z ≠ a) :
    ¬ (stabilizer c).mem (swap a b) := by
  intro h
  have hzb : z ≠ b := by
    intro he
    apply hab
    exact haz.trans (congrArg c he)
  have he := (h.2.2 a z).mpr haz
  rw [swap_left, swap_other hza hzb] at he
  exact hab (haz.trans he.symm)

/-- In a finite list covering the type, mixing implies containment of every
injective endofunction. The count of bad global orders is not assumed. -/
theorem mixing_generates (G : PermCarrier α) (L : List α)
    (cover : ∀ x, x ∈ L) (c : α → Bool)
    (inside : ∀ x y, c x = c y → G.linked x y)
    (f : α → α) (hf : G.mem f) (hi : Function.Injective f)
    (hs : Function.Surjective f) (hn : ¬ preserves c f) :
    ∀ g, Function.Injective g → G.mem g := by
  obtain ⟨x,y,hxy,hmix⟩ := (not_preserves_iff_mixes c f hs).mp hn
  have all := mixing_all G c inside f hf hi x y hxy hmix
  intro g hg
  exact G.all_injective_of_swaps L all g hg (fun x hx => False.elim (hx (cover x)))

#print axioms stabilizer
#print axioms cross_all
#print axioms mixing_all
#print axioms not_preserves_iff_mixes
#print axioms cross_not_in_stabilizer
#print axioms mixing_generates
end FrasnayExceptionalAgent2
