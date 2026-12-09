import Std

/-! Literal one-step trace box. H is the positive free-site predicate.
    We formalize the earliest eligible spot in backward-then-forward order,
    and characterize the full interval of budgets that selects a prescribed
    pivot with all other sites in [l,h] occupied and l-1 free when present. -/
namespace NaplesTraceBox82

def Eligible (a r q : Nat) : Prop := 0 < q ∧ q ≤ a ∧ a ≤ q + r

def Chooses (H : Nat → Prop) (a r p : Nat) : Prop :=
  H p ∧ 0 < p ∧
  ((p ≤ a ∧ Eligible a r p ∧ ∀ q, H q → Eligible a r q → q ≤ p) ∨
   (a < p ∧ (∀ q, H q → ¬ Eligible a r q) ∧
      ∀ q, H q → a < q → p ≤ q))

def Box (l a p r : Nat) : Prop :=
  (p < a → a ≤ p + r) ∧ (a < p → 1 < l → r ≤ a-l)

/-- The box is exact for every exterior free set: only the nearest
    preceding free sentinel matters. No assumption on holes beyond h. -/
theorem choice_iff_box (H : Nat → Prop) (l h a p r : Nat)
    (hl : 0 < l) (ha : l ≤ a ∧ a ≤ h) (hp : l ≤ p ∧ p ≤ h)
    (hf : H p) (hi : ∀ q, H q → l ≤ q → q ≤ h → q = p)
    (hs : 1 < l → H (l-1)) :
    Chooses H a r p ↔ Box l a p r := by
  constructor
  · intro hc
    obtain ⟨_,_,hc⟩ := hc
    constructor
    · intro hpa
      rcases hc with hback|hfor
      · exact hback.2.1.2.2
      · omega
    · intro hap hl1
      rcases hc with hback|hfor
      · omega
      · have he := hfor.2.1 (l-1) (hs hl1)
        unfold Eligible at he
        omega
  · intro hb
    refine ⟨hf,by omega,?_⟩
    by_cases hpa : p ≤ a
    · left
      refine ⟨hpa,⟨by omega,hpa,?_⟩,?_⟩
      · by_cases he : p < a
        · exact hb.1 he
        · omega
      · intro q hq he
        have hqa := he.2.1
        by_cases hql : l ≤ q
        · have := hi q hq hql (by omega)
          omega
        · omega
    · right
      have hap : a < p := by omega
      refine ⟨hap,?_,?_⟩
      · intro q hq he
        obtain ⟨hq0,hqa,he⟩ := he
        by_cases hql : l ≤ q
        · have := hi q hq hql (by omega)
          omega
        · have hl1 : 1 < l := by omega
          have := hb.2 hap hl1
          omega
      · intro q hq haq
        by_cases hqh : q ≤ h
        · have := hi q hq (by omega) hqh
          omega
        · omega

/-- With the source car-index cap, the box is a closed integer interval. -/
theorem box_interval (l a p r k : Nat) (hl : 0 < l) (ha : l ≤ a)
    (hr : r ≤ k) :
    Box l a p r ↔
    (if p < a then a-p else 0) ≤ r ∧
      r ≤ (if a < p ∧ 1 < l then min k (a-l) else k) := by
  unfold Box
  by_cases hpa : p < a
  · have hn : ¬ a < p := by omega
    simp [hpa,hn,hr]
    omega
  · by_cases hap : a < p
    · by_cases hl1 : 1 < l
      · simp [hpa,hap,hl1]
        omega
      · simp [hpa,hap,hl1,hr]
    · simp [hpa,hap,hr]

/-- The same logic proves that two budgets with identical trace-box
    membership make precisely the same prescribed pivot choice. -/
theorem choice_constant_on_box (H : Nat → Prop) (l h a p r r' : Nat)
    (hl : 0 < l) (ha : l ≤ a ∧ a ≤ h) (hp : l ≤ p ∧ p ≤ h)
    (hf : H p) (hi : ∀ q, H q → l ≤ q → q ≤ h → q = p)
    (hs : 1 < l → H (l-1))
    (he : Box l a p r ↔ Box l a p r') :
    Chooses H a r p ↔ Chooses H a r' p :=
  (choice_iff_box H l h a p r hl ha hp hf hi hs).trans
    (he.trans (choice_iff_box H l h a p r' hl ha hp hf hi hs).symm)

#print axioms choice_iff_box
#print axioms box_interval
#print axioms choice_constant_on_box
end NaplesTraceBox82
