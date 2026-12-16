import Std

namespace HyperDomatic21

variable {V E : Type}

-- Root edges are labelled, even when their incidence sets coincide.
def touch (inc : E → V → Prop) (e f : E) : Prop := ∃ v, inc e v ∧ inc f v

def dominates (inc : E → V → Prop) (k : Nat) (color : E → Fin k) : Prop :=
  ∀ e c, ∃ f, touch inc e f ∧ color f = c

def Missing (C : V → Prop) (sel : E → V → Prop) (base : E → Option (Fin k)) :=
  { x : V × Fin k // C x.1 ∧ ∀ e, sel e x.1 → base e ≠ some x.2 }

-- Repair an arbitrary proper partial colouring, assuming a distinct unused
-- incident edge is assigned to every missing (cover vertex, colour) pair.
-- This is the deterministic endpoint of the Hall argument.
noncomputable def repaired {k : Nat} (hk : 0 < k) {C : V → Prop}
    {sel : E → V → Prop} (base : E → Option (Fin k))
    (assign : Missing C sel base → E) (e : E) : Fin k := by
  classical
  exact match base e with
  | some c => c
  | none => if h : ∃ x, assign x = e then (Classical.choose h).val.2 else ⟨0,hk⟩

theorem repaired_base {k : Nat} (hk : 0 < k) {C : V → Prop}
    {sel : E → V → Prop} {base : E → Option (Fin k)}
    (assign : Missing C sel base → E) {e : E} {c : Fin k}
    (h : base e = some c) : repaired hk base assign e = c := by
  simp [repaired,h]

theorem repaired_assigned {k : Nat} (hk : 0 < k) {C : V → Prop}
    {sel : E → V → Prop} {base : E → Option (Fin k)}
    (assign : Missing C sel base → E)
    (injective : ∀ x y, assign x = assign y → x = y)
    (unused : ∀ x, base (assign x) = none) (x : Missing C sel base) :
    repaired hk base assign (assign x) = x.val.2 := by
  classical
  have h : ∃ y, assign y = assign x := ⟨x,rfl⟩
  have heq : Classical.choose h = x := injective _ _ (Classical.choose_spec h)
  simp [repaired,unused,h,heq]

-- Clipping incidence sets does not lose the original domination implication:
-- every original edge meets the cover, and selected edges are truly incident.
theorem reserve_repair_transfer {k : Nat} (hk : 0 < k)
    (inc sel : E → V → Prop) (C : V → Prop)
    (subset : ∀ e v, sel e v → inc e v)
    (cover : ∀ e, ∃ v, inc e v ∧ C v)
    (base : E → Option (Fin k))
    (assign : Missing C sel base → E)
    (injective : ∀ x y, assign x = assign y → x = y)
    (unused : ∀ x, base (assign x) = none)
    (incid : ∀ x, sel (assign x) x.val.1) :
    dominates inc k (repaired hk base assign) := by
  classical
  intro e c
  obtain ⟨v,hv,hC⟩ := cover e
  by_cases h : ∃ f, sel f v ∧ base f = some c
  · obtain ⟨f,hf,hcolor⟩ := h
    exact ⟨f,⟨v,hv,subset f v hf⟩,repaired_base hk assign hcolor⟩
  · have hm : ∀ f, sel f v → base f ≠ some c := by
      intro f hf hc
      exact h ⟨f,hf,hc⟩
    let x : Missing C sel base := ⟨(v,c),hC,hm⟩
    exact ⟨assign x,⟨v,hv,subset _ _ (incid x)⟩,
      repaired_assigned hk assign injective unused x⟩

-- The integer accounting behind the reserve size. Here h is the discrepancy
-- bound (r-1 for rank r), a is an upper bound on the chromatic excess.
theorem reserve_accounting (r b a h : Nat) (_hr : 1 ≤ r)
    (hs : r*(a+2*h)+h ≤ b) (s : Nat) (hS : s = r*(a+2*h)+h)
    (reserved : Nat) (lower : s-h ≤ reserved) (upper : reserved ≤ s+h)
    (hd : reserved ≤ b) :
    r*(a+2*h) ≤ reserved ∧
    b-reserved ≤ b-s+h ∧
    (b-s+h+a)-(b-reserved) ≤ a+2*h := by
  constructor
  · omega
  constructor <;> omega

theorem palette_formula (r b a h : Nat) (hr : 1 ≤ r)
    (hs : r*(a+2*h)+h ≤ b) :
    b-(r*(a+2*h)+h)+h+a = b-(r-1)*a-2*r*h := by
  have h1 : r*a = (r-1)*a+a := by
    have he : r = r-1+1 := by omega
    calc
      r*a = (r-1+1)*a := congrArg (fun x => x*a) he
      _ = (r-1)*a+a := by simp [Nat.add_mul]
  have h2 : r*(a+2*h) = r*a+2*r*h := by
    rw [Nat.mul_add]
    simp [Nat.mul_left_comm, Nat.mul_comm]
  omega

-- Every edge has at most r vertices, each with at most b-1 other
-- incident edges. Summing these local loads bounds its open neighbourhood.
theorem sum_le_length_mul (l : List Nat) (q : Nat)
    (h : ∀ x ∈ l, x ≤ q) : l.sum ≤ l.length*q := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ q := h x (by simp)
    have hxs : ∀ y ∈ xs, y ≤ q := fun y hy => h y (by simp [hy])
    have htail := ih hxs
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem threshold_degree (r b D : Nat) (loads : List Nat)
    (hD : D ≤ loads.sum) (hLen : loads.length ≤ r)
    (hLoad : ∀ x ∈ loads, x ≤ b-1) : D ≤ r*(b-1) := by
  exact Nat.le_trans hD (Nat.le_trans (sum_le_length_mul loads (b-1) hLoad)
    (Nat.mul_le_mul_right (b-1) hLen))

-- In an r-partite root, a dominating class must meet every edge. Thus any
-- nonempty box of vertices avoided by its members cannot contain an edge.
-- This is the precise implication used in the sharp random linear family.
abbrev PartEdge (r m : Nat) := Fin r → Fin m

def partTouch {r m : Nat} (e f : PartEdge r m) : Prop := ∃ i, e i = f i

theorem box_obstruction {r m : Nat} (H F : PartEdge r m → Prop)
    (S : Fin r → Fin m → Prop)
    (box : ∃ e, H e ∧ ∀ i, S i (e i))
    (avoided : ∀ f, F f → ∀ i, ¬ S i (f i)) :
    ¬ (∀ e, H e → ∃ f, F f ∧ partTouch e f) := by
  intro hd
  obtain ⟨e,he,hS⟩ := box
  obtain ⟨f,hf,i,hi⟩ := hd e he
  exact avoided f hf i (hi ▸ hS i)

-- Each edge can meet at most one vertex in each part, formalized by the
-- function model; a matching of the whole part covers all root edges.
theorem matching_dominates {r m : Nat} (i : Fin r)
    (H F : PartEdge r m → Prop)
    (full : ∀ v : Fin m, ∃ f, F f ∧ f i = v) :
    ∀ e, H e → ∃ f, F f ∧ partTouch e f := by
  intro e _
  obtain ⟨f,hf,hfi⟩ := full (e i)
  exact ⟨f,hf,⟨i,hfi.symm⟩⟩

#print axioms repaired_base
#print axioms repaired_assigned
#print axioms reserve_repair_transfer
#print axioms reserve_accounting
#print axioms palette_formula
#print axioms sum_le_length_mul
#print axioms threshold_degree
#print axioms box_obstruction
#print axioms matching_dominates

end HyperDomatic21
