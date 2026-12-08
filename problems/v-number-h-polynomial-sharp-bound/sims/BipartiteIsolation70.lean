import Std

namespace Isolation70

abbrev Graph (V : Type) := V → V → Prop

def Independent {V : Type} (E : Graph V) (S : List V) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ¬ E x y

def Covers {V : Type} (E : Graph V) (S : List V) : Prop :=
  ∀ x y, E x y → (∃ s ∈ S, E x s) ∨ (∃ s ∈ S, E y s)

def Isolates {V : Type} (E : Graph V) (S : List V) : Prop :=
  ∀ x y, E x y → ∃ s ∈ S, s = x ∨ s = y ∨ E x s ∨ E y s

def TotalDominates {V : Type} (E : Graph V) (T : List V) : Prop :=
  ∀ x, ∃ t ∈ T, E x t

def Bipartition {V : Type} (E : Graph V) (c : V → Bool) : Prop :=
  ∀ x y, E x y → c x ≠ c y

-- Literal closed-neighborhood definition equals the open-neighborhood cover
-- on independent sets in undirected graphs.
theorem isolation_iff_cover {V : Type} {E : Graph V} {S : List V}
    (sym : ∀ x y, E x y → E y x) : Isolates E S ↔ Covers E S := by
  constructor
  · intro h x y he
    obtain ⟨s, hs, h⟩ := h x y he
    rcases h with rfl | rfl | hx | hy
    · exact Or.inr ⟨s, hs, sym _ _ he⟩
    · exact Or.inl ⟨s, hs, he⟩
    · exact Or.inl ⟨s, hs, hx⟩
    · exact Or.inr ⟨s, hs, hy⟩
  · intro h x y he
    rcases h x y he with ⟨s, hs, hx⟩ | ⟨s, hs, hy⟩
    · exact ⟨s, hs, Or.inr (Or.inr (Or.inl hx))⟩
    · exact ⟨s, hs, Or.inr (Or.inr (Or.inr hy))⟩

-- Color b part of any total dominating set is an independent isolating set.
theorem split_total {V : Type} {E : Graph V} {c : V → Bool}
    (hc : Bipartition E c) {T : List V} (ht : TotalDominates E T) (b : Bool) :
    Independent E (T.filter (fun x => c x == b)) ∧
      Covers E (T.filter (fun x => c x == b)) := by
  constructor
  · intro x hx y hy he
    have hx' : c x = b := by simpa using (List.mem_filter.mp hx).2
    have hy' : c y = b := by simpa using (List.mem_filter.mp hy).2
    exact (hc x y he) (hx'.trans hy'.symm)
  · intro x y he
    have hxy := hc x y he
    by_cases h : c x = b
    · obtain ⟨s, hs, hys⟩ := ht y
      have hs' : c s = b := by
        have hsne := hc y s hys
        cases b <;> cases hcx : c x <;> cases hcy : c y <;> cases hcs : c s <;>
          simp_all
      exact Or.inr ⟨s, List.mem_filter.mpr ⟨hs, by simp [hs']⟩, hys⟩
    · obtain ⟨s, hs, hxs⟩ := ht x
      have hs' : c s = b := by
        have hsne := hc x s hxs
        cases b <;> cases hcx : c x <;> cases hcs : c s <;> simp_all
      exact Or.inl ⟨s, List.mem_filter.mpr ⟨hs, by simp [hs']⟩, hxs⟩

theorem filter_two_lengths {V : Type} (T : List V) (c : V → Bool) :
    (T.filter (fun x => c x == true)).length +
      (T.filter (fun x => c x == false)).length = T.length := by
  induction T with
  | nil => rfl
  | cons x xs ih =>
    simp at ih
    cases h : c x <;> simp [List.filter, h] <;> omega

-- A lower bound k for ALL independent isolating sets implies 2k ≤ every
-- total dominating set. No enumeration or graph-size assumption.
theorem total_lower {V : Type} {E : Graph V} {c : V → Bool}
    (hc : Bipartition E c) {k : Nat}
    (hk : ∀ S : List V, Independent E S → Covers E S → k ≤ S.length)
    {T : List V} (ht : TotalDominates E T) : 2*k ≤ T.length := by
  obtain ⟨hi1, hh1⟩ := split_total hc ht true
  obtain ⟨hi0, hh0⟩ := split_total hc ht false
  have h1 := hk _ hi1 hh1
  have h0 := hk _ hi0 hh0
  have hsum := filter_two_lengths T c
  omega

-- The exact equality transfer, conditional only on the classical upper
-- bound for the length of a total dominating set.
theorem equality_transfer {V : Type} {E : Graph V} {c : V → Bool}
    (hc : Bipartition E c) {k n : Nat} (hn : 3*k = n)
    (hk : ∀ S : List V, Independent E S → Covers E S → k ≤ S.length)
    {T : List V} (ht : TotalDominates E T) (hT : 3*T.length ≤ 2*n) :
    T.length = 2*k ∧
      (T.filter (fun x => c x == true)).length = k ∧
      (T.filter (fun x => c x == false)).length = k := by
  obtain ⟨hi1, hh1⟩ := split_total hc ht true
  obtain ⟨hi0, hh0⟩ := split_total hc ht false
  have h1 := hk _ hi1 hh1
  have h0 := hk _ hi0 hh0
  have hsum := filter_two_lengths T c
  omega

-- Exact arbitrary-core P2-corona: tag 0 = center, 1 = internal vertex,
-- 2 = leaf. Core edges are allowed only between centers.
abbrev CV (p : Nat) := Fin p × Fin 3

def corona {p : Nat} (H : Graph (Fin p)) (x y : CV p) : Prop :=
  (x.2 = 0 ∧ y.2 = 0 ∧ H x.1 y.1) ∨
    (x.1 = y.1 ∧ ((x.2 = 0 ∧ y.2 = 1) ∨ (x.2 = 1 ∧ y.2 = 0) ∨
      (x.2 = 1 ∧ y.2 = 2) ∨ (x.2 = 2 ∧ y.2 = 1)))

def internals (p : Nat) : List (CV p) := (List.finRange p).map (fun i => (i, 1))

theorem internal_mem {p : Nat} (i : Fin p) : (i, (1 : Fin 3)) ∈ internals p := by
  exact List.mem_map.mpr ⟨i, List.mem_finRange i, rfl⟩

theorem internal_tag {p : Nat} {x : CV p} (h : x ∈ internals p) : x.2 = 1 := by
  obtain ⟨i, _, rfl⟩ := List.mem_map.mp h
  rfl

theorem corona_upper {p : Nat} (H : Graph (Fin p)) :
    Independent (corona H) (internals p) ∧ Covers (corona H) (internals p) ∧
      (internals p).length = p := by
  constructor
  · intro x hx y hy he
    have hx' := internal_tag hx
    have hy' := internal_tag hy
    simp [corona, hx', hy'] at he
  constructor
  · intro x y he
    rcases he with ⟨hx, hy, _⟩ | ⟨_, h⟩
    · exact Or.inl ⟨(x.1, 1), internal_mem x.1, Or.inr ⟨rfl, Or.inl ⟨hx, rfl⟩⟩⟩
    rcases h with ⟨hx, hy⟩ | ⟨hx, hy⟩ | ⟨hx, hy⟩ | ⟨hx, hy⟩
    · exact Or.inl ⟨(x.1, 1), internal_mem x.1, Or.inr ⟨rfl, Or.inl ⟨hx, rfl⟩⟩⟩
    · exact Or.inr ⟨(y.1, 1), internal_mem y.1, Or.inr ⟨rfl, Or.inl ⟨hy, rfl⟩⟩⟩
    · exact Or.inr ⟨(y.1, 1), internal_mem y.1, Or.inr ⟨rfl, Or.inr (Or.inr (Or.inr ⟨hy, rfl⟩))⟩⟩
    · exact Or.inl ⟨(x.1, 1), internal_mem x.1, Or.inr ⟨rfl, Or.inr (Or.inr (Or.inr ⟨hx, rfl⟩))⟩⟩
  · simp [internals]

-- Lower bound holds for every isolating list, independent or not, and
-- even with repeated vertices: outer edges require one distinct block.
theorem corona_lower {p : Nat} (H : Graph (Fin p)) {S : List (CV p)}
    (hs : Isolates (corona H) S) : p ≤ S.length := by
  have hsub : List.finRange p ⊆ S.map Prod.fst := by
    intro i _
    have he : corona H (i, 1) (i, 2) := Or.inr ⟨rfl, Or.inr (Or.inr (Or.inl ⟨rfl,rfl⟩))⟩
    obtain ⟨s, hm, h⟩ := hs _ _ he
    have hf : s.1 = i := by
      rcases h with rfl | rfl | h | h
      · rfl
      · rfl
      · rcases h with ⟨h, _, _⟩ | ⟨h, _⟩
        · simp at h
        · exact h.symm
      · rcases h with ⟨h, _, _⟩ | ⟨h, _⟩
        · simp at h
        · exact h.symm
    exact List.mem_map.mpr ⟨s, hm, hf⟩
  have h := (List.nodup_finRange p).length_le_of_subset hsub
  simpa using h

-- Literal cycle C6, with the six cyclic nearest-neighbor edges.
def cycle6 (x y : Fin 6) : Prop :=
  (x.val + 1) % 6 = y.val ∨ (y.val + 1) % 6 = x.val

instance (x y : Fin 6) : Decidable (cycle6 x y) := by unfold cycle6; infer_instance

theorem cycle6_no_singleton : ∀ x : Fin 6, ¬ Isolates cycle6 [x] := by
  unfold Isolates
  decide

theorem cycle6_pair : Independent cycle6 [0,3] ∧ Covers cycle6 [0,3] := by
  unfold Independent Covers
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  decide

theorem cycle6_lower {S : List (Fin 6)} (h : Isolates cycle6 S) : 2 ≤ S.length := by
  cases S with
  | nil =>
    obtain ⟨s, hs, _⟩ := h 0 1 (by decide)
    simp at hs
  | cons x xs =>
    cases xs with
    | nil => exact False.elim (cycle6_no_singleton x h)
    | cons y ys => simp

-- Numeric weighted equality boundary for n=3p, scaled λ = a/b > 1.
-- v ≤ p and v+d ≤ 3p−1 are the nonstar bounds.
theorem weighted_eq (p a b v d : Nat) (ha : 0 < a) (hb : 0 < b)
    (hv : v ≤ p) (hvd : v+d+1 ≤ 3*p)
    (he : a*v+b*(v+d+1) = a*p+b*(3*p)) : v=p ∧ v+d+1=3*p := by
  have h3 : a*(p-v)+a*v = a*p := by
    rw [← Nat.mul_add]; congr 1; omega
  have h4 : b*(3*p-(v+d+1))+b*(v+d+1) = b*(3*p) := by
    rw [← Nat.mul_add]; congr 1; omega
  have hz1 : a*(p-v) = 0 := by omega
  have hz2 : b*(3*p-(v+d+1)) = 0 := by omega
  rcases Nat.mul_eq_zero.mp hz1 with h | h <;> try omega
  rcases Nat.mul_eq_zero.mp hz2 with h | h <;> omega

#print axioms isolation_iff_cover
#print axioms split_total
#print axioms filter_two_lengths
#print axioms total_lower
#print axioms equality_transfer
#print axioms corona_upper
#print axioms corona_lower
#print axioms cycle6_no_singleton
#print axioms cycle6_pair
#print axioms cycle6_lower
#print axioms weighted_eq

end Isolation70
