import Std

namespace Agent107

universe u
variable {L : Type u}

inductive Reach (R : L → L → Prop) (p : L) : L → Prop where
  | refl : Reach R p p
  | tail {q r : L} : Reach R p q → R q r → Reach R p r

theorem reach_trans {R : L → L → Prop} {p q r : L}
    (hpq : Reach R p q) (hqr : Reach R q r) : Reach R p r := by
  induction hqr with
  | refl => exact hpq
  | tail h e ih => exact Reach.tail ih e

theorem reach_contra {R : L → L → Prop} {neg : L → L}
    (contra : ∀ a b, R a b → R (neg b) (neg a))
    {p q : L} (h : Reach R p q) : Reach R (neg q) (neg p) := by
  induction h with
  | refl => exact Reach.refl
  | @tail a b _ e ih =>
      exact reach_trans (Reach.tail Reach.refl (contra a b e)) ih

def Model (R : L → L → Prop) (neg : L → L) (M : L → Prop) : Prop :=
  (∀ p, M (neg p) ↔ ¬ M p) ∧ (∀ p q, R p q → M p → M q)

def modified (neg : L → L) (M C : L → Prop) (p : L) : Prop :=
  C p ∨ (M p ∧ ¬ C (neg p))

theorem modified_model {R : L → L → Prop} {neg : L → L}
    {M C : L → Prop} (inv : ∀ p, neg (neg p) = p)
    (contra : ∀ p q, R p q → R (neg q) (neg p))
    (hM : Model R neg M)
    (consistent : ∀ p, C p → ¬ C (neg p))
    (closed : ∀ p q, R p q → C p → C q) :
    Model R neg (modified neg M C) := by
  classical
  constructor
  · intro p
    by_cases hp : C p
    · have hnp : ¬ C (neg p) := consistent p hp
      simp [modified, hp, hnp, inv p]
    · by_cases hnp : C (neg p)
      · simp [modified, hp, hnp]
      · simp [modified, hp, hnp, inv p, hM.1 p]
  · intro p q h hmp
    rcases hmp with hp | ⟨hp, hnp⟩
    · exact Or.inl (closed p q h hp)
    · exact Or.inr ⟨hM.2 p q h hp, fun hnq => hnp (closed (neg q) (neg p) (contra p q h) hnq)⟩

theorem model_reach {R : L → L → Prop} {neg : L → L} {M : L → Prop}
    (hM : Model R neg M) {p q : L} (h : Reach R p q) (hp : M p) : M q := by
  induction h with
  | refl => exact hp
  | @tail a b _ e ih => exact hM.2 a b e ih

-- Exact pairwise test for a set of unit pins in an already satisfiable
-- Boolean implication system. No finiteness is required for this implication lemma.
theorem pins_extend_iff {R : L → L → Prop} {neg : L → L} {P M : L → Prop}
    (inv : ∀ p, neg (neg p) = p)
    (contra : ∀ p q, R p q → R (neg q) (neg p))
    (hM : Model R neg M) :
    (∃ M' : L → Prop, Model R neg M' ∧ ∀ p, P p → M' p) ↔
    (∀ p q, P p → P q → ¬ Reach R p (neg q)) := by
  constructor
  · rintro ⟨M', hM', pins⟩ p q hp hq h
    exact (hM'.1 q).mp (model_reach hM' h (pins p hp)) (pins q hq)
  · intro h
    let C : L → Prop := fun x => ∃ p, P p ∧ Reach R p x
    have hc : ∀ x, C x → ¬ C (neg x) := by
      rintro x ⟨p, hp, hpx⟩ ⟨q, hq, hqx⟩
      have hxq := reach_contra contra hqx
      rw [inv x] at hxq
      exact h p q hp hq (reach_trans hpx hxq)
    have hclosed : ∀ a b, R a b → C a → C b := by
      rintro a b hab ⟨p, hp, hpa⟩
      exact ⟨p, hp, Reach.tail hpa hab⟩
    refine ⟨modified neg M C, modified_model inv contra hM hc hclosed, ?_⟩
    intro p hp
    exact Or.inl ⟨p, hp, Reach.refl⟩

-- Intersecting two genuine 2-element palettes is specific to three colors.
theorem two_palette_intersection : ∀ a b c d : Fin 3,
    a ≠ b → c ≠ d → a = c ∨ a = d ∨ b = c ∨ b = d := by decide

-- Rank convention for one-sided grounded L: ordered anchors, increasing
-- height gives a conflict if the left segment reaches the right anchor.
theorem crossing_rank_contact (a b c d ra rb ha hb hc hd : Nat)
    (_hab : a < b) (hbc : b < c) (hcd : c < d)
    (hac : c < ra ∧ ha < hc) (hbd : d < rb ∧ hb < hd) :
    (b < ra ∧ ha < hb) ∨ (c < rb ∧ hb < hc) := by omega

#print axioms reach_contra
#print axioms pins_extend_iff
#print axioms two_palette_intersection
#print axioms crossing_rank_contact

end Agent107
