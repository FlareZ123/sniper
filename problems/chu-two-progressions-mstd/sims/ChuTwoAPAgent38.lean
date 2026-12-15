import Std

def natBit (x : Bool) : Nat := if x then 1 else 0

def countOn {α : Type} : List α → (α → Bool) → Nat
  | [], _ => 0
  | x :: xs, p => natBit (p x) + countOn xs p

/-- Pointwise cardinality bookkeeping for the union/difference decomposition. -/
theorem pointwise_accounting (c cn u v : Bool) :
    natBit (c || cn || u || v) + natBit (u && v && !c) =
      natBit c + natBit (u && !c) + natBit (v && !c) +
      natBit (cn && !c && !u && !v) := by
  cases c <;> cases cn <;> cases u <;> cases v <;> decide

/-- Summing the pointwise identity over any finite ambient list preserves the
exact accounting identity. Repeated list entries are counted with multiplicity
on both sides, so this lemma needs no nodup or universe-completeness premise. -/
theorem list_accounting {α : Type} (xs : List α)
    (c cn u v : α → Bool)
    (h : ∀ x, natBit (c x || cn x || u x || v x) + natBit (u x && v x && !c x) =
      natBit (c x) + natBit (u x && !c x) + natBit (v x && !c x) +
      natBit (cn x && !c x && !u x && !v x)) :
    countOn xs (fun x => c x || cn x || u x || v x) +
      countOn xs (fun x => u x && v x && !c x) =
    countOn xs c + countOn xs (fun x => u x && !c x) +
      countOn xs (fun x => v x && !c x) +
      countOn xs (fun x => cn x && !c x && !u x && !v x) := by
  induction xs with
  | nil => simp [countOn]
  | cons x xs ih =>
      simp only [countOn]
      have hx := h x
      omega

#print axioms pointwise_accounting
#print axioms list_accounting
