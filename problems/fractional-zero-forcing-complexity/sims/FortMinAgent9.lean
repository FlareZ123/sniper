import Std

/-! Uniform minimum-fort reduction: exact outside-vertex rule, private-path
penalty, variable-block projection, and a ternary vertex-cover encoding.
The large graph is described by local adjacency hypotheses proved in the
companion manuscript for its explicit path construction. -/
namespace FortMinAgent9

abbrev FortRule {V : Type} (adj : V → V → Prop) (s : V → Bool) : Prop :=
  ∀ v, s v = false → ∀ u, adj v u → s u = true →
    ∃ w, w ≠ u ∧ adj v w ∧ s w = true

def Fort {V : Type} (adj : V → V → Prop) (s : V → Bool) : Prop :=
  (∃ v, s v = true) ∧ FortRule adj s

def cardinal {V : Type} (univ : List V) (s : V → Bool) : Nat := (univ.filter s).length

/-- At a private degree-two vertex outside a fort, the two distinct
neighbors have identical membership in the fort. -/
theorem equality_at_degree_two {V : Type} {adj : V → V → Prop} {s : V → Bool}
    (hr : FortRule adj s) {v a b : V} (_hne : a ≠ b)
    (hnb : ∀ w, adj v w ↔ w = a ∨ w = b) (hv : s v = false) : s a = s b := by
  cases ea : s a <;> cases eb : s b
  · rfl
  · obtain ⟨w, hw, hwa, hws⟩ := hr v hv b ((hnb b).mpr (Or.inr rfl)) eb
    rcases (hnb w).mp hwa with he | he
    · subst w; simp_all
    · exact False.elim (hw he)
  · obtain ⟨w, hw, hwa, hws⟩ := hr v hv a ((hnb a).mpr (Or.inl rfl)) ea
    rcases (hnb w).mp hwa with he | he
    · exact False.elim (hw he)
    · subst w; simp_all
  · rfl

/-- A zero pair in the path propagates to all earlier indices. -/
theorem zeros_left (s : Nat → Bool) (L i : Nat)
    (rule : ∀ j, 0 < j → j < L → s j = false → s (j-1) = s (j+1))
    (hi : i < L) (h0 : s i = false) (h1 : s (i+1) = false) :
    ∀ j, j ≤ i → s j = false := by
  induction i with
  | zero =>
    intro j hj
    have e : j = 0 := by omega
    simpa [e] using h0
  | succ i ih =>
    have hp := rule (i+1) (by omega) hi h0
    have hz : s i = false := by simpa [h1] using hp
    intro j hj
    by_cases he : j = i+1
    · simpa [he] using h0
    · exact ih (by omega) hz h0 j (by omega)

/-- A zero pair propagates to every later path index. -/
theorem zeros_right (s : Nat → Bool) (L i : Nat)
    (rule : ∀ j, 0 < j → j < L → s j = false → s (j-1) = s (j+1))
    (hi : i < L) (h0 : s i = false) (h1 : s (i+1) = false) :
    ∀ j, i ≤ j → j ≤ L → s j = false := by
  have pairs : ∀ t, i+t < L → s (i+t) = false ∧ s (i+t+1) = false := by
    intro t
    induction t with
    | zero => intro ht; simpa using And.intro h0 h1
    | succ t ih =>
      intro ht
      have h := ih (by omega)
      have hp := rule (i+t+1) (by omega) (by omega) h.2
      have e : i+t+1-1 = i+t := by omega
      rw [e,h.1] at hp
      exact ⟨by simpa [Nat.add_assoc] using h.2, by simpa [Nat.add_assoc] using hp.symm⟩
  intro j hj hjL
  by_cases he : j = i
  · simpa [he] using h0
  · have h := pairs (j-i-1) (by omega)
    have e : i+(j-i-1)+1 = j := by omega
    simpa [e] using h.2

/-- If any member of a private path (including its attached checker at
index 0) is selected, no adjacent pair of indices can both be absent. -/
theorem no_zero_pair (s : Nat → Bool) (L : Nat)
    (rule : ∀ j, 0 < j → j < L → s j = false → s (j-1) = s (j+1))
    (active : ∃ j, j ≤ L ∧ s j = true) (i : Nat) (hi : i < L) :
    s i = true ∨ s (i+1) = true := by
  cases e : s i
  · cases f : s (i+1)
    · obtain ⟨j,hj,hsel⟩ := active
      by_cases hl : j ≤ i
      · have hz := zeros_left s L i rule hi e f j hl; simp_all
      · have hz := zeros_right s L i rule hi e f j (by omega) hj; simp_all
    · exact Or.inr rfl
  · exact Or.inl rfl

private theorem nodup_map_on {A B : Type} (l : List A) (f : A → B)
    (hn : l.Nodup) (hi : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons,List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b,hb,e⟩ := List.mem_map.mp hm
      have he := hi b (by simp [hb]) a (by simp) e
      exact hn.1 (he ▸ hb)
    · exact ih hn.2 (fun b hb c hc e => hi b (by simp [hb]) c (by simp [hc]) e)

/-- Exact cardinal penalty: q disjoint consecutive private pairs each
supply one selected graph vertex. The graph size list need not be nodup
for this lower bound, but its normal graph interpretation is nodup. -/
theorem private_path_penalty {V : Type} (univ : List V) (adj : V → V → Prop)
    (sel : V → Bool) (p : Nat → V) (q : Nat) (hr : FortRule adj sel)
    (hp : ∀ i ≤ 2*q, ∀ j ≤ 2*q, p i = p j → i = j)
    (hm : ∀ i ≤ 2*q, p i ∈ univ)
    (hn : ∀ i, 0 < i → i < 2*q → ∀ w,
          adj (p i) w ↔ w = p (i-1) ∨ w = p (i+1))
    (active : ∃ i, i ≤ 2*q ∧ sel (p i) = true) : q ≤ cardinal univ sel := by
  let s := fun i => sel (p i)
  have rule : ∀ i, 0 < i → i < 2*q → s i = false → s (i-1) = s (i+1) := by
    intro i hi hj hfalse
    apply equality_at_degree_two hr (v := p i)
    · intro e
      have he := hp (i-1) (by omega) (i+1) (by omega) e
      omega
    · exact hn i hi hj
    · exact hfalse
  let f := fun j : Nat => if s (2*j+1) then 2*j+1 else 2*j+2
  have bounds : ∀ j < q, 2*j+1 ≤ f j ∧ f j ≤ 2*j+2 := by
    intro j hj; unfold f; split <;> omega
  have chosen : ∀ j < q, s (f j) = true := by
    intro j hj
    have h := no_zero_pair s (2*q) rule active (2*j+1) (by omega)
    unfold f
    cases e : s (2*j+1) <;> simp_all
  let witness := (List.range q).map (fun j => p (f j))
  have hnodup : witness.Nodup := by
    apply nodup_map_on _ _ List.nodup_range
    intro a ha b hb he
    have ba := bounds a (List.mem_range.mp ha)
    have bb := bounds b (List.mem_range.mp hb)
    have e := hp (f a) (by have := List.mem_range.mp ha; omega) (f b)
      (by have := List.mem_range.mp hb; omega) he
    omega
  have hsub : witness ⊆ univ.filter sel := by
    intro v hv
    obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hv
    have hjq := List.mem_range.mp hj
    have hb := bounds j hjq
    exact List.mem_filter.mpr ⟨hm (f j) (by omega), chosen j hjq⟩
  have h := hnodup.length_le_of_subset hsub
  simpa [witness,cardinal] using h

/-- An attached checker and its 2q-vertex private path are all absent
whenever the fort has cardinality strictly below q. -/
theorem private_path_excluded {V : Type} (univ : List V) (adj : V → V → Prop)
    (sel : V → Bool) (p : Nat → V) (q : Nat) (hr : FortRule adj sel)
    (hp : ∀ i ≤ 2*q, ∀ j ≤ 2*q, p i = p j → i = j)
    (hm : ∀ i ≤ 2*q, p i ∈ univ)
    (hn : ∀ i, 0 < i → i < 2*q → ∀ w,
          adj (p i) w ↔ w = p (i-1) ∨ w = p (i+1))
    (small : cardinal univ sel < q) : ∀ i ≤ 2*q, sel (p i) = false := by
  intro i hi
  cases e : sel (p i)
  · rfl
  · have h := private_path_penalty univ adj sel p q hr hp hm hn ⟨i,hi,e⟩
    omega

/-- Ordinary selected checkers cannot hide a violated check. A variable
occurrence has exactly one ordinary checker plus possibly absent protected
neighbors. If that ordinary checker is selected, the occurrence must be. -/
theorem selected_checker_forces_occurrence {V : Type} {adj : V → V → Prop}
    {s : V → Bool} (hr : FortRule adj s) (c x : V) (hc : s c = true)
    (he : adj x c) (other : ∀ w, adj x w → w ≠ c → s w = false) : s x = true := by
  cases e : s x
  · obtain ⟨w,hw,hwa,hs⟩ := hr x e c he hc
    have hf := other w hwa hw
    simp_all
  · rfl

/-- Consecutive variable occurrences linked through absent equality
checkers have constant selection along the entire block. -/
theorem constant_block (s : Nat → Bool) (M : Nat)
    (h : ∀ i, i+1 < M → s i = s (i+1)) : ∀ i < M, s i = s 0 := by
  intro i
  induction i with
  | zero => simp
  | succ i ih =>
    intro hi
    rw [← h i hi]
    exact ih (by omega)

/-- The nonempty variable selection projected from a small fort satisfies
all checks, including those whose ordinary checker was selected. -/
def Stopping {X C : Type} (mem : C → X → Prop) (S : X → Bool) : Prop :=
  (∃ x, S x = true) ∧
  ∀ c x, mem c x → S x = true → ∃ y, y ≠ x ∧ mem c y ∧ S y = true

theorem projection_stopping {X C V : Type} {adj : V → V → Prop}
    {s : V → Bool} (mem : C → X → Prop) (S : X → Bool)
    (check : C → V) (occ : C → X → V)
    (hr : FortRule adj s) (nonempty : ∃ x, S x = true)
    (atleast2 : ∀ c x, mem c x → ∃ y, y ≠ x ∧ mem c y)
    (membership : ∀ c x, mem c x → s (occ c x) = S x)
    (outsideNeighbors : ∀ c v, adj (check c) v ↔ ∃ x, mem c x ∧ v = occ c x)
    (insideForces : ∀ c, s (check c) = true → ∀ x, mem c x → s (occ c x) = true) :
    Stopping mem S := by
  refine ⟨nonempty, ?_⟩
  intro c x hcx hx
  cases e : s (check c)
  · have ho : adj (check c) (occ c x) := (outsideNeighbors c _).mpr ⟨x,hcx,rfl⟩
    have hs : s (occ c x) = true := (membership c x hcx).trans hx
    obtain ⟨w,hw,hwa,hws⟩ := hr (check c) e (occ c x) ho hs
    obtain ⟨y,hy,he⟩ := (outsideNeighbors c w).mp hwa
    refine ⟨y,?_,hy,?_⟩
    · intro eq; subst y; exact hw he
    · rw [he,membership c y hy] at hws; exact hws
  · obtain ⟨y,hy,hcy⟩ := atleast2 c x hcx
    exact ⟨y,hy,hcy,(membership c y hcy).symm.trans (insideForces c e y hcy)⟩

-- Ternary stopping-system reduction from Vertex Cover.
-- Pairs of Boolean slots are the selections of the two literal variables.
def pairCount (a : Bool → Bool) : Nat := (a false).toNat + (a true).toNat

theorem pair_equal (a : Bool → Bool) (h : pairCount a ≠ 1) : a true = a false := by
  cases e : a false <;> cases f : a true <;> simp_all [pairCount]

def Cover {X : Type} (edge : X → X → Prop) (w : X → Bool) : Prop :=
  ∀ u v, edge u v → w u = true ∨ w v = true

def TernaryChecks {X : Type} (edge : X → X → Prop) (v : X → Bool → Bool)
    (a : Bool → Bool) : Prop :=
  ((∃ x b, v x b = true) ∨ ∃ b, a b = true) ∧
  (∀ x, pairCount (v x) ≠ 1) ∧ pairCount a ≠ 1 ∧
  (∀ x, (v x false).toNat + pairCount a ≠ 1) ∧
  ∀ u w, edge u w → (a false).toNat + (v u false).toNat + (v w false).toNat ≠ 1

/-- Exact logical characterization of the nonempty 2/3-arity stopping
system: activation pair selected and both members of precisely a cover's
vertex pairs. Edge endpoints are distinct in the graph construction. -/
theorem ternary_iff {X : Type} (edge : X → X → Prop) (v : X → Bool → Bool)
    (a : Bool → Bool) : TernaryChecks edge v a ↔
    (∀ x, v x true = v x false) ∧ a false = true ∧ a true = true ∧
    Cover edge (fun x => v x false) := by
  constructor
  · intro h
    obtain ⟨hn,hv,ha,hactivate,hedge⟩ := h
    have hvEq := fun x => pair_equal (v x) (hv x)
    have haEq := pair_equal a ha
    have haTrue : a false = true := by
      cases e : a false
      · have hzero : ∀ x, v x false = false := by
          intro x
          have hh := hactivate x
          cases f : v x false <;> simp_all [pairCount]
        rcases hn with ⟨x,b,hx⟩ | ⟨b,hb⟩
        · cases b <;> simp_all
        · cases b <;> simp_all
      · rfl
    refine ⟨hvEq,haTrue,haEq.trans haTrue,?_⟩
    intro u w he
    have h := hedge u w he
    cases eu : v u false <;> cases ew : v w false <;> simp_all
  · intro h
    obtain ⟨hv,ha0,ha1,hcover⟩ := h
    refine ⟨Or.inr ⟨false,ha0⟩,?_,?_,?_,?_⟩
    · intro x; cases e : v x false <;> simp_all [pairCount]
    · simp [pairCount,ha0,ha1]
    · intro x; cases e : v x false <;> simp [pairCount,ha0,ha1]
    · intro u w he
      rcases hcover u w he with hu | hw
      · cases e : v w false <;> simp [ha0,hu]
      · cases e : v u false <;> simp [ha0,hw]

end FortMinAgent9

#print axioms FortMinAgent9.private_path_penalty
#print axioms FortMinAgent9.private_path_excluded
#print axioms FortMinAgent9.projection_stopping
#print axioms FortMinAgent9.ternary_iff
