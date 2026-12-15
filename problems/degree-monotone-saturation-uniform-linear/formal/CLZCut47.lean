import Std

namespace CLZCut47

-- Component labels: 0 is the separator, positive labels identify
-- components of its complement. Adjacent positive labels must agree.
def valid : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: xs => (x = 0 ∨ y = 0 ∨ x = y) ∧ valid (y :: xs)

def sep : List Nat → Nat
  | [] => 0
  | x :: xs => (if x = 0 then 1 else 0) + sep xs

def first : List Nat → Nat
  | [] => 0
  | x :: _ => if x = 0 then 0 else 1

theorem first_le_one (xs : List Nat) : first xs ≤ 1 := by
  cases xs with
  | nil => simp [first]
  | cons x xs => by_cases hx : x = 0 <;> simp [first, hx]

-- A cover of the visited components, with at most one label per
-- maximal outside segment. If the path begins in the separator,
-- the extra +1 term disappears.
theorem cover (xs : List Nat) (hv : valid xs) :
    ∃ ys : List Nat, (∀ a, a ≠ 0 → a ∈ xs → a ∈ ys) ∧
      ys.length ≤ sep xs + first xs := by
  induction xs with
  | nil => exact ⟨[], by simp, by simp [sep, first]⟩
  | cons x xs ih =>
    cases xs with
    | nil =>
      by_cases hx : x = 0
      · subst x
        exact ⟨[], by simp, by simp [sep, first]⟩
      · exact ⟨[x], by simp, by simp [sep, first, hx]⟩
    | cons y xs =>
      have h := hv.2
      obtain ⟨ys, hm, hl⟩ := ih h
      by_cases hx : x = 0
      · refine ⟨ys, ?_, ?_⟩
        · intro a ha ham
          apply hm a ha
          rcases List.mem_cons.mp ham with he | ht
          · exact False.elim (ha (he.trans hx))
          · exact ht
        · have hb := first_le_one (y :: xs)
          simp [sep, first, hx] at hl hb ⊢
          omega
      · by_cases hy : y = 0
        · refine ⟨x :: ys, ?_, ?_⟩
          · intro a ha ham
            rcases List.mem_cons.mp ham with he | ht
            · exact List.mem_cons.mpr (Or.inl he)
            · exact List.mem_cons.mpr (Or.inr (hm a ha ht))
          · simp [sep, first, hx, hy] at hl ⊢
            omega
        · have he : x = y := by
            rcases hv.1 with h0 | h0 | he
            · exact False.elim (hx h0)
            · exact False.elim (hy h0)
            · exact he
          refine ⟨ys, ?_, ?_⟩
          · intro a ha ham
            apply hm a ha
            rcases List.mem_cons.mp ham with ha' | ht
            · exact List.mem_cons.mpr (Or.inl (ha'.trans he))
            · exact ht
          · simp [sep, first, hx, hy] at hl ⊢
            omega

theorem visited_bound (xs labels : List Nat) (hv : valid xs)
    (hn : labels.Nodup) (hpos : ∀ a ∈ labels, a ≠ 0)
    (hm : ∀ a ∈ labels, a ∈ xs) :
    labels.length ≤ sep xs + first xs := by
  obtain ⟨ys, hys, hy⟩ := cover xs hv
  have hsub : labels ⊆ ys := fun a ha => hys a (hpos a ha) (hm a ha)
  exact Nat.le_trans (hn.length_le_of_subset hsub) hy

theorem endpoint_in_cut (xs labels : List Nat) (hv : valid (0 :: xs))
    (hn : labels.Nodup) (hpos : ∀ a ∈ labels, a ≠ 0)
    (hm : ∀ a ∈ labels, a ∈ 0 :: xs) :
    labels.length ≤ sep (0 :: xs) := by
  simpa [first] using visited_bound (0 :: xs) labels hv hn hpos hm

-- The slot contradictions used to force a clique separator and then a
-- small complementary component. c' counts components actually visited.
theorem no_nonedge_inside_cut (s c cp used : Nat)
    (hc : s+1 ≤ c) (hmiss : c ≤ cp+1)
    (hu : used+1 ≤ s) (hslots : cp ≤ used) : False := by omega

theorem no_nonedge_to_large_components (s c cp used extra : Nat)
    (hc : s+1 ≤ c) (hmiss : c ≤ cp)
    (hused : used+extra ≤ s) (hslots : cp ≤ used+extra) : False := by omega

-- A clique separator S has external incidence capacity s(q-s+1).
-- At s=q, c>=q+1 nonempty attached components are impossible.
theorem cut_size_q_impossible (q s c ext : Nat) (hs : s=q)
    (hc : s+1≤c) (ha : c≤ext) (hb : ext≤s*(q-s+1)) : False := by
  subst s
  simp at hb
  omega

-- Tight incidence budgets force every remaining component to have
-- exactly one attachment, and every separator vertex to attain capacity.
theorem tight_incidence (s c budget used rest : Nat)
    (hc : s+1≤c) (hr : c-1≤rest) (hu : budget=used+s)
    (he : used+rest≤budget) : c=s+1 ∧ rest=s ∧ used+rest=budget := by omega

theorem pair_component_at_large_cut_impossible (s c ext pair rest : Nat)
    (hs : 3≤s) (hc : s+1≤c) (hp : 2*s-2≤pair)
    (hr : c-1≤rest) (ha : pair+rest≤ext) (hb : ext≤2*s) : False := by omega

-- A nonedge witness, after removing its endpoint, misses at most one
-- vertex in the twice-deleted graph. Two nontrivial components preclude it.
theorem twice_deleted_disconnected (b a d p : Nat)
    (ha : 2≤a) (hd : 2≤d)
    (hpath : b≤p+3) (hmiss : p+a+2≤b ∨ p+d+2≤b) : False := by omega

-- In the q=4 case an adjacent two-cut has total outside capacity six;
-- two components need at least three each. Both cut vertices have degree
-- four, and each component uses exactly three edges.
theorem four_regular_cut_capacity (du dv ea eb : Nat)
    (hu : du≤4) (hv : dv≤4) (ha : 3≤ea) (hb : 3≤eb)
    (hcap : ea+eb+2≤du+dv) : du=4 ∧ dv=4 ∧ ea=3 ∧ eb=3 := by omega

-- At a 1/2 split of a three-edge boundary, the opposite component
-- has the reverse 2/1 split, since both cut vertices have three edges.
theorem four_cut_split (ua va ub vb : Nat)
    (ha : ua+va=3) (hu : ua+ub=3) (hv : va+vb=3)
    (hp : 1≤ua ∧ 1≤va) :
    (ua=2 ∧ va=1 ∧ ub=1 ∧ vb=2) ∨
    (ua=1 ∧ va=2 ∧ ub=2 ∧ vb=1) := by omega

#print axioms visited_bound
#print axioms endpoint_in_cut
#print axioms no_nonedge_inside_cut
#print axioms no_nonedge_to_large_components
#print axioms cut_size_q_impossible
#print axioms tight_incidence
#print axioms pair_component_at_large_cut_impossible
#print axioms twice_deleted_disconnected
#print axioms four_regular_cut_capacity
#print axioms four_cut_split
end CLZCut47
