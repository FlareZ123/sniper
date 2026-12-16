import Std

namespace FourFamily52

abbrev C := Fin 4

def twist (c : C) : C :=
  if c = 0 then 1 else if c = 1 then 0 else if c = 2 then 3 else 2

def perm (k : Nat) (c : C) : C := if k % 2 = 0 then c else twist c

def sidePerm (s : Bool) (c : C) : C := if s then twist c else c

def anchor (s : Bool) : C := sidePerm s 0

def wall (s : Bool) (c : C) : List C :=
  if c = 0 then [] else [anchor s, sidePerm s c]

def diff (x y : List C) : List C :=
  x.filter (fun c => !y.contains c) ++ y.filter (fun c => !x.contains c)

def TwoDistinct (xs : List C) : Prop :=
  xs.length = 2 ∧ xs.Nodup

-- The exact source wall table, rewritten as a side permutation.
theorem twist_involution : ∀ c : C, twist (twist c) = c := by decide

theorem twist_injective : ∀ a b : C, a ≠ b → twist a ≠ twist b := by decide

theorem wall_nodup : ∀ s : Bool, ∀ c : C, (wall s c).Nodup := by decide

theorem wall_diff : ∀ s t : Bool, ∀ a b : C,
    a ≠ b → TwoDistinct (diff (wall s a) (wall t b)) := by unfold TwoDistinct; decide

theorem wall_boundary : ∀ s : Bool, ∀ c : C,
    c ≠ 0 → TwoDistinct (wall s c) := by unfold TwoDistinct; decide

-- Every contact with a room replaces its anchor by the slot corresponding
-- to the wall face's original color (including the empty-label case).
theorem contact_diff : ∀ s : Bool, ∀ c : C,
    diff [anchor s] (wall s c) = [sidePerm s c] := by decide

-- Two distinct original face colors stay distinct under the room coloring.
theorem perm_ne (k : Nat) (a b : C) (h : a ≠ b) : perm k a ≠ perm k b := by
  unfold perm
  split
  · exact h
  · exact twist_injective a b h

theorem perm_next (k : Nat) (c : C) : perm (k+1) c = perm k (twist c) := by
  have h : (k + 1) % 2 = 0 ↔ ¬ k % 2 = 0 := by omega
  by_cases hk : k % 2 = 0
  · have hn : ¬ (k+1) % 2 = 0 := by omega
    simp [perm, hk, hn]
  · have hn : (k+1) % 2 = 0 := by omega
    simp [perm, hk, hn, twist_involution]

theorem room_wall_contact (k : Nat) (s : Bool) (a b : C) (h : a ≠ b) :
    perm (k + s.toNat) a ≠ perm k (sidePerm s b) := by
  cases s
  · simpa [sidePerm] using perm_ne k a b h
  · change perm (k+1) a ≠ perm k (twist b)
    rw [perm_next]
    exact perm_ne k _ _ (twist_injective a b h)

-- Four global index colors suffice for all local comparisons.
-- The graph-distance and finite-support argument is analytic in the manuscript.
#print axioms wall_diff
#print axioms contact_diff
#print axioms wall_boundary
#print axioms perm_next
#print axioms room_wall_contact

end FourFamily52
