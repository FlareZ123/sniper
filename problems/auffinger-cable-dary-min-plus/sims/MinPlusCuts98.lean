import Std

namespace MinPlusCuts98

/-- A finite marked min-plus tree; a d-ary SUM or MIN gate is represented
by a binary fold of the same operation on its d children. A leaf index
may be chosen freely (in the actual tree distinct leaves have distinct indices). -/
inductive Tree where
  | leaf : Nat → Tree
  | plus : Tree → Tree → Tree
  | meet : Tree → Tree → Tree
  deriving Repr

def eval (w : Nat → Nat) : Tree → Nat
  | .leaf i => w i
  | .plus a b => eval w a + eval w b
  | .meet a b => min (eval w a) (eval w b)

/-- Exactly the leaf lists reachable by retaining all SUM children and
one MIN child. Multiplicity is kept; no artificial independence assumption. -/
inductive Cut : Tree → List Nat → Prop where
  | leaf (i : Nat) : Cut (.leaf i) [i]
  | plus {a b : Tree} {as bs : List Nat} : Cut a as → Cut b bs → Cut (.plus a b) (as ++ bs)
  | left {a b : Tree} {as : List Nat} : Cut a as → Cut (.meet a b) as
  | right {a b : Tree} {bs : List Nat} : Cut b bs → Cut (.meet a b) bs

def weight (w : Nat → Nat) (xs : List Nat) : Nat := (xs.map w).sum

@[simp] theorem weight_append (w : Nat → Nat) (xs ys : List Nat) :
    weight w (xs ++ ys) = weight w xs + weight w ys := by
  simp [weight, List.sum_append]

theorem lower_than_every_cut (w : Nat → Nat) {t : Tree} {xs : List Nat} (h : Cut t xs) :
    eval w t ≤ weight w xs := by
  induction h with
  | leaf i => simp [eval, weight]
  | plus ha hb ia ib => simpa [eval] using Nat.add_le_add ia ib
  | left ha ia => exact Nat.le_trans (Nat.min_le_left _ _) ia
  | right hb ib => exact Nat.le_trans (Nat.min_le_right _ _) ib

theorem has_optimal_cut (w : Nat → Nat) (t : Tree) :
    ∃ xs, Cut t xs ∧ eval w t = weight w xs := by
  induction t with
  | leaf i => exact ⟨[i], Cut.leaf i, by simp [eval, weight]⟩
  | plus a b ia ib =>
    obtain ⟨as, ha, ea⟩ := ia
    obtain ⟨bs, hb, eb⟩ := ib
    exact ⟨as ++ bs, Cut.plus ha hb, by simp [eval, ea, eb]⟩
  | meet a b ia ib =>
    obtain ⟨as, ha, ea⟩ := ia
    obtain ⟨bs, hb, eb⟩ := ib
    by_cases h : eval w a ≤ eval w b
    · exact ⟨as, Cut.left ha, by rw [eval, Nat.min_eq_left h, ea]⟩
    · exact ⟨bs, Cut.right hb, by rw [eval, Nat.min_eq_right (Nat.le_of_not_ge h), eb]⟩

@[simp] theorem unit_weight (xs : List Nat) : weight (fun _ => 1) xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons i xs ih => simp [weight] at ih ⊢; omega

/-- The unit-mass tree value is exactly the minimum cardinality of an
admissible leaf list, not the number of paths in the full tree. -/
theorem unit_cut_cardinality (t : Tree) :
    (∃ xs, Cut t xs ∧ eval (fun _ => 1) t = xs.length) ∧
    (∀ xs, Cut t xs → eval (fun _ => 1) t ≤ xs.length) := by
  constructor
  · obtain ⟨xs, h, e⟩ := has_optimal_cut (fun _ => 1) t
    exact ⟨xs, h, by simpa using e⟩
  · intro xs h
    simpa using lower_than_every_cut (fun _ => 1) h

/-- All unit masses remain positive, so a SUM of two nonempty children
cannot be part of a unit-valued selected path. -/
theorem eval_unit_pos (t : Tree) : 0 < eval (fun _ => 1) t := by
  induction t with
  | leaf => simp [eval]
  | plus a b ha hb => simp [eval]; omega
  | meet a b ha hb => simp [eval]; omega

inductive PureMinPath : Tree → Prop where
  | leaf (i : Nat) : PureMinPath (.leaf i)
  | left {a b : Tree} : PureMinPath a → PureMinPath (.meet a b)
  | right {a b : Tree} : PureMinPath b → PureMinPath (.meet a b)

theorem pure_min_iff_unit (t : Tree) : PureMinPath t ↔ eval (fun _ => 1) t = 1 := by
  induction t with
  | leaf i => exact ⟨fun _ => rfl, fun _ => PureMinPath.leaf i⟩
  | plus a b ia ib =>
    constructor
    · intro h; cases h
    · intro h
      have ha := eval_unit_pos a
      have hb := eval_unit_pos b
      simp [eval] at h
      omega
  | meet a b ia ib =>
    constructor
    · intro h
      have ha := eval_unit_pos a
      have hb := eval_unit_pos b
      cases h with
      | left h => have e := ia.mp h; simp [eval]; omega
      | right h => have e := ib.mp h; simp [eval]; omega
    · intro h
      have ha := eval_unit_pos a
      have hb := eval_unit_pos b
      simp [eval] at h
      by_cases h' : eval (fun _ => 1) a = 1
      · exact PureMinPath.left (ia.mpr h')
      · exact PureMinPath.right (ib.mpr (by omega))

/-- A feasible choice of k leaves with weights at most B bounds the
actual tree mass by kB. This is the deterministic input to the finite-limit
initial-law theorem. -/
theorem weight_le_length_mul (w : Nat → Nat) (B : Nat) (xs : List Nat)
    (h : ∀ i ∈ xs, w i ≤ B) : weight w xs ≤ xs.length * B := by
  induction xs with
  | nil => simp [weight]
  | cons i xs ih =>
    have hi := h i (by simp)
    have hs : ∀ j ∈ xs, w j ≤ B := by
      intro j hj; exact h j (by simp [hj])
    have he := ih hs
    simp [weight, Nat.succ_mul] at he ⊢
    omega

theorem selected_leaf_upper (w : Nat → Nat) (B : Nat) {t : Tree} {xs : List Nat}
    (hc : Cut t xs) (h : ∀ i ∈ xs, w i ≤ B) : eval w t ≤ xs.length * B :=
  Nat.le_trans (lower_than_every_cut w hc) (weight_le_length_mul w B xs h)

#print axioms lower_than_every_cut
#print axioms has_optimal_cut
#print axioms unit_cut_cardinality
#print axioms pure_min_iff_unit
#print axioms selected_leaf_upper

end MinPlusCuts98
