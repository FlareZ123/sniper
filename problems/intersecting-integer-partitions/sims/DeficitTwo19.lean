import Std

namespace DeficitTwo19

-- A bounded branch-and-bound certificate. False is conservative if fuel expires.
def rejectClique {α : Type} (p : α → α → Bool) : Nat → Nat → List α → Bool
  | 0, _, _ => false
  | _ + 1, 0, _ => false
  | _ + 1, _ + 1, [] => true
  | f + 1, n + 1, x :: xs =>
      if xs.length < n then true
      else rejectClique p f n (xs.filter (p x)) && rejectClique p f (n+1) xs

theorem rejectClique_sound {α : Type} (p : α → α → Bool) (f : Nat) :
    ∀ (n : Nat) (xs ys : List α), rejectClique p f n xs = true →
      ys.Sublist xs → ys.length = n → ys.Pairwise (fun a b => p a b = true) → False := by
  induction f with
  | zero =>
    intro n xs ys h
    simp [rejectClique] at h
  | succ f ih =>
    intro n xs ys h hs hl hp
    cases n with
    | zero => simp [rejectClique] at h
    | succ n =>
      cases xs with
      | nil =>
        have e := List.sublist_nil.mp hs
        simp [e] at hl
      | cons x xs =>
        by_cases short : xs.length < n
        · have le := hs.length_le
          simp at le
          omega
        · simp [rejectClique, short] at h
          rcases List.sublist_cons_iff.mp hs with ht | ⟨zs, he, ht⟩
          · exact ih (n+1) xs ys h.2 ht hl hp
          · subst ys
            have ph := List.pairwise_cons.mp hp
            have hf : zs.filter (p x) = zs := List.filter_eq_self.mpr ph.1
            have ht' := ht.filter (p x)
            rw [hf] at ht'
            exact ih n (xs.filter (p x)) zs h.1 ht' (by simpa using hl) ph.2

-- Sorted positive partitions of the excess, generated with fuel m.
def partitions : Nat → Nat → Nat → List (List Nat)
  | 0, m, _ => if m == 0 then [[]] else []
  | f+1, m, lo => if m == 0 then [[]] else
      (List.range' lo (m+1-lo)).flatMap fun a =>
        (partitions f (m-a) a).map (fun tail => a :: tail)

def shared : List Nat → List Nat → Nat
  | [], _ => 0
  | x :: xs, ys =>
    if ys.contains x then 1 + shared xs (ys.erase x)
    else shared xs ys

def close (x y : List Nat) : Bool :=
  decide (max x.length y.length - shared x y ≤ 2)

def excessPartitions (m : Nat) : List (List Nat) := partitions m m 1

def finiteCheck (m bound : Nat) : Bool :=
  let ps := excessPartitions m
  rejectClique close (ps.length+1) (bound+1) ps

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_certificates :
    finiteCheck 0 1 = true ∧ finiteCheck 1 1 = true ∧
    finiteCheck 2 2 = true ∧ finiteCheck 3 2 = true ∧
    finiteCheck 4 3 = true ∧ finiteCheck 5 4 = true ∧
    finiteCheck 6 4 = true ∧ finiteCheck 7 4 = true ∧
    finiteCheck 8 5 = true ∧ finiteCheck 9 5 = true ∧
    finiteCheck 10 6 = true ∧ finiteCheck 11 6 = true ∧
    finiteCheck 12 7 = true ∧ finiteCheck 13 7 = true := by decide

theorem finiteCheck_sound (m bound : Nat) (h : finiteCheck m bound = true) :
    ∀ ys : List (List Nat), ys.Sublist (excessPartitions m) →
      ys.length = bound+1 → ys.Pairwise (fun a b => close a b = true) → False := by
  intro ys hs hl hp
  exact rejectClique_sound close ((excessPartitions m).length+1) (bound+1)
    (excessPartitions m) ys h hs hl hp

#print axioms rejectClique_sound
#print axioms finite_certificates
#print axioms finiteCheck_sound
end DeficitTwo19
