import Std

/-! Independent formal fragments for the strict 9-by-7 limited augmented
Zarankiewicz review. The finite upper search is external C++; this file proves
the literal witness and generic arithmetic/monotonicity/search-pruning lemmas. -/
namespace FanoReview22

abbrev Cell := Fin 9 × Fin 7
abbrev Edge := Cell × Cell

def rowMasks : List Nat := [3,5,6,25,97,42,82,76,52]
def base (c : Cell) : Bool := (rowMasks[c.1.val]!).testBit c.2.val

def ends {α : Type} (es : List (α × α)) : List α :=
  es.flatMap (fun e => [e.1,e.2])

def occupied (es : List Edge) (c : Cell) : Prop := base c = true ∨ c ∈ ends es

/-- The two forbidden patterns, including row- and column-degenerate pairs. -/
def Legal (O : Cell → Prop) (e : Edge) : Prop :=
  (e.1.1 ≠ e.2.1 → e.1.2 ≠ e.2.2 → ¬ (O (e.1.1,e.2.2) ∧ O (e.2.1,e.1.2))) ∧
  ∀ k : Fin 9, ∀ l : Fin 7,
    k ≠ e.1.1 → k ≠ e.2.1 → l ≠ e.1.2 → l ≠ e.2.2 →
    ¬ (O (k,l) ∧ O (k,e.1.2) ∧ O (k,e.2.2) ∧ O (e.1.1,l) ∧ O (e.2.1,l))

def Admissible (es : List Edge) : Prop :=
  (ends es).Nodup ∧ (∀ c ∈ ends es, base c = false) ∧
  ∀ e ∈ es, Legal (occupied es) e

instance (es : List Edge) (c : Cell) : Decidable (occupied es c) := by
  unfold occupied; infer_instance
instance (O : Cell → Prop) [∀ c, Decidable (O c)] (e : Edge) : Decidable (Legal O e) := by
  unfold Legal; infer_instance
instance (es : List Edge) : Decidable (Admissible es) := by
  unfold Admissible; infer_instance

def mkCell (n : Nat) : Cell := (⟨n / 7 % 9, Nat.mod_lt _ (by decide)⟩, ⟨n % 7, Nat.mod_lt _ (by decide)⟩)
def mkEdge (e : Nat × Nat) : Edge := (mkCell e.1, mkCell e.2)
def witness : List Edge := ([(2,47),(14,62),(11,22),(29,44),(17,53),(31,56),(3,54),(12,41)] : List (Nat × Nat)).map mkEdge

theorem base_count : ((List.finRange 9).flatMap (fun i => (List.finRange 7).map (fun j => (i,j)))).countP base = 24 := by decide

theorem base_rectangle_free : ∀ i p : Fin 9, ∀ j q : Fin 7, i ≠ p → j ≠ q →
  ¬ (base (i,j) = true ∧ base (i,q) = true ∧ base (p,j) = true ∧ base (p,q) = true) := by decide

theorem witness_eight : witness.length = 8 ∧ Admissible witness ∧
    (∀ e ∈ witness, e.1.1 ≠ e.2.1 ∧ e.1.2 ≠ e.2.2) := by decide

theorem legal_mono {O P : Cell → Prop} {e : Edge} (sub : ∀ c, P c → O c)
    (h : Legal O e) : Legal P e := by
  constructor
  · intro hi hj hp
    exact h.1 hi hj ⟨sub _ hp.1, sub _ hp.2⟩
  · intro k l hi hp hj hq hs
    exact h.2 k l hi hp hj hq ⟨sub _ hs.1, sub _ hs.2.1, sub _ hs.2.2.1,
      sub _ hs.2.2.2.1, sub _ hs.2.2.2.2⟩

/-- A forbidden pattern cannot be repaired by occupying more cells. -/
theorem forbidden_mono {α : Type} {O P : α → Prop} {F : List α}
    (h : ∀ x, O x → P x) (bad : ∀ x ∈ F, O x) : ∀ x ∈ F, P x := by
  intro x hx; exact h x (bad x hx)

/-- If all but one of a selected pair's forbidden cells are occupied, that
remaining cell cannot be added by any legal extension. -/
theorem one_missing {α : Type} {O P : α → Prop} {F : List α} {x : α}
    (sub : ∀ z, O z → P z) (hF : ∀ z ∈ F, z = x ∨ O z)
    (ok : ¬ ∀ z ∈ F, P z) : ¬ P x := by
  intro hx; apply ok; intro z hz
  rcases hF z hz with rfl | ho
  · exact hx
  · exact sub z ho

/-- The corresponding two-missing-cell prune forbids selecting both cells. -/
theorem two_missing {α : Type} {O P : α → Prop} {F : List α} {x y : α}
    (sub : ∀ z, O z → P z) (hF : ∀ z ∈ F, z = x ∨ z = y ∨ O z)
    (ok : ¬ ∀ z ∈ F, P z) : ¬ (P x ∧ P y) := by
  intro h; apply ok; intro z hz
  rcases hF z hz with rfl | rfl | ho
  · exact h.1
  · exact h.2
  · exact sub z ho

/-- Exhaustive pivot branch: a matching either skips a cell or contains an
edge incident to it. This is independent of the order of the edge list. -/
theorem pivot_complete {α : Type} (es : List (α × α)) (p : α) :
    (∀ e ∈ es, e.1 ≠ p ∧ e.2 ≠ p) ∨ ∃ e ∈ es, e.1 = p ∨ e.2 = p := by
  classical
  by_cases h : ∃ e ∈ es, e.1 = p ∨ e.2 = p
  · exact Or.inr h
  · left; intro e he; constructor
    · intro heq; exact h ⟨e,he,Or.inl heq⟩
    · intro heq; exact h ⟨e,he,Or.inr heq⟩

theorem ends_length {α : Type} (es : List (α × α)) : (ends es).length = 2*es.length := by
  induction es with
  | nil => rfl
  | cons e es ih => simp [ends, List.flatMap_cons] at *; omega

/-- Every residual edge consumes two distinct cells from the available list. -/
theorem endpoint_bound {α : Type} (es : List (α × α)) (avail : List α)
    (nd : (ends es).Nodup) (sub : ∀ x ∈ ends es, x ∈ avail) :
    2*es.length ≤ avail.length := by
  rw [← ends_length es]
  exact nd.length_le_of_subset sub

/-- A vertex cover bounds matching size, because distinct matched edges can
be assigned distinct representatives in the cover. -/
theorem vertex_cover_bound {α : Type} [DecidableEq α] (es : List (α × α)) (cover : List α)
    (nd : (ends es).Nodup) (hc : ∀ e ∈ es, e.1 ∈ cover ∨ e.2 ∈ cover) :
    es.length ≤ cover.length := by
  let repr := fun e : α × α => if e.1 ∈ cover then e.1 else e.2
  have sub : ∀ x ∈ es.map repr, x ∈ cover := by
    intro x hx
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hx
    specialize hc e he
    simp only [repr]
    split <;> simp_all
  have ndmap : (es.map repr).Nodup := by
    clear sub hc
    induction es with
    | nil => simp
    | cons e es ih =>
      have hn : ([e.1,e.2] ++ ends es).Nodup := by simpa [ends] using nd
      obtain ⟨_,nt,disj⟩ := List.nodup_append.mp hn
      have hm := ih nt
      simp only [List.map_cons, List.nodup_cons]
      refine ⟨?_,hm⟩
      intro hin
      obtain ⟨f,hf,heq⟩ := List.mem_map.mp hin
      have hr : repr e ∈ [e.1,e.2] := by simp only [repr]; split <;> simp
      have hf' : repr f ∈ ends es := by
        apply List.mem_flatMap.mpr
        exact ⟨f,hf,by simp only [repr]; split <;> simp⟩
      exact (disj _ hr _ hf') heq.symm
  simpa using ndmap.length_le_of_subset sub

def cost (s : Nat) : Nat := s*(s-1)/2

theorem row_slack : ∀ s : Fin 8, 2*s.val ≤ cost s.val + 3 := by decide

theorem row_slack_eq : ∀ s : Fin 8, 2*s.val = cost s.val + 3 ↔ s.val = 2 ∨ s.val = 3 := by decide

theorem row_sum_budget (rs : List (Fin 8)) :
    2*(rs.map Fin.val).sum ≤ (rs.map (fun x => cost x.val)).sum + 3*rs.length := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    have h := row_slack r
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    omega

theorem row_budget_24 (rs : List (Fin 8)) (len : rs.length = 9)
    (pairs : (rs.map (fun x => cost x.val)).sum ≤ 21) :
    (rs.map Fin.val).sum ≤ 24 := by
  have h := row_sum_budget rs; omega

theorem equality_row_types (rs : List (Fin 8))
    (eq : 2*(rs.map Fin.val).sum = (rs.map (fun x => cost x.val)).sum + 3*rs.length) :
    ∀ x ∈ rs, x.val = 2 ∨ x.val = 3 := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    have h1 := row_slack r
    have h2 := row_sum_budget rs
    simp only [List.map_cons,List.sum_cons,List.length_cons] at eq
    have heq : 2*r.val = cost r.val + 3 := by omega
    have ht : 2*(rs.map Fin.val).sum = (rs.map (fun x => cost x.val)).sum + 3*rs.length := by omega
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact (row_slack_eq _).mp heq
    · exact ih ht x hx

#print axioms base_count
#print axioms base_rectangle_free
#print axioms witness_eight
#print axioms legal_mono
#print axioms one_missing
#print axioms two_missing
#print axioms pivot_complete
#print axioms endpoint_bound
#print axioms vertex_cover_bound
#print axioms row_budget_24
#print axioms equality_row_types
end FanoReview22
