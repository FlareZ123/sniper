import Std

/- The asymmetric ZTD gate, with an arbitrary child graph and a frozen external
   parent. All statements are uniform in the twin count and child graph. The
   child port is joined only to q; the external parent only to p. -/
namespace ZTDBipartiteGate82

inductive Vertex (m : Nat) (C : Type) where
  | p | a | b | u | v | q | parent
  | twin (i : Fin m)
  | child (c : C)
  deriving DecidableEq

abbrev WSet (m : Nat) (C : Type) := Vertex m C → Prop

open Vertex

def Adj {m : Nat} {C : Type} (H : C → C → Prop) (port : C) :
    Vertex m C → Vertex m C → Prop
  | p, a | a, p | a, b | b, a | b, u | u, b
  | v, p | p, v | p, parent | parent, p => True
  | twin _, u | u, twin _ | twin _, v | v, twin _ | twin _, q | q, twin _ => True
  | q, child c | child c, q => c = port
  | child c, child d => H c d
  | _, _ => False

-- The external parent is a white vertex and potential target, but never an actor.
-- All other actors may use Z or T (one white neighbor, irrespective of actor
-- color), or D (white actor with no white neighbors).
def Legal {m : Nat} {C : Type} (H : C → C → Prop) (port : C)
    (W : WSet m C) (x y : Vertex m C) : Prop :=
  x ≠ parent ∧ W y ∧
  ((Adj H port x y ∧ ∀ z, W z → Adj H port x z → z = y) ∨
    (x = y ∧ ∀ z, W z → ¬ Adj H port x z))

def erase {m : Nat} {C : Type} (W : WSet m C) (y : Vertex m C) : WSet m C :=
  fun z => W z ∧ z ≠ y

def Sub {m : Nat} {C : Type} (F W : WSet m C) : Prop := ∀ z, F z → W z

-- A row is harmless for a protected set if it sees zero protected vertices and
-- is outside the set, or sees at least two distinct protected vertices.
def SafeRow {m : Nat} {C : Type} (H : C → C → Prop) (port : C)
    (F : WSet m C) (x : Vertex m C) : Prop :=
  ((∀ z, F z → ¬ Adj H port x z) ∧ ¬ F x) ∨
  (∃ b c, F b ∧ F c ∧ Adj H port x b ∧ Adj H port x c ∧ b ≠ c)

theorem safe_row_blocks {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {F W : WSet m C} {x y : Vertex m C} (hs : Sub F W)
    (hr : SafeRow H port F x) (h : Legal H port W x y) : ¬ F y := by
  intro hy
  rcases hr with hz | ht
  · rcases h.2.2 with he | hd
    · exact hz.1 y hy he.1
    · exact hz.2 (hd.1 ▸ hy)
  · obtain ⟨b,c,hb,hc,hab,hac,hn⟩ := ht
    rcases h.2.2 with he | hd
    · exact hn ((he.2 b (hs b hb) hab).trans (he.2 c (hs c hc) hac).symm)
    · exact hd.2 b (hs b hb) hab

-- F1 is present when v is initially white; F2 when v is seeded but the
-- p--a--b--u--twin--q route remains white. F3 is present whenever the gate has no seed.
def F1 {m : Nat} {C : Type} (i j : Fin m) : WSet m C
  | q | v | parent => True
  | twin k => k = i ∨ k = j
  | _ => False

def F2 {m : Nat} {C : Type} (i j : Fin m) : WSet m C
  | p | a | b | u | q | parent => True
  | twin k => k = i ∨ k = j
  | _ => False

def F3 {m : Nat} {C : Type} (i j : Fin m) : WSet m C
  | p | a | b | u | v | parent => True
  | twin k => k = i ∨ k = j
  | _ => False

-- Every row except the frozen parent and the child port is harmless for F1.
theorem F1_rows {m : Nat} {C : Type} (H : C → C → Prop) (port : C)
    (i j : Fin m) (hij : i ≠ j) (x : Vertex m C)
    (hp : x ≠ parent) (hc : x ≠ child port) : SafeRow H port (F1 i j) x := by
  cases x with
  | p => right; exact ⟨v,parent,by simp [F1],by simp [F1],by simp [Adj],by simp [Adj],by simp⟩
  | a | b =>
      left; constructor
      · intro z hz; cases z <;> simp_all [F1, Adj]
      · simp [F1]
  | u => right; exact ⟨twin i,twin j,by simp [F1],by simp [F1],by simp [Adj],by simp [Adj],by simpa using hij⟩
  | v => right; exact ⟨twin i,twin j,by simp [F1],by simp [F1],by simp [Adj],by simp [Adj],by simpa using hij⟩
  | q => right; exact ⟨twin i,twin j,by simp [F1],by simp [F1],by simp [Adj],by simp [Adj],by simpa using hij⟩
  | parent => exact False.elim (hp rfl)
  | twin k => right; exact ⟨q,v,by simp [F1],by simp [F1],by simp [Adj],by simp [Adj],by simp⟩
  | child c =>
      left; constructor
      · intro z hz; cases z <;> simp_all [F1, Adj]
      · simp [F1]

-- Same property for F2.
theorem F2_rows {m : Nat} {C : Type} (H : C → C → Prop) (port : C)
    (i j : Fin m) (hij : i ≠ j) (x : Vertex m C)
    (hp : x ≠ parent) (hc : x ≠ child port) : SafeRow H port (F2 i j) x := by
  cases x with
  | p => right; exact ⟨a,parent,by simp [F2],by simp [F2],by simp [Adj],by simp [Adj],by simp⟩
  | a => right; exact ⟨p,b,by simp [F2],by simp [F2],by simp [Adj],by simp [Adj],by simp⟩
  | b => right; exact ⟨a,u,by simp [F2],by simp [F2],by simp [Adj],by simp [Adj],by simp⟩
  | u => right; exact ⟨b,twin i,by simp [F2],by simp [F2],by simp [Adj],by simp [Adj],by simp⟩
  | v => right; exact ⟨p,twin i,by simp [F2],by simp [F2],by simp [Adj],by simp [Adj],by simp⟩
  | q => right; exact ⟨twin i,twin j,by simp [F2],by simp [F2],by simp [Adj],by simp [Adj],by simpa using hij⟩
  | parent => exact False.elim (hp rfl)
  | twin k => right; exact ⟨u,q,by simp [F2],by simp [F2],by simp [Adj],by simp [Adj],by simp⟩
  | child c =>
      left; constructor
      · intro z hz; cases z <;> simp_all [F2, Adj]
      · simp [F2]

-- F3 has no exceptional child row, even if q has become blue.
theorem F3_rows {m : Nat} {C : Type} (H : C → C → Prop) (port : C)
    (i j : Fin m) (hij : i ≠ j) (x : Vertex m C)
    (hp : x ≠ parent) : SafeRow H port (F3 i j) x := by
  cases x with
  | p => right; exact ⟨a,v,by simp [F3],by simp [F3],by simp [Adj],by simp [Adj],by simp⟩
  | a => right; exact ⟨p,b,by simp [F3],by simp [F3],by simp [Adj],by simp [Adj],by simp⟩
  | b => right; exact ⟨a,u,by simp [F3],by simp [F3],by simp [Adj],by simp [Adj],by simp⟩
  | u => right; exact ⟨b,twin i,by simp [F3],by simp [F3],by simp [Adj],by simp [Adj],by simp⟩
  | v => right; exact ⟨p,twin i,by simp [F3],by simp [F3],by simp [Adj],by simp [Adj],by simp⟩
  | q => right; exact ⟨twin i,twin j,by simp [F3],by simp [F3],by simp [Adj],by simp [Adj],by simpa using hij⟩
  | parent => exact False.elim (hp rfl)
  | twin k => right; exact ⟨u,v,by simp [F3],by simp [F3],by simp [Adj],by simp [Adj],by simp⟩
  | child c =>
      left; constructor
      · intro z hz; cases z <;> simp_all [F3, Adj]
      · simp [F3]

-- The only possible first deletion from either protected set is q, forced by
-- the child port. This does not assume any choice of update order.
theorem F1_exit {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {i j : Fin m} (hij : i ≠ j) {W : WSet m C} {x y : Vertex m C}
    (hs : Sub (F1 i j) W) (h : Legal H port W x y) (hy : F1 i j y) :
    x = child port ∧ y = q := by
  by_cases hx : x = child port
  · subst x
    refine ⟨rfl, ?_⟩
    rcases h.2.2 with he | hd
    · cases y <;> simp_all [F1, Adj]
    · rw [← hd.1] at hy; simp [F1] at hy
  · exact False.elim (safe_row_blocks hs (F1_rows H port i j hij x h.1 hx) h hy)

theorem F2_exit {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {i j : Fin m} (hij : i ≠ j) {W : WSet m C} {x y : Vertex m C}
    (hs : Sub (F2 i j) W) (h : Legal H port W x y) (hy : F2 i j y) :
    x = child port ∧ y = q := by
  by_cases hx : x = child port
  · subst x
    refine ⟨rfl, ?_⟩
    rcases h.2.2 with he | hd
    · cases y <;> simp_all [F2, Adj]
    · rw [← hd.1] at hy; simp [F2] at hy
  · exact False.elim (safe_row_blocks hs (F2_rows H port i j hij x h.1 hx) h hy)

-- A trace is an arbitrary complete legal schedule, not a greedy algorithm.
inductive Trace {m : Nat} {C : Type} (H : C → C → Prop) (port : C) :
    WSet m C → List (Vertex m C × Vertex m C) → Prop where
  | done {W} : (∀ x, ¬ W x) → Trace H port W []
  | step {W x y es} : Legal H port W x y → Trace H port (erase W y) es →
      Trace H port W ((x,y)::es)

theorem trace_requires_exit {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {F W : WSet m C} {es : List (Vertex m C × Vertex m C)}
    (hn : ∃ z, F z)
    (exit : ∀ {W' x y}, Sub F W' → Legal H port W' x y → F y →
      x = child port ∧ y = q)
    (ht : Trace H port W es) (hs : Sub F W) : (child port,q) ∈ es := by
  classical
  induction ht with
  | done he =>
      obtain ⟨z,hz⟩ := hn
      exact False.elim (he z (hs z hz))
  | @step W x y es hl _ ih =>
      by_cases hy : F y
      · obtain ⟨hx,hy'⟩ := exit hs hl hy
        subst x; subst y; simp
      · apply List.mem_cons_of_mem
        apply ih
        intro z hz
        exact ⟨hs z hz,fun eq => hy (eq ▸ hz)⟩

theorem F1_requires_child {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {i j : Fin m} (hij : i ≠ j) {W : WSet m C} {es : List (Vertex m C × Vertex m C)}
    (ht : Trace H port W es) (hs : Sub (F1 i j) W) : (child port,q) ∈ es :=
  trace_requires_exit ⟨parent,by simp [F1]⟩ (F1_exit hij) ht hs

theorem F2_requires_child {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {i j : Fin m} (hij : i ≠ j) {W : WSet m C} {es : List (Vertex m C × Vertex m C)}
    (ht : Trace H port W es) (hs : Sub (F2 i j) W) : (child port,q) ∈ es :=
  trace_requires_exit ⟨parent,by simp [F2]⟩ (F2_exit hij) ht hs

theorem F3_blocks_trace {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {i j : Fin m} (hij : i ≠ j) {W : WSet m C} {es : List (Vertex m C × Vertex m C)}
    (hs : Sub (F3 i j) W) : ¬ Trace H port W es := by
  intro ht
  induction ht with
  | done he => exact he parent (hs parent (by simp [F3]))
  | @step W x y es hl _ ih =>
      apply ih
      intro z hz
      exact ⟨hs z hz,fun eq => safe_row_blocks hs (F3_rows H port i j hij x hl.1) hl (eq ▸ hz)⟩

-- Ordinary induced-subgraph reachability. If parent and v are omitted, every
-- p--q path contains a, b and u. The child graph is completely arbitrary.
inductive Reach {m : Nat} {C : Type} (H : C → C → Prop) (port : C)
    (W : WSet m C) (s : Vertex m C) : Vertex m C → Prop where
  | refl : W s → Reach H port W s s
  | step {x y} : Reach H port W s x → Adj H port x y → W y → Reach H port W s y

theorem Reach.end_white {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {W : WSet m C} {s x : Vertex m C} (h : Reach H port W s x) : W x := by
  cases h <;> assumption

theorem reach_preserves_side {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {W : WSet m C} {s x : Vertex m C} (side : Vertex m C → Prop)
    (closed : ∀ b c, W b → W c → Adj H port b c → (side b ↔ side c))
    (h : Reach H port W s x) (hs : side s) : side x := by
  induction h with
  | refl _ => exact hs
  | step hr he hw ih => exact (closed _ _ hr.end_white hw he).mp ih

theorem route_forces_a {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {W : WSet m C} (hparent : ¬ W parent) (hv : ¬ W v)
    (hr : Reach H port W p q) : W a := by
  classical
  apply Classical.byContradiction
  intro ha
  have closed : ∀ b c, W b → W c → Adj H port b c → (b = p ↔ c = p) := by
    intro b c hb hc he
    cases b <;> cases c <;> simp_all [Adj]
  have := reach_preserves_side (fun b => b = p) closed hr rfl
  simp at this

theorem route_forces_b {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {W : WSet m C} (hparent : ¬ W parent) (hv : ¬ W v)
    (hr : Reach H port W p q) : W b := by
  classical
  apply Classical.byContradiction
  intro hb0
  have closed : ∀ b c, W b → W c → Adj H port b c →
      ((b = p ∨ b = a) ↔ (c = p ∨ c = a)) := by
    intro b c hb hc he
    cases b <;> cases c <;> simp_all [Adj]
  have := reach_preserves_side (fun b => b = p ∨ b = a) closed hr (Or.inl rfl)
  simp at this

theorem route_forces_u {m : Nat} {C : Type} {H : C → C → Prop} {port : C}
    {W : WSet m C} (hparent : ¬ W parent) (hv : ¬ W v)
    (hr : Reach H port W p q) : W u := by
  classical
  apply Classical.byContradiction
  intro hu
  have closed : ∀ b c, W b → W c → Adj H port b c →
      ((b = p ∨ b = a ∨ b = Vertex.b) ↔ (c = p ∨ c = a ∨ c = Vertex.b)) := by
    intro b c hb hc he
    cases b <;> cases c <;> simp_all [Adj]
  have := reach_preserves_side (fun b => b = p ∨ b = a ∨ b = Vertex.b) closed hr (Or.inl rfl)
  simp at this

#print axioms F1_requires_child
#print axioms F2_requires_child
#print axioms F3_blocks_trace
#print axioms route_forces_a
#print axioms route_forces_b
#print axioms route_forces_u
end ZTDBipartiteGate82
