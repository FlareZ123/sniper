import Std

namespace AbstractDualParity30

def bxor (a b : Bool) : Bool := a != b

theorem bxor_assoc (a b c : Bool) : bxor (bxor a b) c = bxor a (bxor b c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem bxor_comm (a b : Bool) : bxor a b = bxor b a := by
  cases a <;> cases b <;> decide

theorem bxor_false (a : Bool) : bxor a false = a := by cases a <;> decide

theorem false_bxor (a : Bool) : bxor false a = a := by cases a <;> decide

theorem bxor_self (a : Bool) : bxor a a = false := by cases a <;> decide

theorem bxor_cancel_left (a b c : Bool) : bxor a b = bxor a c → b = c := by
  cases a <;> cases b <;> cases c <;> decide

def parity {V : Type} (p : V → Bool) : List V → Bool
  | [] => false
  | a :: l => bxor (p a) (parity p l)

theorem parity_append {V : Type} (p : V → Bool) (l r : List V) :
    parity p (l ++ r) = bxor (parity p l) (parity p r) := by
  induction l with
  | nil => simp [parity, false_bxor]
  | cons a l ih => simp [parity, ih, bxor_assoc]

theorem parity_has_true {V : Type} (p : V → Bool) (l : List V)
    (h : parity p l = true) : ∃ b ∈ l, p b = true := by
  induction l with
  | nil => simp [parity] at h
  | cons a l ih =>
    cases ha : p a with
    | true => exact ⟨a, by simp, ha⟩
    | false =>
      have ht : parity p l = true := by simpa [parity, ha, false_bxor] using h
      obtain ⟨b, hb, hp⟩ := ih ht
      exact ⟨b, by simp [hb], hp⟩

theorem parity_erase {V : Type} [DecidableEq V] (p : V → Bool) (l : List V)
    (b : V) (hb : b ∈ l) : parity p l = bxor (p b) (parity p (l.erase b)) := by
  induction l with
  | nil => simp at hb
  | cons a l ih =>
    by_cases hab : a = b
    · subst a; simp [parity]
    · have hbl : b ∈ l := by simpa [hab, Ne.symm hab] using hb
      rw [List.erase_cons_tail (by simpa using hab)]
      simp only [parity, ih hbl]
      rw [← bxor_assoc, bxor_comm (p a) (p b), bxor_assoc]

def pairParity {V : Type} (p : V → Bool) (l : List (V × V)) : Bool :=
  parity (fun z => bxor (p z.1) (p z.2)) l

theorem pair_even_by_class {V C : Type} [DecidableEq V] [DecidableEq C]
    (q : V → C) (l : List V)
    (h : ∀ c, parity (fun v => decide (q v = c)) l = false) :
    ∃ ps : List (V × V),
      (∀ z ∈ ps, q z.1 = q z.2) ∧
      (∀ p : V → Bool, parity p l = pairParity p ps) := by
  induction hn : l.length using Nat.strongRecOn generalizing l with
  | ind n ih =>
    cases l with
    | nil => exact ⟨[], by simp, by intro p; rfl⟩
    | cons a t =>
      have ht : parity (fun v => decide (q v = q a)) t = true := by
        have ha := h (q a)
        simp only [parity, decide_true] at ha
        cases ht' : parity (fun v => decide (q v = q a)) t <;> simp_all [bxor]
      obtain ⟨b, hb, hba⟩ := parity_has_true _ t ht
      have hqb : q b = q a := of_decide_eq_true hba
      let r := t.erase b
      have hr : r.length < n := by
        have hh : r.length ≤ t.length := List.length_erase_le
        simp at hn
        omega
      have hz : ∀ c, parity (fun v => decide (q v = c)) r = false := by
        intro c
        have hh := h c
        rw [parity, parity_erase _ _ b hb, hqb] at hh
        simpa [← bxor_assoc, bxor_self, false_bxor] using hh
      obtain ⟨ps, hps, hp⟩ := ih r.length hr r hz rfl
      refine ⟨(a,b)::ps, ?_, ?_⟩
      · intro z hz'; simp only [List.mem_cons] at hz'
        rcases hz' with rfl | hz'
        · exact hqb.symm
        · exact hps z hz'
      · intro p
        rw [parity, parity_erase p t b hb, ← bxor_assoc]
        simpa [pairParity, parity, r] using congrArg (bxor (bxor (p a) (p b))) (hp p)

-- A finite walk uses precisely the parity of its two endpoints.
inductive Walk {V E : Type} (ends : E → V × V) : V → V → List E → Prop
  | nil (u) : Walk ends u u []
  | cons (u v w e es) :
      (ends e = (u,v) ∨ ends e = (v,u)) →
      Walk ends v w es → Walk ends u w (e::es)

def edgeParity {V E : Type} (ends : E → V × V) (p : V → Bool) (es : List E) : Bool :=
  parity (fun e => bxor (p (ends e).1) (p (ends e).2)) es

theorem walk_boundary {V E : Type} (ends : E → V × V) (p : V → Bool)
    {u v : V} {es : List E} (hw : Walk ends u v es) :
    edgeParity ends p es = bxor (p u) (p v) := by
  induction hw with
  | nil u => simp [edgeParity, parity, bxor_self]
  | cons u v w e es he hw ih =>
    simp only [edgeParity, parity] at ih ⊢
    rw [ih]
    rcases he with he | he <;> rw [he] <;> simp only
    · simp [bxor_assoc, ← bxor_assoc (p v), bxor_self, false_bxor]
    · rw [bxor_comm (p v) (p u)]
      simp [bxor_assoc, ← bxor_assoc (p v), bxor_self, false_bxor]

-- Flatten the endpoints, with loops contributing twice.
def endpoints {V E : Type} (ends : E → V × V) (es : List E) : List V :=
  es.flatMap (fun e => [(ends e).1, (ends e).2])

theorem endpoint_parity {V E : Type} (ends : E → V × V) (p : V → Bool)
    (es : List E) : parity p (endpoints ends es) = edgeParity ends p es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp [endpoints, List.flatMap_cons, parity, edgeParity, ← bxor_assoc] at ih ⊢
    rw [ih]

theorem edgeParity_append {V E : Type} (ends : E → V × V) (p : V → Bool)
    (es fs : List E) : edgeParity ends p (es ++ fs) =
      bxor (edgeParity ends p es) (edgeParity ends p fs) := parity_append _ _ _

-- Realize a finite collection of pairs lying in the same contracted component
-- by walks using only edges outside the retained set F.
theorem realize_pairs {V E C : Type} (ends : E → V × V) (q : V → C)
    (F : E → Prop)
    (connect : ∀ u v, q u = q v → ∃ es, Walk ends u v es ∧ ∀ e ∈ es, ¬ F e)
    (ps : List (V × V)) (h : ∀ z ∈ ps, q z.1 = q z.2) :
    ∃ back : List E, (∀ e ∈ back, ¬ F e) ∧
      (∀ p : V → Bool, edgeParity ends p back = pairParity p ps) := by
  induction ps with
  | nil => exact ⟨[], by simp, by intro p; rfl⟩
  | cons z ps ih =>
    obtain ⟨es, hw, hF⟩ := connect z.1 z.2 (h z (by simp))
    obtain ⟨fs, hf, he⟩ := ih (fun w hw' => h w (by simp [hw']))
    refine ⟨es ++ fs, ?_, ?_⟩
    · intro e he'; rcases List.mem_append.mp he' with he' | he'
      · exact hF e he'
      · exact hf e he'
    · intro p
      rw [edgeParity_append, walk_boundary ends p hw, he p]
      rfl

theorem lift_projection {V E C : Type} [DecidableEq V] [DecidableEq C]
    (ends : E → V × V) (q : V → C) (F : E → Prop)
    (connect : ∀ u v, q u = q v → ∃ es, Walk ends u v es ∧ ∀ e ∈ es, ¬ F e)
    (front : List E)
    (h : ∀ c, edgeParity ends (fun v => decide (q v = c)) front = false) :
    ∃ back : List E, (∀ e ∈ back, ¬ F e) ∧
      (∀ p : V → Bool, edgeParity ends p (front ++ back) = false) := by
  have hh : ∀ c, parity (fun v => decide (q v = c)) (endpoints ends front) = false := by
    intro c; rw [endpoint_parity]; exact h c
  obtain ⟨ps, hps, hp⟩ := pair_even_by_class q (endpoints ends front) hh
  obtain ⟨back, hb, he⟩ := realize_pairs ends q F connect ps hps
  refine ⟨back, hb, ?_⟩
  intro p
  rw [edgeParity_append, he p, ← hp p, endpoint_parity, bxor_self]

-- Conversely, deleting internal edges does not change parity in any component.
theorem internal_zero {V E C : Type} (ends : E → V × V) (q : V → C)
    (F : E → Prop) (hF : ∀ e, ¬ F e → q (ends e).1 = q (ends e).2)
    (back : List E) (hb : ∀ e ∈ back, ¬ F e) (p : C → Bool) :
    edgeParity ends (fun v => p (q v)) back = false := by
  induction back with
  | nil => rfl
  | cons e es ih =>
    have he := hF e (hb e (by simp))
    have ht := ih (fun e he' => hb e (by simp [he']))
    simp [edgeParity, parity, he, bxor_self, false_bxor] at ht ⊢
    exact ht

theorem projection_equivalence {V E C : Type} [DecidableEq V] [DecidableEq C]
    (ends : E → V × V) (q : V → C) (F : E → Prop)
    (connect : ∀ u v, q u = q v → ∃ es, Walk ends u v es ∧ ∀ e ∈ es, ¬ F e)
    (hF : ∀ e, ¬ F e → q (ends e).1 = q (ends e).2)
    (front : List E) :
    (∀ c, edgeParity ends (fun v => decide (q v = c)) front = false) ↔
    (∃ back : List E, (∀ e ∈ back, ¬ F e) ∧
      (∀ p : V → Bool, edgeParity ends p (front ++ back) = false)) := by
  constructor
  · exact lift_projection ends q F connect front
  · rintro ⟨back, hb, hp⟩ c
    have hh := hp (fun v => decide (q v = c))
    rw [edgeParity_append, internal_zero ends q F hF back hb (fun x => decide (x = c)), bxor_false] at hh
    exact hh

#print axioms parity_erase
#print axioms pair_even_by_class
#print axioms walk_boundary
#print axioms endpoint_parity
#print axioms lift_projection
#print axioms projection_equivalence

end AbstractDualParity30
