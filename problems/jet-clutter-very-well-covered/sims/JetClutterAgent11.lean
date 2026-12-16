import Std

/-! Literal six-vertex, three-uniform clutter and ordinary jets.
Each unordered base edge is represented by its single increasing listing.
Every allowed triple of levels is quantified. No finite-order cutoff. -/
namespace JetClutterAgent11

abbrev Vertex := Nat × Nat

abbrev BaseEdge (x y z : Nat) : Prop :=
  (x = 0 ∧ y = 1 ∧ z = 2) ∨ (x = 1 ∧ y = 2 ∧ z = 3) ∨
  (x = 0 ∧ y = 2 ∧ z = 4) ∨ (x = 0 ∧ y = 1 ∧ z = 5)

abbrev Valid (k : Nat) (v : Vertex) : Prop := v.1 < 6 ∧ v.2 < k

abbrev Edge (k : Nat) (x y z : Vertex) : Prop :=
  BaseEdge x.1 y.1 z.1 ∧ x.2 < k ∧ y.2 < k ∧ z.2 < k ∧ x.2 + y.2 + z.2 < k

def Covers (k : Nat) (P : Vertex → Bool) : Prop :=
  ∀ x y z, Edge k x y z → P x = true ∨ P y = true ∨ P z = true

structure Minimal (k : Nat) (P : Vertex → Bool) : Prop where
  valid : ∀ v, P v = true → Valid k v
  covers : Covers k P
  minimal : ∀ Q : Vertex → Bool, Covers k Q →
    (∀ v, Q v = true → P v = true) → ∀ v, P v = true → Q v = true

def card (k : Nat) (P : Vertex → Bool) : Nat :=
  ((List.range 6).flatMap (fun i => (List.range k).map (fun j => (i,j)))).countP P

def pref (k : Nat) (a : Nat → Nat) (v : Vertex) : Bool :=
  decide (Valid k v ∧ v.2 < a v.1)

def Feasible (k : Nat) (a : Nat → Nat) : Prop :=
  ∀ x y z, BaseEdge x y z → k ≤ a x + a y + a z

def Tight (k : Nat) (a : Nat → Nat) : Prop :=
  ∀ i, i < 6 → 0 < a i → ∃ x y z, BaseEdge x y z ∧
    (i = x ∨ i = y ∨ i = z) ∧ a x + a y + a z = k

theorem base_bounds {x y z : Nat} (h : BaseEdge x y z) :
    x < 6 ∧ y < 6 ∧ z < 6 ∧ x < y ∧ y < z := by
  rcases h with h | h | h | h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;> decide

theorem prefix_hit {k : Nat} {a : Nat → Nat} {v : Vertex} :
    pref k a v = true ↔ Valid k v ∧ v.2 < a v.1 := by
  simp [pref]

theorem prefix_cover (k : Nat) (a : Nat → Nat) (hf : Feasible k a) :
    Covers k (pref k a) := by
  intro x y z he
  rcases he with ⟨hb,hx,hy,hz,hs⟩
  obtain ⟨bx,byy,bz,_,_⟩ := base_bounds hb
  have h := hf x.1 y.1 z.1 hb
  by_cases tx : x.2 < a x.1
  · exact Or.inl (prefix_hit.mpr ⟨⟨bx,hx⟩,tx⟩)
  by_cases ty : y.2 < a y.1
  · exact Or.inr (Or.inl (prefix_hit.mpr ⟨⟨byy,hy⟩,ty⟩))
  have tz : z.2 < a z.1 := by omega
  exact Or.inr (Or.inr (prefix_hit.mpr ⟨⟨bz,hz⟩,tz⟩))

-- Private edge construction at every selected copy, for arbitrary k.
theorem prefix_minimal (k : Nat) (a : Nat → Nat)
    (hf : Feasible k a) (ht : Tight k a) : Minimal k (pref k a) := by
  refine ⟨fun v hv => (prefix_hit.mp hv).1, prefix_cover k a hf, ?_⟩
  intro Q hQ hsub v hv
  obtain ⟨⟨hi,hj⟩,hva⟩ := prefix_hit.mp hv
  obtain ⟨x,y,z,he,hwhere,hsum⟩ := ht v.1 hi (by omega)
  obtain ⟨hx,hy,hz,hxy,hyz⟩ := base_bounds he
  rcases v with ⟨i,j⟩
  simp only at *
  rcases hwhere with rfl | rfl | rfl
  · have hh : Edge k (i,j) (y,a y) (z,a z) := ⟨he,hj,by omega,by omega,by omega⟩
    rcases hQ _ _ _ hh with h | h | h
    · exact h
    · have h' := (prefix_hit.mp (hsub _ h)).2
      simp at h'
    · have h' := (prefix_hit.mp (hsub _ h)).2
      simp at h'
  · have hh : Edge k (x,a x) (i,j) (z,a z) := ⟨he,by omega,hj,by omega,by omega⟩
    rcases hQ _ _ _ hh with h | h | h
    · have h' := (prefix_hit.mp (hsub _ h)).2
      simp at h'
    · exact h
    · have h' := (prefix_hit.mp (hsub _ h)).2
      simp at h'
  · have hh : Edge k (x,a x) (y,a y) (i,j) := ⟨he,by omega,by omega,hj,by omega⟩
    rcases hQ _ _ _ hh with h | h | h
    · have h' := (prefix_hit.mp (hsub _ h)).2
      simp at h'
    · have h' := (prefix_hit.mp (hsub _ h)).2
      simp at h'
    · exact h

-- Exact cardinality of a pref: its fiber length, not an assumed weight sum.
theorem count_range_lt (k a : Nat) : (List.range k).countP (fun j => decide (j < a)) = min k a := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.range_succ, List.countP_append, ih]
    simp only [List.countP_cons, List.countP_nil, Nat.zero_add, decide_eq_true_eq]
    split <;> omega

theorem count_fiber (k i : Nat) (a : Nat → Nat) (hi : i < 6) :
    ((List.range k).map (fun j => (i,j))).countP (pref k a) = min k (a i) := by
  rw [List.countP_map, ← count_range_lt k (a i)]
  apply List.countP_congr
  intro j hj
  have hlt : j < k := List.mem_range.mp hj
  simp [pref, Valid, hi, hlt]

theorem prefix_card (k : Nat) (a : Nat → Nat) (h : ∀ i, i < 6 → a i ≤ k) :
    card k (pref k a) = a 0 + a 1 + a 2 + a 3 + a 4 + a 5 := by
  unfold card
  rw [List.countP_flatMap]
  change ((List.range 6).map (fun i => ((List.range k).map (fun j => (i,j))).countP (pref k a))).sum = _
  change (((List.range k).map (fun j => (0,j))).countP (pref k a)) +
    ((((List.range k).map (fun j => (1,j))).countP (pref k a)) +
    ((((List.range k).map (fun j => (2,j))).countP (pref k a)) +
    ((((List.range k).map (fun j => (3,j))).countP (pref k a)) +
    ((((List.range k).map (fun j => (4,j))).countP (pref k a)) +
    ((((List.range k).map (fun j => (5,j))).countP (pref k a)) + 0))))) = _
  rw [count_fiber k 0 a (by decide), count_fiber k 1 a (by decide),
      count_fiber k 2 a (by decide), count_fiber k 3 a (by decide),
      count_fiber k 4 a (by decide), count_fiber k 5 a (by decide)]
  simp only [Nat.min_eq_right (h 0 (by decide)), Nat.min_eq_right (h 1 (by decide)),
    Nat.min_eq_right (h 2 (by decide)), Nat.min_eq_right (h 3 (by decide)),
    Nat.min_eq_right (h 4 (by decide)), Nat.min_eq_right (h 5 (by decide))]
  omega

abbrev GoodPair (i j : Nat) : Prop :=
  (i = 0 ∧ j = 1) ∨ (i = 0 ∧ j = 2) ∨ (i = 1 ∧ j = 2) ∨
  (i = 0 ∧ j = 3) ∨ (i = 1 ∧ j = 4) ∨ (i = 2 ∧ j = 5)

def pairWeights (k i j v : Nat) : Nat := if v = i ∨ v = j then k else 0

theorem pair_feasible (k i j : Nat) (h : GoodPair i j) : Feasible k (pairWeights k i j) := by
  intro x y z he
  rcases h with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl⟩ <;>
    rcases he with he|he|he|he <;> rcases he with ⟨rfl,rfl,rfl⟩ <;> simp [pairWeights] <;> omega

theorem pair_card (k i j : Nat) (h : GoodPair i j) : card k (pref k (pairWeights k i j)) = 2*k := by
  rw [prefix_card k _ (by intro v _; unfold pairWeights; split <;> omega)]
  rcases h with h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl⟩ <;> simp [pairWeights] <;> omega

theorem base_has_pair (P : Vertex → Bool) (hc : Covers 1 P) :
    ∃ i j, GoodPair i j ∧ P (i,0) = true ∧ P (j,0) = true := by
  have e0 := hc (0,0) (1,0) (2,0) (by decide)
  have e1 := hc (1,0) (2,0) (3,0) (by decide)
  have e2 := hc (0,0) (2,0) (4,0) (by decide)
  have e3 := hc (0,0) (1,0) (5,0) (by decide)
  by_cases h0 : P (0,0) = true
  · by_cases h1 : P (1,0) = true
    · exact ⟨0,1,by decide,h0,h1⟩
    · by_cases h2 : P (2,0) = true
      · exact ⟨0,2,by decide,h0,h2⟩
      · exact ⟨0,3,by decide,h0,by simp_all⟩
  · by_cases h1 : P (1,0) = true
    · by_cases h2 : P (2,0) = true
      · exact ⟨1,2,by decide,h1,h2⟩
      · exact ⟨1,4,by decide,h1,by simp_all⟩
    · exact ⟨2,5,by decide,by simp_all,by simp_all⟩

-- All base minimal covers have size 6/3 = 2; no isolated vertex.
theorem base_vwc (P : Vertex → Bool) (h : Minimal 1 P) : card 1 P = 2 := by
  obtain ⟨i,j,hg,hi,hj⟩ := base_has_pair P h.covers
  let Q := pref 1 (pairWeights 1 i j)
  have hsub : ∀ v, Q v = true → P v = true := by
    intro v hv
    obtain ⟨⟨_,hk⟩,hweight⟩ := prefix_hit.mp hv
    have heq : v.2 = 0 := by omega
    have hh : v.1 = i ∨ v.1 = j := by
      by_cases hn : v.1 = i ∨ v.1 = j
      · exact hn
      · simp [pairWeights, hn] at hweight
    rcases v with ⟨v,l⟩
    simp at heq hh
    subst l
    rcases hh with rfl | rfl <;> assumption
  have hback := h.minimal Q (prefix_cover 1 _ (pair_feasible 1 i j hg)) hsub
  have heq : card 1 P = card 1 Q := by
    unfold card
    apply List.countP_congr
    intro v _
    exact ⟨hback v,hsub v⟩
  rw [heq]
  exact pair_card 1 i j hg

def smallWeights (k v : Nat) : Nat :=
  if v = 0 ∨ v = 1 then (k+1)/2 else if v = 2 then k-(k+1)/2 else 0

theorem small_feasible (k : Nat) (hk : 2 ≤ k) : Feasible k (smallWeights k) := by
  intro x y z he
  rcases he with he|he|he|he <;> rcases he with ⟨rfl,rfl,rfl⟩ <;> simp [smallWeights] <;> omega

theorem small_tight (k : Nat) (_hk : 2 ≤ k) : Tight k (smallWeights k) := by
  intro i hi hp
  by_cases h0 : i = 0
  · subst i
    exact ⟨0,2,4,by decide,by omega,by simp [smallWeights]; omega⟩
  by_cases h1 : i = 1
  · subst i
    exact ⟨1,2,3,by decide,by omega,by simp [smallWeights]; omega⟩
  by_cases h2 : i = 2
  · subst i
    exact ⟨0,2,4,by decide,by omega,by simp [smallWeights]; omega⟩
  simp [smallWeights,h0,h1,h2] at hp

theorem small_card (k : Nat) (hk : 2 ≤ k) : card k (pref k (smallWeights k)) = k+(k+1)/2 := by
  rw [prefix_card k _ (by intro v hv; unfold smallWeights; split; omega; split <;> omega)]
  simp [smallWeights]
  omega

theorem large_tight (k : Nat) : Tight k (pairWeights k 0 1) := by
  intro i hi hp
  by_cases h0 : i = 0
  · subst i
    exact ⟨0,2,4,by decide,by omega,by simp [pairWeights]⟩
  by_cases h1 : i = 1
  · subst i
    exact ⟨1,2,3,by decide,by omega,by simp [pairWeights]⟩
  simp [pairWeights,h0,h1] at hp

-- Exact literal statement: the same 3-uniform, 6-vertex VWC base has two
-- inclusion-minimal covers of different cardinalities at EVERY positive order.
theorem counterexample_all_positive_orders (s : Nat) (hs : 1 ≤ s) :
    (∀ P, Minimal 1 P → card 1 P = 2) ∧
    ∃ P Q, Minimal (s+1) P ∧ Minimal (s+1) Q ∧
      card (s+1) P = (s+1)+(s+2)/2 ∧ card (s+1) Q = 2*(s+1) ∧
      card (s+1) P < card (s+1) Q := by
  refine ⟨base_vwc, pref (s+1) (smallWeights (s+1)),
    pref (s+1) (pairWeights (s+1) 0 1), ?_, ?_, ?_, ?_, ?_⟩
  · exact prefix_minimal _ _ (small_feasible _ (by omega)) (small_tight _ (by omega))
  · exact prefix_minimal _ _ (pair_feasible _ _ _ (by decide)) (large_tight _)
  · exact small_card _ (by omega)
  · exact pair_card _ _ _ (by decide)
  rw [small_card _ (by omega),pair_card _ _ _ (by decide)]
  omega

#print axioms counterexample_all_positive_orders
end JetClutterAgent11
