import Core

namespace SpiderGraph73
open SpiderTen35
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Actual vertices: the hub, or depth `j+1` on leg `i`. -/
inductive Vertex where
  | hub
  | leg (i j : Nat)
  deriving DecidableEq, Repr

def Valid (k : Nat) : Vertex → Prop
  | .hub => True
  | .leg i j => i < k ∧ j < 10

/-- The two orientations of every actual path edge, and no other adjacency. -/
inductive Adjacent (k : Nat) : Vertex → Vertex → Prop
  | root {i : Nat} (hi : i < k) : Adjacent k .hub (.leg i 0)
  | rootRev {i : Nat} (hi : i < k) : Adjacent k (.leg i 0) .hub
  | next {i j : Nat} (hi : i < k) (hj : j+1 < 10) :
      Adjacent k (.leg i j) (.leg i (j+1))
  | prev {i j : Nat} (hi : i < k) (hj : j+1 < 10) :
      Adjacent k (.leg i (j+1)) (.leg i j)

/-- A row has ten edge labels, then the ten nonhub vertex labels.
The hub has its own label. These are all `20*k+1` graph objects. -/
def TotalLabeling (k h : Nat) (rs : List (List Nat)) : Prop :=
  rs.length = k ∧ (∀ r ∈ rs, r.length = 20) ∧
  (flatLabels h rs).Perm (targetLabels k)

/-- Weight is vertex label plus labels of the actual incident path edges. -/
def weight (h : Nat) (rs : List (List Nat)) : Vertex → Nat
  | .hub => hubWeight h rs
  | .leg i j => wt (rs.getD i []) j

/-- Exactly two weights occur, covering every vertex, with properness on
every actual graph edge. This source-side property assumes no parity. -/
def GraphTwo (k h : Nat) (rs : List (List Nat)) : Prop :=
  TotalLabeling k h rs ∧
  ∃ A B : Nat, A ≠ B ∧
    (∀ v, Valid k v → weight h rs v = A ∨ weight h rs v = B) ∧
    (∃ v, Valid k v ∧ weight h rs v = A) ∧
    (∃ v, Valid k v ∧ weight h rs v = B) ∧
    (∀ u v, Adjacent k u v → weight h rs u ≠ weight h rs v)

theorem row_getD_mem {rs : List (List Nat)} {i : Nat}
    (hi : i < rs.length) : rs.getD i [] ∈ rs := by
  induction rs generalizing i with
  | nil => simp at hi
  | cons r rs ih =>
    cases i with
    | zero => simp
    | succ i =>
      have htail : i < rs.length := by simpa using hi
      have hm := ih htail
      simpa using List.mem_cons_of_mem r hm

theorem row_mem_index {rs : List (List Nat)} {r : List Nat}
    (hr : r ∈ rs) : ∃ i, i < rs.length ∧ rs.getD i [] = r := by
  induction rs with
  | nil => simp at hr
  | cons a rs ih =>
    rcases List.mem_cons.mp hr with h | h
    · subst r
      exact ⟨0, by simp, rfl⟩
    · obtain ⟨i, hi, he⟩ := ih h
      refine ⟨i+1, by simpa using hi, ?_⟩
      simpa using he

/-- A proper two-colouring of one actual leg alternates from the hub.
The initial arbitrary pair of colours need not have named the hub first. -/
theorem force_row_parity {H O : Nat} {r : List Nat}
    (hroot : H ≠ wt r 0)
    (hcover : ∀ j < 10, wt r j = H ∨ wt r j = O)
    (hproper : ∀ j, j+1 < 10 → wt r j ≠ wt r (j+1)) :
    ∀ j < 10, wt r j = parityWeight H O j := by
  intro j
  induction j with
  | zero =>
    intro _
    have hc := hcover 0 (by decide)
    simp only [parityWeight, Nat.zero_mod, ite_true]
    rcases hc with h | h
    · exact False.elim (hroot h.symm)
    · exact h
  | succ j ih =>
    intro hj
    have hp := ih (by omega)
    have hn := hproper j (by omega)
    have hc := hcover (j+1) (by omega)
    by_cases hm : j % 2 = 0
    · have hnext : (j+1) % 2 ≠ 0 := by omega
      have hjw : wt r j = O := by simpa [parityWeight, hm] using hp
      simp only [parityWeight, hnext, ite_false]
      rcases hc with h | h
      · exact h
      · exact False.elim (hn (hjw.trans h.symm))
    · have hnext : (j+1) % 2 = 0 := by omega
      have hjw : wt r j = H := by simpa [parityWeight, hm] using hp
      simp only [parityWeight, hnext, ite_true]
      rcases hc with h | h
      · exact False.elim (hn (hjw.trans h.symm))
      · exact h

theorem literal_of_hub_colour {k h H O : Nat} {rs : List (List Nat)}
    (ht : TotalLabeling k h rs) (hne : H ≠ O)
    (hhub : weight h rs .hub = H)
    (hcover : ∀ v, Valid k v → weight h rs v = H ∨ weight h rs v = O)
    (hproper : ∀ u v, Adjacent k u v → weight h rs u ≠ weight h rs v) :
    LiteralTwo k H O h rs := by
  obtain ⟨hl, hshape, hperm⟩ := ht
  refine ⟨hl, hne, hhub, hperm, ?_⟩
  intro r hr
  refine ⟨hshape r hr, ?_⟩
  obtain ⟨i, hi, he⟩ := row_mem_index hr
  have hik : i < k := by omega
  apply force_row_parity
  · have hp := hproper .hub (.leg i 0) (Adjacent.root hik)
    change hubWeight h rs ≠ wt (rs.getD i []) 0 at hp
    change hubWeight h rs = H at hhub
    rw [he, hhub] at hp
    exact hp
  · intro j hj
    have hc := hcover (.leg i j) ⟨hik, hj⟩
    change wt (rs.getD i []) j = H ∨ wt (rs.getD i []) j = O at hc
    rw [he] at hc
    exact hc
  · intro j hj
    have hp := hproper (.leg i j) (.leg i (j+1)) (Adjacent.next hik hj)
    change wt (rs.getD i []) j ≠ wt (rs.getD i []) (j+1) at hp
    rw [he] at hp
    exact hp

theorem graph_two_to_literal {k h : Nat} {rs : List (List Nat)}
    (hg : GraphTwo k h rs) : ∃ H O, LiteralTwo k H O h rs := by
  obtain ⟨ht, A, B, hne, hcover, _, _, hproper⟩ := hg
  rcases hcover .hub True.intro with hA | hB
  · exact ⟨A, B, literal_of_hub_colour ht hne hA hcover hproper⟩
  · refine ⟨B, A, literal_of_hub_colour ht hne.symm hB ?_ hproper⟩
    intro v hv
    exact (hcover v hv).symm

theorem literal_to_graph_two {k h H O : Nat} {rs : List (List Nat)}
    (hk : 0 < k) (hlit : LiteralTwo k H O h rs) : GraphTwo k h rs := by
  obtain ⟨hl, hne, hhub, hperm, hrows⟩ := hlit
  have rowParity : ∀ i < k, ∀ j < 10,
      weight h rs (.leg i j) = parityWeight H O j := by
    intro i hi j hj
    have hm : rs.getD i [] ∈ rs := row_getD_mem (by omega)
    exact (hrows _ hm).2 j hj
  have firstParity : ∀ i < k, weight h rs (.leg i 0) = O := by
    intro i hi
    simpa [parityWeight] using rowParity i hi 0 (by decide)
  refine ⟨⟨hl, fun r hr => (hrows r hr).1, hperm⟩, H, O, hne, ?_, ?_, ?_, ?_⟩
  · intro v hv
    cases v with
    | hub => exact Or.inl hhub
    | leg i j =>
      have hp := rowParity i hv.1 j hv.2
      by_cases hm : j % 2 = 0
      · exact Or.inr (by simpa [parityWeight, hm] using hp)
      · exact Or.inl (by simpa [parityWeight, hm] using hp)
  · exact ⟨.hub, True.intro, hhub⟩
  · exact ⟨.leg 0 0, ⟨hk, by decide⟩, firstParity 0 hk⟩
  · intro u v hadj
    cases hadj with
    | root hi =>
      change hubWeight h rs ≠ weight h rs (.leg _ 0)
      rw [hhub, firstParity _ hi]
      exact hne
    | rootRev hi =>
      change weight h rs (.leg _ 0) ≠ hubWeight h rs
      rw [hhub, firstParity _ hi]
      exact hne.symm
    | next hi hj =>
      rw [rowParity _ hi _ (by omega), rowParity _ hi _ hj]
      exact parity_alternates H O _ hne
    | prev hi hj =>
      rw [rowParity _ hi _ hj, rowParity _ hi _ (by omega)]
      exact (parity_alternates H O _ hne).symm

theorem source_graph_two_iff_literal (k : Nat) (hk : 0 < k) :
    (∃ h rs, GraphTwo k h rs) ↔ (∃ H O h rs, LiteralTwo k H O h rs) := by
  constructor
  · rintro ⟨h, rs, hg⟩
    obtain ⟨H, O, hl⟩ := graph_two_to_literal hg
    exact ⟨H, O, h, rs, hl⟩
  · rintro ⟨H, O, h, rs, hl⟩
    exact ⟨h, rs, literal_to_graph_two hk hl⟩


#print axioms force_row_parity
#print axioms source_graph_two_iff_literal
end SpiderGraph73
