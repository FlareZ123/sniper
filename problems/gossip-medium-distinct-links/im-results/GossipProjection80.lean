import GossipPortal80

/-! Project temporal paths onto a core. The graph-theoretic hypothesis is
that the omitted vertices retract to their unique attachment, so any call
not contained entirely in the core preserves the retraction. -/
namespace GossipProjection80
open GossipBlock80 GossipPortal80

def coreRound (H : List (V n)) (r : Round n) : Round n := fun x =>
  if x ∈ H ∧ r x ∈ H then r x else x

def coreSchedule (H : List (V n)) (s : Schedule n) : Schedule n := s.map (coreRound H)

theorem core_involution (H : List (V n)) (r : Round n) (hr : ∀ x, r (r x) = x) (x : V n) :
    coreRound H r (coreRound H r x) = x := by
  by_cases h : x ∈ H ∧ r x ∈ H
  · have h' : r x ∈ H ∧ r (r x) ∈ H := ⟨h.2,by rw [hr x]; exact h.1⟩
    simp [coreRound,h,hr]
  · simp [coreRound,h]

theorem core_valid (H : List (V n)) (s : Schedule n) (hs : valid s) : valid (coreSchedule H s) := by
  intro q hq x
  obtain ⟨r,hr,hqr⟩ := List.mem_map.mp hq
  subst q
  exact core_involution H r (hs r hr) x

def goodRetraction (H : List (V n)) (p : V n → V n) (s : Schedule n) : Prop :=
  (∀ x ∈ H, p x = x) ∧
  (∀ r ∈ s, ∀ x, (x ∈ H ∧ r x ∈ H) ∨ p (r x) = p x)

theorem project_step (H : List (V n)) (p : V n → V n) (r : Round n) (x : V n)
    (hf : ∀ x ∈ H, p x = x)
    (he : (x ∈ H ∧ r x ∈ H) ∨ p (r x) = p x) :
    p (r x) = p x ∨ p (r x) = coreRound H r (p x) := by
  rcases he with h | h
  · right
    rw [hf x h.1,hf (r x) h.2]
    simp [coreRound,h]
  · exact Or.inl h

theorem project_reach (H : List (V n)) (p : V n → V n) (s : Schedule n)
    (hp : goodRetraction H p s) (x y : V n) (h : Reach s x y) :
    Reach (coreSchedule H s) (p x) (p y) := by
  induction s generalizing x with
  | nil =>
    have he : y = x := by simpa [Reach,histories] using h
    subst y
    exact stay_mem _ _
  | cons r s ih =>
    have ht : goodRetraction H p s := ⟨hp.1,fun q hq => hp.2 q (List.mem_cons_of_mem _ hq)⟩
    change Reach (coreRound H r :: coreSchedule H s) (p x) (p y)
    rcases List.mem_append.mp h with hw | hm
    · exact prepend_wait _ _ _ _ (ih ht x hw)
    · have htail := ih ht (r x) hm
      rcases project_step H p r x hp.1 (hp.2 r (by simp) x) with he | he
      · rw [he] at htail
        exact prepend_wait _ _ _ _ htail
      · rw [he] at htail
        exact prepend_move _ _ _ _ htail

theorem restricted_reach (H : List (V n)) (s : Schedule n) (x y : V n)
    (h : Reach (coreSchedule H s) x y) : Reach s x y := by
  induction s generalizing x with
  | nil => exact h
  | cons r s ih =>
    change Reach (coreRound H r :: coreSchedule H s) x y at h
    rcases List.mem_append.mp h with hw | hm
    · exact prepend_wait r s x y (ih x hw)
    · by_cases he : x ∈ H ∧ r x ∈ H
      · simp [coreRound,he] at hm
        exact prepend_move r s x y (ih (r x) hm)
      · simp [coreRound,he] at hm
        exact prepend_wait r s x y (ih x hm)

theorem core_reach_iff (H : List (V n)) (p : V n → V n) (s : Schedule n)
    (hp : goodRetraction H p s) (x y : V n) (hx : x ∈ H) (hy : y ∈ H) :
    Reach s x y ↔ Reach (coreSchedule H s) x y := by
  constructor
  · intro h
    have h' := project_reach H p s hp x y h
    simpa [hp.1 x hx,hp.1 y hy] using h'
  · exact restricted_reach H s x y

theorem portal_core_count_eq (S H : List (V n)) (p : V n → V n) (s : Schedule n)
    (hp : goodRetraction H p s) (hS : S ⊆ H) :
    (highPairs (state s S) S).length = (highPairs (state (coreSchedule H s) S) S).length := by
  have hh (v u : V n) : (v,u) ∈ highPairs (state s S) S ↔
      (v,u) ∈ highPairs (state (coreSchedule H s) S) S := by
    simp only [highPairs,List.mem_filter,mem_state,decide_eq_true_eq]
    constructor
    · rintro ⟨⟨hu,hr⟩,hv⟩
      exact ⟨⟨hu,(core_reach_iff H p s hp u v (hS hu) (hS hv)).mp hr⟩,hv⟩
    · rintro ⟨⟨hu,hr⟩,hv⟩
      exact ⟨⟨hu,restricted_reach H s u v hr⟩,hv⟩
  apply Nat.le_antisymm
  · apply (List.filter_sublist.nodup (state_nodup s S)).length_le_of_subset
    intro a ha
    exact (hh a.1 a.2).mp ha
  · apply (List.filter_sublist.nodup (state_nodup (coreSchedule H s) S)).length_le_of_subset
    intro a ha
    exact (hh a.1 a.2).mpr ha

-- The portal-cover inequality with the middle interval actually restricted
-- to the core. The highPairs term is exactly the P in the manuscript.
theorem portal_count_core (S H : List (V n)) (p : V n → V n) (comp : V n → Nat)
    (ports members : V n → List (V n)) (A B C D E : Schedule n)
    (hr : respects S comp ports (A++B++C++D++E))
    (hv : valid (A++B++C++D++E))
    (hp : samePorts S comp ports)
    (hports : ∀ x, (ports x).length ≤ 2)
    (hmembers : ∀ x, (members x).length ≤ n/2)
    (hmem : ∀ x ∉ S, ∀ y ∉ S, comp x = comp y → y ∈ members x)
    (hcomplete : ∀ x y, Reach (A++B++C++D++E) x y)
    (hret : goodRetraction H p (B++C++D)) (hS : S ⊆ H) :
    n*n ≤ S.length * 2^A.length * n + n * (S.length * 2^E.length) + n*(n/2)
       + n*(2*2^(C++D++E).length) + n*(2*2^(A++B++C).length)
       + (highPairs (state (coreSchedule H (B++C++D)) S) S).length * (2^(A++B).length * 2^(D++E).length) := by
  rw [← portal_core_count_eq S H p (B++C++D) hret hS]
  exact portal_count S comp ports members A B C D E hr hv hp hports hmembers hmem hcomplete

#print axioms core_valid
#print axioms core_reach_iff
#print axioms portal_core_count_eq
#print axioms portal_count_core
end GossipProjection80
