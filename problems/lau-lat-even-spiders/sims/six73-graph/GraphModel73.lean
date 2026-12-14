import SpiderSix6

namespace SixGraph73
open SpiderSix6
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def zeroLeg : Leg := ⟨0,0,0,0,0,0,0,0,0,0,0,0⟩
def edge (l : Leg) (j : Nat) : Nat := [l.e1,l.e2,l.e3,l.e4,l.e5,l.e6].getD j 0
def vertex (l : Leg) (j : Nat) : Nat := [l.v1,l.v2,l.v3,l.v4,l.v5,l.v6].getD j 0
def wt (l : Leg) (j : Nat) : Nat :=
  vertex l j + edge l j + if j+1 < 6 then edge l (j+1) else 0
def parityWeight (H O j : Nat) : Nat := if j % 2 = 0 then O else H
def hubWeight (h : Nat) (ls : List Leg) : Nat := h + (ls.map Leg.e1).sum
def LiteralTwo (k H O h : Nat) (ls : List Leg) : Prop := Two k h H O ls

theorem parity_alternates (H O j : Nat) (hne : H ≠ O) :
    parityWeight H O j ≠ parityWeight H O (j+1) := by
  by_cases hj : j % 2 = 0
  · have hn : (j+1) % 2 ≠ 0 := by omega
    simpa [parityWeight,hj,hn] using hne.symm
  · have hn : (j+1) % 2 = 0 := by omega
    simpa [parityWeight,hj,hn] using hne

theorem row_ok_iff (H O : Nat) (l : Leg) :
    RowOK H O l ↔ ∀ j < 6, wt l j = parityWeight H O j := by
  constructor
  · rintro ⟨h1,h2,h3,h4,h5,h6⟩ j hj
    have hc : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
    rcases hc with rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp [wt,edge,vertex,parityWeight] <;> omega
  · intro hv
    have h0 := hv 0 (by decide)
    have h1 := hv 1 (by decide)
    have h2 := hv 2 (by decide)
    have h3 := hv 3 (by decide)
    have h4 := hv 4 (by decide)
    have h5 := hv 5 (by decide)
    simp [wt,edge,vertex,parityWeight] at h0 h1 h2 h3 h4 h5
    exact ⟨by omega,by omega,by omega,by omega,by omega,by omega⟩

/-- Actual vertices: the hub, or depth `j+1` on leg `i`. -/
inductive Vertex where
  | hub
  | leg (i j : Nat)
  deriving DecidableEq, Repr

def Valid (k : Nat) : Vertex → Prop
  | .hub => True
  | .leg i j => i < k ∧ j < 6

/-- The two orientations of every actual path edge, and no other adjacency. -/
inductive Adjacent (k : Nat) : Vertex → Vertex → Prop
  | root {i : Nat} (hi : i < k) : Adjacent k .hub (.leg i 0)
  | rootRev {i : Nat} (hi : i < k) : Adjacent k (.leg i 0) .hub
  | next {i j : Nat} (hi : i < k) (hj : j+1 < 6) :
      Adjacent k (.leg i j) (.leg i (j+1))
  | prev {i j : Nat} (hi : i < k) (hj : j+1 < 6) :
      Adjacent k (.leg i (j+1)) (.leg i j)

/-- The twelve explicit Leg fields are every edge and nonhub vertex. -/
def TotalLabeling (k h : Nat) (rs : List Leg) : Prop :=
  rs.length = k ∧ (labels h rs).Perm (List.range' 1 (12*k+1))

/-- Weight is vertex label plus labels of the actual incident path edges. -/
def weight (h : Nat) (rs : List Leg) : Vertex → Nat
  | .hub => hubWeight h rs
  | .leg i j => wt (rs.getD i zeroLeg) j

/-- Exactly two weights occur, covering every vertex, with properness on
every actual graph edge. This source-side property assumes no parity. -/
def GraphTwo (k h : Nat) (rs : List Leg) : Prop :=
  TotalLabeling k h rs ∧
  ∃ A B : Nat, A ≠ B ∧
    (∀ v, Valid k v → weight h rs v = A ∨ weight h rs v = B) ∧
    (∃ v, Valid k v ∧ weight h rs v = A) ∧
    (∃ v, Valid k v ∧ weight h rs v = B) ∧
    (∀ u v, Adjacent k u v → weight h rs u ≠ weight h rs v)

theorem row_getD_mem {rs : List Leg} {i : Nat}
    (hi : i < rs.length) : rs.getD i zeroLeg ∈ rs := by
  induction rs generalizing i with
  | nil => simp at hi
  | cons r rs ih =>
    cases i with
    | zero => simp
    | succ i =>
      have htail : i < rs.length := by simpa using hi
      have hm := ih htail
      simpa using List.mem_cons_of_mem r hm

theorem row_mem_index {rs : List Leg} {r : Leg}
    (hr : r ∈ rs) : ∃ i, i < rs.length ∧ rs.getD i zeroLeg = r := by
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
theorem force_row_parity {H O : Nat} {r : Leg}
    (hroot : H ≠ wt r 0)
    (hcover : ∀ j < 6, wt r j = H ∨ wt r j = O)
    (hproper : ∀ j, j+1 < 6 → wt r j ≠ wt r (j+1)) :
    ∀ j < 6, wt r j = parityWeight H O j := by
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

theorem literal_of_hub_colour {k h H O : Nat} {rs : List Leg}
    (ht : TotalLabeling k h rs) (hne : H ≠ O)
    (hhub : weight h rs .hub = H)
    (hcover : ∀ v, Valid k v → weight h rs v = H ∨ weight h rs v = O)
    (hproper : ∀ u v, Adjacent k u v → weight h rs u ≠ weight h rs v) :
    LiteralTwo k H O h rs := by
  obtain ⟨hl, hperm⟩ := ht
  refine ⟨hl, hne, hperm, hhub, ?_⟩
  intro r hr
  apply (row_ok_iff H O r).mpr
  obtain ⟨i, hi, he⟩ := row_mem_index hr
  have hik : i < k := by omega
  apply force_row_parity
  · have hp := hproper .hub (.leg i 0) (Adjacent.root hik)
    change hubWeight h rs ≠ wt (rs.getD i zeroLeg) 0 at hp
    change hubWeight h rs = H at hhub
    rw [he, hhub] at hp
    exact hp
  · intro j hj
    have hc := hcover (.leg i j) ⟨hik, hj⟩
    change wt (rs.getD i zeroLeg) j = H ∨ wt (rs.getD i zeroLeg) j = O at hc
    rw [he] at hc
    exact hc
  · intro j hj
    have hp := hproper (.leg i j) (.leg i (j+1)) (Adjacent.next hik hj)
    change wt (rs.getD i zeroLeg) j ≠ wt (rs.getD i zeroLeg) (j+1) at hp
    rw [he] at hp
    exact hp

theorem graph_two_to_literal {k h : Nat} {rs : List Leg}
    (hg : GraphTwo k h rs) : ∃ H O, LiteralTwo k H O h rs := by
  obtain ⟨ht, A, B, hne, hcover, _, _, hproper⟩ := hg
  rcases hcover .hub True.intro with hA | hB
  · exact ⟨A, B, literal_of_hub_colour ht hne hA hcover hproper⟩
  · refine ⟨B, A, literal_of_hub_colour ht hne.symm hB ?_ hproper⟩
    intro v hv
    exact (hcover v hv).symm

theorem literal_to_graph_two {k h H O : Nat} {rs : List Leg}
    (hk : 0 < k) (hlit : LiteralTwo k H O h rs) : GraphTwo k h rs := by
  obtain ⟨hl, hne, hperm, hhub, hrows⟩ := hlit
  change hubWeight h rs = H at hhub
  have rowParity : ∀ i < k, ∀ j < 6,
      weight h rs (.leg i j) = parityWeight H O j := by
    intro i hi j hj
    have hm : rs.getD i zeroLeg ∈ rs := row_getD_mem (by omega)
    exact (row_ok_iff H O _).mp (hrows _ hm) j hj
  have firstParity : ∀ i < k, weight h rs (.leg i 0) = O := by
    intro i hi
    simpa [parityWeight] using rowParity i hi 0 (by decide)
  refine ⟨⟨hl, hperm⟩, H, O, hne, ?_, ?_, ?_, ?_⟩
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


theorem source_graph_exact_two6 (k : Nat) (hk : 3 ≤ k) :
    (∃ h rs, GraphTwo k h rs) ↔ k ≤ 38 := by
  constructor
  · rintro ⟨h,rs,hg⟩
    obtain ⟨H,O,ht⟩ := graph_two_to_literal hg
    exact (SpiderSix6.exact_two k hk).mp ⟨h,H,O,rs,ht⟩
  · intro hs
    obtain ⟨h,H,O,rs,ht⟩ := (SpiderSix6.exact_two k hk).mpr hs
    exact ⟨h,rs,literal_to_graph_two (by omega) ht⟩

#print axioms source_graph_exact_two6
#print axioms force_row_parity
#print axioms source_graph_two_iff_literal
end SixGraph73
