import Std
namespace P3Independent85
variable {H C : Type}
def indep (E : H → H → Prop) (I : H → Prop) : Prop :=
  ∀ h k, E h k → I h → I k → False
def single (X : H → C → Prop) : Prop :=
  ∀ h c d, X h c → X h d → c = d
def cover (E : H → H → Prop) (A X : H → C → Prop) : Prop :=
  ∀ h k c, E h k → A h c → A k c → X h c ∨ X k c

theorem independent_elimination (E : H → H → Prop) (A : H → C → Prop) :
  (∃ X : H → C → Prop, single X ∧ cover E A X) ↔
  (∃ I : C → H → Prop, (∀ c, indep E (I c)) ∧
    ∀ h c d, A h c → ¬ I c h → A h d → ¬ I d h → c = d) := by
  classical
  constructor
  · rintro ⟨X,hx,hcover⟩
    refine ⟨fun c h => A h c ∧ ¬ X h c, ?_, ?_⟩
    · intro c h k he hh hk
      exact (hcover h k c he hh.1 hk.1).elim hh.2 hk.2
    · intro h c d hc hnc hd hnd
      exact hx h c d (Classical.byContradiction (fun hn => hnc ⟨hc,hn⟩))
        (Classical.byContradiction (fun hn => hnd ⟨hd,hn⟩))
  · rintro ⟨I,hi,hs⟩
    refine ⟨fun h c => A h c ∧ ¬ I c h, ?_, ?_⟩
    · intro h c d hc hd
      exact hs h c d hc.1 hc.2 hd.1 hd.2
    · intro h k c he hh hk
      by_cases ih : I c h
      · exact Or.inr ⟨hk, fun ik => hi c h k he ih ik⟩
      · exact Or.inl ⟨hh,ih⟩

theorem bipartite_cover (A B X : H → Prop) :
    (∀ a b, A a → B b → X a ∨ X b) ↔
      (∀ a, A a → X a) ∨ (∀ b, B b → X b) := by
  classical
  constructor
  · intro h
    by_cases ha : ∀ a, A a → X a
    · exact Or.inl ha
    · right
      have hex : ∃ a, ¬ (A a → X a) := Classical.not_forall.mp ha
      obtain ⟨a,hn⟩ := hex
      have ha : A a := Classical.byContradiction (fun hna => hn (fun h => False.elim (hna h)))
      have hna : ¬ X a := fun hx => hn (fun _ => hx)
      intro b hb
      exact (h a b ha hb).resolve_left hna
  · rintro (ha | hb) a b hA hB
    · exact Or.inl (ha a hA)
    · exact Or.inr (hb b hB)

def starDemand (D : H → C → Prop) (e : C) (X : H → C → Prop) : Prop :=
  ∀ k c, D k c → c = e ∨ X k c

theorem star_elimination (D : H → C → Prop) (e : C) :
    (∃ X : H → C → Prop, single X ∧ starDemand D e X) ↔
    (∀ k c d, D k c → D k d → c ≠ d → c = e ∨ d = e) := by
  classical
  constructor
  · rintro ⟨X,hs,h⟩ k c d hc hd hne
    rcases h k c hc with he | hxc
    · exact Or.inl he
    · rcases h k d hd with he | hxd
      · exact Or.inr he
      · exact False.elim (hne (hs k c d hxc hxd))
  · intro h
    refine ⟨fun k c => D k c ∧ c ≠ e, ?_, ?_⟩
    · intro k c d hc hd
      by_cases he : c = d
      · exact he
      · exact False.elim ((h k c d hc.1 hd.1 he).elim hc.2 hd.2)
    · intro k c hc
      by_cases he : c = e
      · exact Or.inl he
      · exact Or.inr ⟨hc,he⟩

-- Class-preserving endpoint obstruction scalar for q=8, side size 4 or 5.
theorem class_count : ∀ m : Fin 9, (m.val = 4 ∨ m.val = 5) →
  2 * (m.val-1)^2 < (8-m.val)*(m.val-2)^2 + (m.val-1)*(m.val-3)^2 := by decide
#print axioms independent_elimination
#print axioms bipartite_cover
#print axioms star_elimination
#print axioms class_count
end P3Independent85
