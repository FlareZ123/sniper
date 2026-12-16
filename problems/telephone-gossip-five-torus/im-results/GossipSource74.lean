import Gossip

/-! Independent semantic bridge to TheoremDB P3750. In contrast with
TorusGossip.know, `forward` is chronological and uses a relational union
of the *previous* knowledge at the receiving vertex and its caller.
The theorem `exact_source` transports the original full proof, not
merely the six-round witness, to this formulation. -/
namespace GossipSource74
open TorusGossip

abbrev Cell := Fin 5 × Fin 5

def encode (c : Cell) : V := ⟨c.1.val + 5*c.2.val, by
  have h1 := c.1.isLt
  have h2 := c.2.isLt
  omega⟩

def decode (v : V) : Cell :=
  (⟨v.val % 5, by omega⟩, ⟨v.val / 5, by have := v.isLt; omega⟩)

theorem encode_decode (v : V) : encode (decode v) = v := by
  apply Fin.ext
  simp [encode, decode]
  omega

theorem decode_encode (c : Cell) : decode (encode c) = c := by
  apply Prod.ext <;> apply Fin.ext <;> simp [encode, decode]
  · have := c.1.isLt; omega

-- The literal cyclic Cartesian-product graph, with coordinates in Fin 5.
def cellEdge (c d : Cell) : Prop :=
  (c.1 = d.1 ∧ (c.2+1=d.2 ∨ d.2+1=c.2)) ∨
  (c.2 = d.2 ∧ (c.1+1=d.1 ∨ d.1+1=c.1))

instance (c d : Cell) : Decidable (cellEdge c d) := by
  unfold cellEdge
  infer_instance

theorem adj_literal (u v : V) : adj u v = true ↔ cellEdge (decode u) (decode v) := by
  simp [adj, cellEdge, decode, Fin.ext_iff, Fin.val_add, Fin.val_one]

-- Undirected calls, independent of edge-list order.
def Call (r : Round) (v u : V) : Prop := (v,u) ∈ r ∨ (u,v) ∈ r

theorem endpoints_of_call {r : Round} {v u : V} (h : Call r v u) :
    v ∈ used r ∧ u ∈ used r := by
  induction r with
  | nil => simp [Call] at h
  | cons e rs ih =>
    rcases e with ⟨a,b⟩
    simp only [Call, List.mem_cons, Prod.mk.injEq] at h
    rcases h with (h | h) | (h | h)
    · rcases h with ⟨rfl,rfl⟩; simp [used]
    · have h' := ih (Or.inl h); simp [used, h'.1, h'.2]
    · rcases h with ⟨rfl,rfl⟩; simp [used]
    · have h' := ih (Or.inr h); simp [used, h'.1, h'.2]

theorem call_iff_partner {r : Round} {v u : V} (h : (used r).Nodup) :
    Call r v u ↔ partner r v = some u := by
  induction r with
  | nil => simp [Call,partner]
  | cons e rs ih =>
    rcases e with ⟨a,b⟩
    simp only [used, List.nodup_cons, List.mem_cons, not_or] at h
    have htail := h.2.2
    by_cases ha : a=v
    · subst v
      simp [partner, Call, h.1.1]
      constructor
      · intro hc
        rcases hc with (hu | ht) | ht
        · exact hu.symm
        · exact False.elim (h.1.2 (endpoints_of_call (Or.inl ht)).1)
        · exact False.elim (h.1.2 (endpoints_of_call (Or.inr ht)).1)
      · intro hu; exact Or.inl (Or.inl hu.symm)
    · by_cases hb : b=v
      · subst v
        simp [partner, Call, ha, Ne.symm ha]
        constructor
        · intro hc
          rcases hc with ht | (hu | ht)
          · exact False.elim (h.2.1 (endpoints_of_call (Or.inl ht)).1)
          · exact hu.symm
          · exact False.elim (h.2.1 (endpoints_of_call (Or.inr ht)).1)
        · intro hu; exact Or.inr (Or.inl hu.symm)
      · simp [partner, Call, ha, hb, Ne.symm ha, Ne.symm hb]
        exact ih htail

abbrev Knowledge := V → V → Prop

def step (r : Round) (K : Knowledge) : Knowledge := fun v w =>
  K v w ∨ ∃ u, Call r v u ∧ K u w

def initial : Knowledge := fun v w => v=w

def forward (s : Schedule) : Knowledge := s.foldl (fun K r => step r K) initial

theorem forward_snoc (s : Schedule) (r : Round) :
    forward (s++[r]) = step r (forward s) := by
  simp [forward,List.foldl_append]

theorem know_iff_forward {s : Schedule} (h : Valid s) (v w : V) :
    w ∈ know s v ↔ forward s.reverse v w := by
  induction s generalizing v w with
  | nil => simp [know,forward,initial,eq_comm]
  | cons r rs ih =>
    have hr : Legal r := h.1
    have hs : Valid rs := h.2
    rw [List.reverse_cons,forward_snoc]
    simp only [know,step]
    cases hp : partner r v with
    | none =>
      rw [ih hs]
      constructor
      · exact Or.inl
      · intro hh
        rcases hh with hv | ⟨u,hu,_⟩
        · exact hv
        · have e := (call_iff_partner hr.1).mp hu
          rw [hp] at e
          contradiction
    | some u =>
      rw [List.mem_append,ih hs,ih hs]
      constructor
      · intro hh
        rcases hh with hv | hu
        · exact Or.inl hv
        · exact Or.inr ⟨u,(call_iff_partner hr.1).mpr hp,hu⟩
      · intro hh
        rcases hh with hv | ⟨j,hj,hknow⟩
        · exact Or.inl hv
        · have e := (call_iff_partner hr.1).mp hj
          rw [hp] at e
          simp only [Option.some.injEq] at e
          rw [e]
          exact Or.inr hknow

theorem used_eq_endpoints (r : Round) : used r = r.flatMap (fun e => [e.1,e.2]) := by
  induction r with
  | nil => rfl
  | cons e rs ih =>
    rcases e with ⟨a,b⟩
    simp [used,ih]

-- A legal chronological schedule: no vertex in two calls in a round,
-- and each call an edge of the coordinate torus.
def LiteralValid (s : Schedule) : Prop := ∀ r ∈ s,
  (used r).Nodup ∧ ∀ e ∈ r, cellEdge (decode e.1) (decode e.2)

theorem legal_iff (r : Round) : Legal r ↔
    (used r).Nodup ∧ ∀ e ∈ r, cellEdge (decode e.1) (decode e.2) := by
  simp only [Legal,List.all_eq_true,adj_literal]

theorem valid_iff (s : Schedule) : Valid s ↔ LiteralValid s := by
  induction s with
  | nil => simp [Valid,LiteralValid]
  | cons r rs ih =>
    simp only [Valid,LiteralValid,List.mem_cons] at *
    constructor
    · intro h q hq
      rcases hq with rfl | hq
      · exact (legal_iff q).mp h.1
      · exact (ih.mp h.2) q hq
    · intro h
      exact ⟨(legal_iff r).mpr (h r (Or.inl rfl)),ih.mpr (fun q hq => h q (Or.inr hq))⟩

theorem valid_reverse (s : Schedule) : Valid s.reverse ↔ LiteralValid s := by
  rw [valid_iff]
  simp [LiteralValid]

def LiteralComplete (s : Schedule) : Prop := ∀ v w : V, forward s v w

theorem complete_reverse {s : Schedule} (h : LiteralValid s) :
    Complete s.reverse ↔ LiteralComplete s := by
  have hv := (valid_reverse s).mpr h
  simp only [Complete,LiteralComplete]
  constructor
  · intro hc v w
    have e := (know_iff_forward hv v w).mp (hc v w)
    simpa using e
  · intro hc v w
    apply (know_iff_forward hv v w).mpr
    simpa using hc v w

theorem exact_source :
  (∃ s : Schedule, LiteralValid s ∧ LiteralComplete s ∧ s.length=6) ∧
  (∀ s : Schedule, LiteralValid s → LiteralComplete s → 6 ≤ s.length) := by
  constructor
  · obtain ⟨s,hv,hc,hlen⟩ := exact_six.1
    have hv' : LiteralValid s.reverse := by
      apply (valid_reverse s.reverse).mp
      simpa using hv
    refine ⟨s.reverse,hv',?_,by simpa using hlen⟩
    apply (complete_reverse hv').mp
    simpa using hc
  · intro s hv hc
    have h := exact_six.2 s.reverse ((valid_reverse s).mpr hv) ((complete_reverse hv).mpr hc)
    simpa using h

-- Quantify rumors and vertices on the literal Cartesian product.
def CellComplete (s : Schedule) : Prop := ∀ c d : Cell, forward s (encode c) (encode d)

theorem cell_complete_iff (s : Schedule) : CellComplete s ↔ LiteralComplete s := by
  constructor
  · intro h v w
    simpa [encode_decode] using h (decode v) (decode w)
  · intro h c d
    exact h (encode c) (encode d)

theorem exact_source_cells :
  (∃ s : Schedule, LiteralValid s ∧ CellComplete s ∧ s.length=6) ∧
  (∀ s : Schedule, LiteralValid s → CellComplete s → 6 ≤ s.length) := by
  simpa only [cell_complete_iff] using exact_source

#print axioms used_eq_endpoints
#print axioms exact_source_cells
#print axioms encode_decode
#print axioms decode_encode
#print axioms adj_literal
#print axioms call_iff_partner
#print axioms know_iff_forward
#print axioms exact_source
end GossipSource74
