import Std

namespace FanoSupport2

abbrev Cell := Fin 9 × Fin 7
abbrev Pair := Cell × Cell

def base (x : Cell) : Bool :=
  ([3,5,6,25,97,42,82,76,52] : List Nat)[x.1.val]! &&& (1 <<< x.2.val) != 0

def endpoints {α : Type} (p : List (α × α)) : List α :=
  p.flatMap (fun e => [e.1,e.2])

def occupied (p : List Pair) (x : Cell) : Prop := base x = true ∨ x ∈ endpoints p
instance (p : List Pair) (x : Cell) : Decidable (occupied p x) := inferInstanceAs (Decidable (_ ∨ _))

-- C2 is imposed only on nondegenerate pairs; C3 includes degeneracies.
def legalPair (O : Cell → Prop) (e : Pair) : Prop :=
  (e.1.1 ≠ e.2.1 → e.1.2 ≠ e.2.2 → ¬(O (e.1.1,e.2.2) ∧ O (e.2.1,e.1.2))) ∧
  ∀ k : Fin 9, ∀ l : Fin 7,
    k ≠ e.1.1 → k ≠ e.2.1 → l ≠ e.1.2 → l ≠ e.2.2 →
    ¬(O (k,l) ∧ O (k,e.1.2) ∧ O (k,e.2.2) ∧ O (e.1.1,l) ∧ O (e.2.1,l))
instance (O : Cell → Prop) [∀ x, Decidable (O x)] (e : Pair) : Decidable (legalPair O e) := by
  unfold legalPair; infer_instance

def valid (p : List Pair) : Prop :=
  (endpoints p).Nodup ∧ (∀ x ∈ endpoints p, base x = false) ∧
  (∀ e ∈ p, legalPair (occupied p) e)
instance (p : List Pair) : Decidable (valid p) := by
  unfold valid; infer_instance

def cell (i : Nat) : Cell := (⟨i / 7 % 9, Nat.mod_lt _ (by decide)⟩,⟨i % 7, Nat.mod_lt _ (by decide)⟩)

def witness : List Pair := [(2,47),(14,62),(11,22),(29,44),(17,53),(31,56),(3,54),(12,41)].map
  (fun e : Nat × Nat => (cell e.1,cell e.2))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness_valid : valid witness := by decide

theorem witness_count : witness.length = 8 := by decide

theorem witness_nondegenerate : ∀ e ∈ witness, e.1.1 ≠ e.2.1 ∧ e.1.2 ≠ e.2.2 := by decide

theorem legal_mono {O P : Cell → Prop} (h : ∀ x, O x → P x) (e : Pair)
    (ok : legalPair P e) : legalPair O e := by
  constructor
  · intro hi hj b; exact ok.1 hi hj ⟨h _ b.1,h _ b.2⟩
  · intro k l hi hp hj hq b
    exact ok.2 k l hi hp hj hq ⟨h _ b.1,h _ b.2.1,h _ b.2.2.1,h _ b.2.2.2.1,h _ b.2.2.2.2⟩

-- Graph of possible partners at a partial support.
def MatchingOn {α : Type} (S : α → Prop) (G : α → α → Prop) (mate : α → α) : Prop :=
  ∀ x, S x → S (mate x) ∧ mate x ≠ x ∧ mate (mate x) = x ∧ G x (mate x)

theorem no_isolate {α : Type} {S : α → Prop} {G : α → α → Prop} {mate : α → α}
    (h : MatchingOn S G mate) {x : α} (hx : S x) (isol : ∀ y, ¬ G x y) : False :=
  isol (mate x) (h x hx).2.2.2

theorem singleton_partner {α : Type} {S : α → Prop} {G : α → α → Prop} {mate : α → α}
    (h : MatchingOn S G mate) {x y : α} (hx : S x) (unique : ∀ z, G x z → z = y) : S y := by
  have hy : mate x = y := unique _ (h x hx).2.2.2
  exact hy ▸ (h x hx).1

theorem shared_singleton_impossible {α : Type} {S : α → Prop} {G : α → α → Prop} {mate : α → α}
    (h : MatchingOn S G mate) {x y z : α} (hx : S x) (hy : S y) (hne : x ≠ y)
    (ux : ∀ w, G x w → w = z) (uy : ∀ w, G y w → w = z) : False := by
  have e1 := ux _ (h x hx).2.2.2
  have e2 := uy _ (h y hy).2.2.2
  have p1 := (h x hx).2.2.1
  have p2 := (h y hy).2.2.1
  rw [e1] at p1; rw [e2] at p2
  exact hne (p1.symm.trans p2)

-- Choose one endpoint in a vertex cover for each edge. Distinct edges of a
-- matching give distinct choices, hence the vertex-cover upper bound.
def pick {α : Type} (C : α → Bool) (e : α × α) : α := if C e.1 then e.1 else e.2

theorem pick_mem {α : Type} (C : α → Bool) (e : α × α) : pick C e ∈ [e.1,e.2] := by
  unfold pick; split <;> simp_all

theorem picks_subset {α : Type} (C : α → Bool) (p : List (α × α)) :
    p.map (pick C) ⊆ endpoints p := by
  intro x hx
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hx
  exact List.mem_flatMap.mpr ⟨e,he,pick_mem C e⟩

theorem picks_nodup {α : Type} (C : α → Bool) (p : List (α × α))
    (h : (endpoints p).Nodup) : (p.map (pick C)).Nodup := by
  induction p with
  | nil => simp
  | cons e p ih =>
    simp only [endpoints,List.flatMap_cons] at h
    have H := List.nodup_append.mp h
    rw [List.map_cons,List.nodup_cons]
    constructor
    · intro hm
      have hm' := picks_subset C p hm
      exact (H.2.2 _ (pick_mem C e) _ hm') rfl
    · exact ih H.2.1

theorem cover_bound {α : Type} (C : α → Bool) (cover : List α) (p : List (α × α))
    (h : (endpoints p).Nodup) (edge_cover : ∀ e ∈ p, C e.1 = true ∨ C e.2 = true)
    (in_cover : ∀ x, C x = true → x ∈ cover) : p.length ≤ cover.length := by
  have hs : p.map (pick C) ⊆ cover := by
    intro x hx
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hx
    apply in_cover
    unfold pick
    split
    · assumption
    · exact (edge_cover e he).resolve_left (by assumption)
  have := List.Nodup.length_le_of_subset (picks_nodup C p h) hs
  simpa using this

-- The complement of an independent set in an allowed graph covers every edge.
theorem complement_cover {α : Type} (G : α → α → Prop) (I : α → Bool)
    (ind : ∀ a b, I a = true → I b = true → ¬ G a b) {a b : α} (hab : G a b) :
    (!I a) = true ∨ (!I b) = true := by
  cases ha : I a <;> cases hb : I b <;> simp_all

-- Partial-support orbit split, valid for any feasible-support predicate
-- invariant under the exhibited permutations. Only the representative-in and
-- whole-orbit-out branches are required.
def supportExtends {α : Type} (S Z X : α → Prop) : Prop :=
  (∀ a, S a → X a) ∧ (∀ a, Z a → ¬ X a)

theorem orbit_split {α : Type} (F : (α → Prop) → Prop) (S Z I : α → Prop) (v : α)
    (sym : ∀ a, I a → ∃ f : α → α,
      f a = v ∧ (∀ b, S b → ∃ c, S c ∧ f c = b) ∧
      (∀ b, Z b → ∀ c, f c = b → Z c) ∧
      ∀ X, F X → F (fun b => ∃ c, X c ∧ f c = b))
    (x : α → Prop) (hx : F x) (he : supportExtends S Z x) :
    (∃ y, F y ∧ supportExtends S Z y ∧ y v) ∨ (∃ y, F y ∧ supportExtends S Z y ∧ ∀ a, I a → ¬ y a) := by
  classical
  by_cases h : ∃ a, I a ∧ x a
  · obtain ⟨a,ha,hxa⟩ := h
    obtain ⟨f,hf,hs,hz,hF⟩ := sym a ha
    left
    refine ⟨fun b => ∃ c, x c ∧ f c = b, hF x hx, ⟨?_,?_⟩, ⟨a,hxa,hf⟩⟩
    · intro b hb
      obtain ⟨c,hc,hfc⟩ := hs b hb
      exact ⟨c,he.1 c hc,hfc⟩
    · intro b hb hbad
      obtain ⟨c,hc,hfc⟩ := hbad
      exact he.2 c (hz b hb c hfc) hc
  · right
    exact ⟨x,hx,he,fun a ha hxa => h ⟨a,ha,hxa⟩⟩

#print axioms witness_valid
#print axioms witness_count
#print axioms witness_nondegenerate
#print axioms legal_mono
#print axioms no_isolate
#print axioms singleton_partner
#print axioms shared_singleton_impossible
#print axioms picks_nodup
#print axioms cover_bound
#print axioms complement_cover
#print axioms orbit_split
end FanoSupport2
