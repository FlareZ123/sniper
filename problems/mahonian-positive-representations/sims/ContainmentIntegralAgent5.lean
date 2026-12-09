import Std

namespace ContainmentIntegralAgent5

/-- Up crossings and down crossings of a Boolean threshold along a path. -/
def up : Bool → List Bool → Nat
  | _, [] => 0
  | a, b :: bs => (if !a && b then 1 else 0) + up b bs

def down : Bool → List Bool → Nat
  | _, [] => 0
  | a, b :: bs => (if a && !b then 1 else 0) + down b bs

def lastSide : Bool → List Bool → Bool
  | a, [] => a
  | _, b :: bs => lastSide b bs

def bit : Bool → Nat
  | false => 0
  | true => 1

theorem crossing_balance (a : Bool) (bs : List Bool) :
    up a bs + bit a = down a bs + bit (lastSide a bs) := by
  induction bs generalizing a with
  | nil => simp [up, down, lastSide]
  | cons b bs ih =>
    have h := ih b
    cases a <;> cases b <;> simp [up, down, lastSide, bit] at h ⊢ <;> omega

/-- Count crossings ending on the side opposite to the terminal side. -/
def minority (a : Bool) (bs : List Bool) : Nat :=
  if lastSide a bs then down a bs else up a bs

theorem minority_lower (a : Bool) (bs : List Bool) :
    2 * minority a bs ≤ up a bs + down a bs := by
  have h := crossing_balance a bs
  cases hlast : lastSide a bs <;> cases a <;>
    simp [minority, hlast, bit] at h ⊢ <;> omega

theorem minority_error (a : Bool) (bs : List Bool) :
    up a bs + down a bs ≤ 2 * minority a bs + 1 := by
  have h := crossing_balance a bs
  cases hlast : lastSide a bs <;> cases a <;>
    simp [minority, hlast, bit] at h ⊢ <;> omega

theorem lastSide_snoc (a : Bool) (bs : List Bool) (b : Bool) :
    lastSide a (bs ++ [b]) = b := by
  induction bs generalizing a with
  | nil => rfl
  | cons c cs ih => simpa [lastSide] using ih c

/-- A terminal edge contributes zero to minority: its target is the terminal side. -/
theorem minority_snoc (a : Bool) (bs : List Bool) (b : Bool) :
    minority a (bs ++ [b]) =
      (if b then down a bs else up a bs) := by
  induction bs generalizing a with
  | nil => cases a <;> cases b <;> decide
  | cons c cs ih =>
    have hi := ih c
    simp only [minority, lastSide_snoc] at hi
    simp only [List.cons_append, minority, lastSide, lastSide_snoc, up, down]
    cases b <;> simp at hi ⊢ <;> omega

/-- Additive bound for the scaled fractional loss; one per path plus omitted incidences. -/
theorem total_scaled_loss (counts : List (Nat × Nat)) (omitted : Nat)
    (h : ∀ p ∈ counts, 2 * p.2 ≤ p.1 ∧ p.1 ≤ 2 * p.2 + 1) :
    4 * (counts.map Prod.snd).sum ≤ 2 * (counts.map Prod.fst).sum + omitted ∧
    2 * (counts.map Prod.fst).sum + omitted ≤
      4 * (counts.map Prod.snd).sum + 2 * counts.length + omitted := by
  induction counts with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

#print axioms crossing_balance
#print axioms minority_lower
#print axioms minority_error
#print axioms minority_snoc
#print axioms total_scaled_loss

end ContainmentIntegralAgent5
