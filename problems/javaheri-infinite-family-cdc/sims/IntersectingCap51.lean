import Std

set_option maxHeartbeats 0
namespace IntersectingCap51
abbrev Strand := Nat × Nat

def intersects (p q : Strand) : Prop := p.1=q.1 ∨ p.1=q.2 ∨ p.2=q.1 ∨ p.2=q.2

def pairwiseIntersecting (L : List Strand) : Prop :=
  ∀ p ∈ L, ∀ q ∈ L, intersects p q

def cross (a b : Bool) : Nat := if a = b then 0 else 1

def capTerm (x y : Nat → Bool) (p : Strand) : Nat :=
  cross (x p.1) (y p.1) + cross (y p.1) (y p.2) + cross (y p.2) (x p.2)

def uniformTerm (x : Nat → Bool) (z : Bool) (p : Strand) : Nat :=
  cross (x p.1) z + cross (x p.2) z

def countTerm (j : Nat) (p : Strand) : Nat := if p.1=j ∨ p.2=j then 1 else 0

def capCost (L : List Strand) (x y : Nat → Bool) : Nat := (L.map (capTerm x y)).sum

def uniformCost (L : List Strand) (x : Nat → Bool) (z : Bool) : Nat :=
  (L.map (uniformTerm x z)).sum

def degree (L : List Strand) (j : Nat) : Nat := (L.map (countTerm j)).sum

private theorem sum_le_sum {α : Type} (L : List α) (f g : α → Nat)
    (h : ∀ a ∈ L, f a ≤ g a) : (L.map f).sum ≤ (L.map g).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem strand_bound (x1 x2 y1 y2 z : Bool) (h : y1=z ∨ y2=z) :
    cross x1 z + cross x2 z ≤ cross x1 y1 + cross y1 y2 + cross y2 x2 := by
  cases x1 <;> cases x2 <;> cases y1 <;> cases y2 <;> cases z <;>
    simp [cross] at *

theorem choose_uniform_side (L : List Strand) (y : Nat → Bool)
    (h : pairwiseIntersecting L) :
    ∃ z : Bool, ∀ p ∈ L, y p.1=z ∨ y p.2=z := by
  classical
  by_cases he : ∃ q ∈ L, y q.1=false ∧ y q.2=false
  · obtain ⟨q,hq,hq1,hq2⟩ := he
    refine ⟨false, ?_⟩
    intro p hp
    have hi := h p hp q hq
    unfold intersects at hi
    rcases hi with h1|h2|h3|h4
    · left; rw [h1,hq1]
    · left; rw [h2,hq2]
    · right; rw [h3,hq1]
    · right; rw [h4,hq2]
  · refine ⟨true, ?_⟩
    intro p hp
    cases h1 : y p.1 <;> cases h2 : y p.2 <;> simp_all
    exact Bool.noConfusion (h2.symm.trans (he p.1 p.2 hp h1))

theorem cap_uniform_projection (L : List Strand) (x y : Nat → Bool)
    (h : pairwiseIntersecting L) : ∃ z : Bool, uniformCost L x z ≤ capCost L x y := by
  obtain ⟨z,hz⟩ := choose_uniform_side L y h
  refine ⟨z, sum_le_sum L _ _ ?_⟩
  intro p hp
  exact strand_bound _ _ _ _ _ (hz p hp)

private theorem twice_degree (L : List Strand) (j : Nat) :
    (L.map (fun p => 2 * countTerm j p)).sum = 2 * degree L j := by
  induction L with
  | nil => simp [degree]
  | cons a L ih =>
    simp only [List.map_cons, List.sum_cons, degree] at *
    omega

theorem cap_spoke_projection (L : List Strand) (x y : Nat → Bool) (j : Nat)
    (h : pairwiseIntersecting L) (hx : x j ≠ y j) :
    2 * degree L j ≤ capCost L x y ∨ uniformCost L x (y j) ≤ capCost L x y := by
  classical
  by_cases he : ∃ q ∈ L, y q.1 ≠ y j ∧ y q.2 ≠ y j
  · obtain ⟨q,hq,hq1,hq2⟩ := he
    left
    have hs : (L.map (fun p => 2 * countTerm j p)).sum ≤ capCost L x y := by
      apply sum_le_sum
      intro p hp
      by_cases hj : p.1=j ∨ p.2=j
      · have hi := h p hp q hq
        unfold intersects at hi
        rcases hj with hj1|hj2
        · have hb : y p.2 ≠ y j := by
            rcases hi with h1|h2|h3|h4
            · exact False.elim (hq1 (by rw [← h1,hj1]))
            · exact False.elim (hq2 (by rw [← h2,hj1]))
            · rw [h3]; exact hq1
            · rw [h4]; exact hq2
          simp [countTerm, hj1, capTerm, cross, hx, Ne.symm hb]
        · have hb : y p.1 ≠ y j := by
            rcases hi with h1|h2|h3|h4
            · rw [h1]; exact hq1
            · rw [h2]; exact hq2
            · exact False.elim (hq1 (by rw [← h3,hj2]))
            · exact False.elim (hq2 (by rw [← h4,hj2]))
          simp [countTerm, hj2, capTerm, cross, Ne.symm hx, hb]
          <;> omega
      · simp [countTerm, hj]
    rwa [twice_degree] at hs
  · right
    apply sum_le_sum
    intro p hp
    have hz : y p.1=y j ∨ y p.2=y j := by
      by_cases h1 : y p.1 = y j
      · exact Or.inl h1
      by_cases h2 : y p.2 = y j
      · exact Or.inr h2
      exact False.elim (he ⟨p,hp,h1,h2⟩)
    exact strand_bound _ _ _ _ _ hz

#print axioms strand_bound
#print axioms choose_uniform_side
#print axioms cap_uniform_projection
#print axioms cap_spoke_projection
end IntersectingCap51
