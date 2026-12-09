import Lean

namespace HeterogeneousChain25

/-- A gap between the maximal suffix endpoint and minimal prefix endpoint
    supplies a strictly increasing tuple avoiding every residual-singleton interval. -/
theorem gap_tuple (p q : Nat → Nat) (s t i : Nat)
    (hi : 1 ≤ i ∧ i < t)
    (hp : ∀ j, 1 ≤ j → j < t → 1 ≤ p j ∧ p j ≤ s)
    (hq : ∀ j, 2 ≤ j → j ≤ t → 1 ≤ q j ∧ q j ≤ s)
    (hps : ∀ j, 1 ≤ j → j + 1 < t → p j < p (j+1))
    (hqs : ∀ j, 2 ≤ j → j < t → q j < q (j+1))
    (hgap : q (i+1) < p i) :
    ∃ f : Nat → Nat,
      (∀ j, 1 ≤ j → j ≤ t → 1 ≤ f j ∧ f j ≤ s) ∧
      (∀ j, 1 ≤ j → j < t → f j < f (j+1)) ∧
      (∀ j, 1 ≤ j → j ≤ t → f j ≤ p (j-1) ∨ q (j+1) ≤ f j) := by
  refine ⟨fun j => if j ≤ i then q (j+1) else p (j-1), ?_, ?_, ?_⟩
  · intro j hj hjt
    by_cases h : j ≤ i
    · simp only [ite_eq_left h]
      exact hq (j+1) (by omega) (by omega)
    · simp only [ite_eq_right h]
      exact hp (j-1) (by omega) (by omega)
  · intro j hj hjt
    by_cases h : j < i
    · simp only [ite_eq_left (show j ≤ i by omega), ite_eq_left (show j+1 ≤ i by omega)]
      exact hqs (j+1) (by omega) (by omega)
    · by_cases he : j = i
      · subst j
        simp only [ite_eq_left (Nat.le_refl i), ite_eq_right (show ¬ i+1 ≤ i by omega)]
        simpa using hgap
      · simp only [ite_eq_right (show ¬ j ≤ i by omega), ite_eq_right (show ¬ j+1 ≤ i by omega)]
        have e : j + 1 - 1 = j := by omega
        rw [e]
        have h' := hps (j-1) (by omega) (by omega)
        have e' : j-1+1 = j := by omega
        simpa only [e'] using h'
  · intro j _ _
    by_cases h : j ≤ i
    · simp only [ite_eq_left h]
      exact Or.inr (Nat.le_refl _)
    · simp only [ite_eq_right h]
      exact Or.inl (Nat.le_refl _)

/-- If every full tuple has a singleton interval hit, no strict endpoint gap survives. -/
theorem endpoint_rigidity (p q : Nat → Nat) (s t : Nat)
    (hp : ∀ j, 1 ≤ j → j < t → 1 ≤ p j ∧ p j ≤ s)
    (hq : ∀ j, 2 ≤ j → j ≤ t → 1 ≤ q j ∧ q j ≤ s)
    (hps : ∀ j, 1 ≤ j → j + 1 < t → p j < p (j+1))
    (hqs : ∀ j, 2 ≤ j → j < t → q j < q (j+1))
    (hno : ∀ j, 1 ≤ j → j < t → q (j+1) ≤ p j)
    (hcover : ∀ f : Nat → Nat,
      (∀ j, 1 ≤ j → j ≤ t → 1 ≤ f j ∧ f j ≤ s) →
      (∀ j, 1 ≤ j → j < t → f j < f (j+1)) →
      ∃ j, 1 ≤ j ∧ j ≤ t ∧ p (j-1) < f j ∧ f j < q (j+1)) :
    ∀ i, 1 ≤ i → i < t → p i = q (i+1) := by
  intro i hi hit
  have hn := hno i hi hit
  apply Classical.byContradiction
  intro hne
  have hg : q (i+1) < p i := by omega
  obtain ⟨f, hf, hs, ho⟩ := gap_tuple p q s t i ⟨hi,hit⟩ hp hq hps hqs hg
  obtain ⟨j,hj,hjt,hleft,hright⟩ := hcover f hf hs
  rcases ho j hj hjt with h | h <;> omega

/-- Every increasing tuple meets the open gaps between consecutive cutoff ranks. -/
theorem cutoff_cover (h f : Nat → Nat) (s t : Nat) (ht : 1 ≤ t)
    (h0 : h 0 = 0) (hend : h t = s+1)
    (hf : ∀ j, 1 ≤ j → j ≤ t → 1 ≤ f j ∧ f j ≤ s)
    (hs : ∀ j, 1 ≤ j → j < t → f j < f (j+1)) :
    ∃ j, 1 ≤ j ∧ j ≤ t ∧ h (j-1) < f j ∧ f j < h j := by
  apply Classical.byContradiction
  intro hn
  have step : ∀ j, 1 ≤ j → j ≤ t → h (j-1) < f j → h j ≤ f j := by
    intro j hj hjt hprev
    apply Classical.byContradiction
    intro hlt
    exact hn ⟨j,hj,hjt,hprev,by omega⟩
  have all : ∀ j, 1 ≤ j → j ≤ t → h j ≤ f j := by
    intro j
    induction j with
    | zero => omega
    | succ j ih =>
      intro hj hjt
      apply step (j+1) hj hjt
      simp only [Nat.add_sub_cancel]
      by_cases hz : j = 0
      · subst j
        rw [h0]
        exact (hf 1 (by omega) (by omega)).1
      · have hb := ih (by omega) (by omega)
        have hc := hs j (by omega) (by omega)
        omega
  have ha := all t ht (Nat.le_refl t)
  have hb := (hf t ht (Nat.le_refl t)).2
  omega

/-- Odd row path U and even row path V (sharing only the final endpoint). -/
def u (j : Nat) : Nat := 2*j+1
def v (s j : Nat) : Nat := min (2*j+2) (2*s+1)

def pairU (j : Nat) : Nat × Nat := (u j,u (j+1))
def pairV (s j : Nat) : Nat × Nat := (v s j,v s (j+1))
def pairA (s j : Nat) : Nat × Nat := if j%2=0 then pairU j else pairV s j
def pairB (s j : Nat) : Nat × Nat := if j%2=0 then pairV s j else pairU j

/-- A generic alternating choice; offset 0 or 1. -/
def pairC (s e j : Nat) : Nat × Nat := if (j+e)%2=0 then pairU j else pairV s j

theorem pairU_bounds (s j : Nat) (hj : j < s) :
    1 ≤ (pairU j).1 ∧ (pairU j).1 < (pairU j).2 ∧
    (pairU j).2 ≤ 2*s+1 ∧ 2*j+1 ≤ (pairU j).1 ∧ (pairU j).2 ≤ 2*j+4 := by
  simp [pairU,u]
  omega

theorem pairV_bounds (s j : Nat) (hj : j < s) :
    1 ≤ (pairV s j).1 ∧ (pairV s j).1 < (pairV s j).2 ∧
    (pairV s j).2 ≤ 2*s+1 ∧ 2*j+1 ≤ (pairV s j).1 ∧ (pairV s j).2 ≤ 2*j+4 := by
  unfold pairV v
  simp only
  rw [Nat.min_eq_left (show 2*j+2 ≤ 2*s+1 by omega)]
  by_cases h : 2*(j+1)+2 ≤ 2*s+1
  · rw [Nat.min_eq_left h]
    omega
  · rw [Nat.min_eq_right (by omega)]
    omega

theorem pairC_bounds (s e j : Nat) (hj : j < s) :
    1 ≤ (pairC s e j).1 ∧ (pairC s e j).1 < (pairC s e j).2 ∧
    (pairC s e j).2 ≤ 2*s+1 ∧ 2*j+1 ≤ (pairC s e j).1 ∧ (pairC s e j).2 ≤ 2*j+4 := by
  unfold pairC
  split
  · exact pairU_bounds s j hj
  · exact pairV_bounds s j hj

/-- At consecutive ranks alternating pairs are disjoint, and the two
    ordered coordinates separately increase. -/
theorem consecutive_pairs (s e j : Nat) (hj : j+1 < s) :
    (pairC s e j).1 < (pairC s e (j+1)).1 ∧
    (pairC s e j).2 < (pairC s e (j+1)).2 ∧
    (pairC s e j).2 ≠ (pairC s e (j+1)).1 := by
  unfold pairC
  by_cases h : (j+e)%2=0
  · have h' : ¬ (j+1+e)%2=0 := by omega
    simp only [ite_eq_left h, ite_eq_right h']
    unfold pairU pairV u v
    simp only
    rw [Nat.min_eq_left (show 2*(j+1)+2 ≤ 2*s+1 by omega)]
    by_cases hz : 2*(j+1+1)+2 ≤ 2*s+1
    · rw [Nat.min_eq_left hz]
      omega
    · rw [Nat.min_eq_right (by omega)]
      omega
  · have h' : (j+1+e)%2=0 := by omega
    simp only [ite_eq_right h, ite_eq_left h']
    unfold pairU pairV u v
    simp only
    rw [Nat.min_eq_left (show 2*j+2 ≤ 2*s+1 by omega),
        Nat.min_eq_left (show 2*(j+1)+2 ≤ 2*s+1 by omega)]
    omega

/-- Every rank pair is disjoint from all later rank pairs.  Both coordinate
    lists are increasing, so each alternating assignment is two disjoint chains. -/
theorem all_pairs_disjoint (s e j k : Nat) (hjk : j < k) (hk : k < s) :
    (pairC s e j).1 < (pairC s e k).1 ∧
    (pairC s e j).2 < (pairC s e k).2 ∧
    (pairC s e j).2 ≠ (pairC s e k).1 := by
  by_cases h : k=j+1
  · subst k
    exact consecutive_pairs s e j hk
  · have hj := pairC_bounds s e j (by omega)
    have hl := pairC_bounds s e k hk
    omega

/-- Pointwise equality of the two alternating assignments' costs and the
    two adjacent-endpoint witness paths' costs. -/
def pairCost (a : Nat → Nat → Nat) (j : Nat) (p : Nat × Nat) : Nat := a p.1 j + a p.2 j

theorem alternating_cost (a : Nat → Nat → Nat) (s j : Nat) :
    pairCost a j (pairC s 0 j) + pairCost a j (pairC s 1 j) =
      pairCost a j (pairU j) + pairCost a j (pairV s j) := by
  unfold pairC
  simp only [Nat.add_zero]
  by_cases h : j%2=0
  · have h' : ¬ (j+1)%2=0 := by omega
    simp only [ite_eq_left h, ite_eq_right h']
  · have h' : (j+1)%2=0 := by omega
    simp only [ite_eq_right h,ite_eq_left h']
    omega

theorem min_max_of_costs (a b c d : Nat) (h : a+b=c+d) : min a b ≤ max c d := by omega

theorem compression_obstruction (s m V D B : Nat)
    (hs : 2 ≤ s) (hm : m=2*s+1)
    (hv : V ≤ m-(s+1)+B) (hd : m-2+B ≤ D) : V+s-1 ≤ D := by omega

theorem triple_overlap_count (s : Nat) (hs : 2 ≤ s) : 3*(s+1)-3 > 2*s+1 := by omega

theorem all_field_mixed_budget :
    let h := 1; let l := 4; let m := 2*(h+l)+2
    let V := 1+25*h+5*l; let D := 1+19*h+4*l
    let W := m-2+3*m
    V=46 ∧ D=36 ∧ W=46 ∧ V≤W ∧ V-D=10 := by decide

theorem odd_char_mixed_budget :
    let h := 1; let l := 2; let m := 2*(h+l)+2
    let V := 1+19*h+5*l; let D := 1+14*h+4*l
    let W := m-2+3*m
    V=30 ∧ D=23 ∧ W=30 ∧ V≤W ∧ V-D=7 := by decide

theorem odd_char_medium_budget :
    let h := 1; let l := 1; let m := 2*(h+l)+2
    let V := 1+19*h+15*l; let D := 1+14*h+12*l
    let W := m-2+7*m
    V=35 ∧ D=27 ∧ W=46 ∧ V≤W ∧ V-D=8 := by decide

#print axioms gap_tuple
#print axioms endpoint_rigidity
#print axioms cutoff_cover
#print axioms pairC_bounds
#print axioms consecutive_pairs
#print axioms all_pairs_disjoint
#print axioms alternating_cost
#print axioms min_max_of_costs
#print axioms compression_obstruction
#print axioms triple_overlap_count
#print axioms all_field_mixed_budget
#print axioms odd_char_mixed_budget
#print axioms odd_char_medium_budget
end HeterogeneousChain25
