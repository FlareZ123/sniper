import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace BoxLayerAgent1

/-- The base rows are length-b words over six symbols. -/
def develop (shift order : Nat) (base : List (List Nat)) : List (List Nat) :=
  base.flatMap fun row => (List.range order).map fun t => row.map fun c => (c + t * shift) % 6

/-- Encode a colored row pair by a unique natural number. -/
def rowSlots (b : Nat) (row : List Nat) : List Nat :=
  (List.range b).flatMap fun i =>
    ((List.range b).filter fun j => i < j).filterMap fun j =>
      if row[i]! == row[j]! then some ((i*b+j)*6+row[i]!) else none

def uniqueSlots (seen : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => !(seen.testBit x) && uniqueSlots (seen ||| (1 <<< x)) xs

theorem uniqueSlots_sound (seen : Nat) (xs : List Nat)
    (h : uniqueSlots seen xs = true) : xs.Nodup ∧ ∀ x ∈ xs, seen.testBit x = false := by
  induction xs generalizing seen with
  | nil => simp
  | cons a xs ih =>
    simp only [uniqueSlots, Bool.and_eq_true, Bool.not_eq_true'] at h
    have H := ih (seen ||| (1 <<< a)) h.2
    have absent : a ∉ xs := by
      intro ha
      have bad := H.2 a ha
      simp [Nat.testBit_or, Nat.testBit_shiftLeft] at bad
    refine ⟨List.nodup_cons.mpr ⟨absent, H.1⟩, ?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with he | hm
    · simpa [he] using h.1
    · have hbit := H.2 x hm
      simp only [Nat.testBit_or] at hbit
      cases hs : seen.testBit x <;> simp_all

def valid (b h : Nat) (rows : List (List Nat)) : Bool :=
  rows.length == h && rows.all (fun r => r.length == b && r.all (· < 6)) &&
  uniqueSlots 0 (rows.flatMap (rowSlots b))

def base15 : List (List Nat) := [
  [3, 5, 1, 3, 0, 2, 0, 2, 5, 1, 4, 3, 4, 4, 5],
  [2, 4, 3, 5, 0, 4, 1, 1, 3, 0, 5, 3, 4, 2, 5],
  [4, 5, 3, 0, 2, 5, 5, 3, 1, 4, 3, 2, 4, 0, 1],
  [1, 2, 2, 0, 3, 3, 4, 3, 4, 0, 5, 4, 5, 5, 1],
  [4, 4, 4, 1, 5, 2, 3, 5, 3, 0, 0, 2, 3, 5, 1],
  [2, 1, 5, 3, 4, 4, 4, 1, 2, 0, 3, 0, 3, 5, 5],
  [1, 3, 0, 5, 5, 3, 1, 4, 5, 2, 2, 4, 3, 0, 4],
  [5, 3, 0, 2, 4, 5, 0, 3, 1, 4, 5, 3, 1, 2, 4],
  [5, 3, 3, 4, 5, 1, 5, 2, 1, 3, 4, 4, 0, 0, 2],
  [3, 4, 3, 0, 0, 3, 1, 5, 2, 2, 5, 5, 1, 4, 4],
  [4, 1, 0, 3, 5, 3, 2, 4, 3, 5, 4, 1, 0, 2, 5],
  [0, 4, 3, 3, 1, 5, 0, 1, 4, 5, 4, 2, 2, 5, 3],
  [5, 3, 1, 3, 2, 1, 3, 4, 0, 4, 0, 5, 2, 4, 5],
  [1, 2, 5, 1, 4, 3, 3, 5, 0, 5, 3, 4, 2, 4, 0],
  [4, 1, 2, 0, 3, 4, 5, 0, 3, 1, 2, 4, 5, 3, 5],
  [5, 0, 4, 5, 3, 1, 4, 5, 2, 1, 0, 3, 3, 2, 4],
  [0, 3, 4, 4, 3, 5, 2, 0, 5, 1, 2, 1, 5, 4, 3],
  [1, 0, 5, 2, 5, 5, 4, 3, 0, 4, 4, 2, 3, 1, 3],
  [0, 5, 1, 5, 1, 4, 3, 2, 0, 5, 4, 3, 2, 3, 4],
  [3, 4, 5, 4, 1, 2, 4, 0, 5, 3, 1, 5, 3, 0, 2],
  [4, 2, 5, 5, 4, 1, 3, 2, 4, 3, 0, 0, 5, 1, 3],
  [0, 5, 4, 2, 5, 2, 1, 3, 3, 3, 5, 4, 4, 1, 0],
  [5, 1, 4, 2, 1, 0, 2, 4, 4, 5, 3, 0, 5, 3, 3],
  [2, 2, 1, 4, 4, 3, 5, 5, 5, 3, 1, 0, 4, 3, 0],
  [3, 3, 0, 4, 0, 4, 5, 4, 2, 5, 2, 5, 1, 3, 1],
  [3, 5, 2, 4, 3, 0, 2, 1, 4, 4, 3, 5, 1, 5, 0]
]

def grid15 := develop 3 2 base15

theorem grid15_certificate : valid 15 52 grid15 = true := by decide

#print axioms grid15_certificate

theorem grid15_slot_nodup : (grid15.flatMap (rowSlots 15)).Nodup := by
  have h := grid15_certificate
  simp only [valid, Bool.and_eq_true] at h
  exact (uniqueSlots_sound 0 _ h.2).1

#print axioms grid15_slot_nodup

def base16 : List (List Nat) := [
  [2, 3, 0, 4, 4, 1, 5, 4, 2, 3, 5, 1, 3, 2, 0, 5],
  [4, 3, 4, 3, 3, 2, 5, 5, 0, 5, 1, 4, 2, 1, 2, 0],
  [2, 4, 1, 1, 4, 5, 2, 3, 5, 0, 2, 3, 3, 4, 0, 5],
  [5, 1, 1, 0, 2, 3, 5, 4, 5, 0, 2, 4, 3, 3, 4, 2],
  [4, 2, 5, 2, 1, 4, 5, 0, 1, 3, 0, 3, 5, 3, 2, 4],
  [3, 0, 2, 5, 2, 0, 5, 1, 2, 4, 1, 5, 3, 4, 3, 4],
  [2, 2, 3, 5, 3, 4, 1, 4, 4, 2, 5, 0, 0, 1, 5, 3],
  [0, 5, 2, 4, 3, 3, 3, 0, 5, 1, 4, 4, 2, 5, 1, 2],
  [4, 2, 5, 4, 3, 1, 0, 5, 5, 3, 3, 2, 4, 0, 1, 2],
  [4, 2, 5, 3, 4, 3, 0, 3, 2, 0, 5, 5, 2, 1, 4, 1],
  [1, 3, 1, 0, 5, 0, 4, 5, 4, 2, 2, 3, 2, 5, 4, 3],
  [5, 1, 4, 5, 2, 1, 2, 4, 3, 4, 3, 2, 3, 5, 0, 0],
  [5, 5, 3, 4, 0, 3, 4, 5, 1, 3, 2, 1, 0, 2, 2, 4],
  [5, 3, 4, 4, 1, 5, 3, 0, 2, 2, 5, 2, 1, 4, 3, 0],
  [1, 2, 2, 3, 1, 4, 0, 5, 3, 3, 2, 4, 0, 4, 5, 5],
  [3, 1, 4, 0, 5, 4, 4, 2, 0, 3, 1, 5, 2, 2, 5, 3],
  [1, 2, 3, 5, 4, 4, 2, 2, 0, 4, 0, 1, 5, 3, 3, 5]
]

def grid16 := develop 2 3 base16

theorem grid16_certificate : valid 16 51 grid16 = true := by decide

#print axioms grid16_certificate

theorem grid16_slot_nodup : (grid16.flatMap (rowSlots 16)).Nodup := by
  have h := grid16_certificate
  simp only [valid, Bool.and_eq_true] at h
  exact (uniqueSlots_sound 0 _ h.2).1

#print axioms grid16_slot_nodup

def base17 : List (List Nat) := [
  [5, 4, 2, 1, 3, 2, 4, 0, 1, 5, 5, 4, 3, 3, 2, 1, 0],
  [0, 0, 1, 1, 4, 4, 2, 4, 5, 5, 3, 3, 0, 1, 3, 2, 5],
  [4, 3, 3, 5, 2, 2, 0, 1, 1, 5, 0, 4, 2, 1, 5, 4, 3],
  [3, 5, 3, 5, 1, 2, 5, 4, 0, 0, 1, 4, 4, 0, 3, 2, 1],
  [5, 0, 2, 4, 2, 3, 1, 1, 0, 1, 4, 4, 3, 2, 5, 3, 5],
  [3, 0, 2, 4, 1, 4, 0, 3, 2, 5, 3, 0, 2, 5, 1, 5, 4],
  [5, 2, 0, 3, 4, 5, 0, 1, 3, 4, 2, 5, 2, 0, 1, 4, 3],
  [5, 1, 4, 5, 1, 4, 0, 2, 2, 0, 3, 4, 5, 1, 0, 3, 3],
  [1, 3, 4, 1, 4, 0, 0, 5, 0, 3, 5, 5, 4, 2, 1, 3, 2],
  [5, 5, 0, 4, 3, 0, 2, 1, 3, 4, 0, 2, 4, 5, 3, 1, 1],
  [1, 5, 2, 0, 1, 0, 2, 5, 4, 0, 4, 3, 4, 3, 5, 3, 2],
  [5, 0, 1, 3, 5, 4, 5, 1, 4, 4, 0, 2, 2, 0, 3, 3, 2],
  [5, 4, 5, 3, 3, 1, 2, 5, 2, 4, 3, 0, 0, 2, 4, 1, 0],
  [0, 1, 1, 0, 5, 2, 4, 2, 5, 3, 3, 5, 3, 2, 4, 1, 4],
  [3, 5, 4, 2, 5, 3, 0, 0, 4, 5, 2, 3, 1, 2, 4, 0, 1],
  [1, 0, 1, 0, 4, 5, 5, 2, 4, 1, 5, 4, 2, 3, 3, 2, 3],
  [1, 4, 2, 3, 5, 0, 3, 1, 4, 2, 1, 2, 3, 0, 5, 5, 4],
  [0, 2, 5, 1, 1, 2, 1, 3, 2, 4, 5, 4, 3, 0, 3, 5, 4],
  [4, 4, 3, 2, 3, 2, 5, 5, 0, 5, 0, 1, 4, 1, 1, 3, 2],
  [0, 5, 2, 2, 0, 4, 0, 3, 3, 1, 1, 3, 4, 1, 4, 5, 5],
  [3, 1, 4, 1, 0, 0, 4, 1, 3, 2, 4, 5, 2, 5, 5, 3, 0],
  [0, 2, 3, 5, 5, 1, 1, 5, 3, 0, 4, 2, 3, 1, 4, 4, 0],
  [5, 4, 1, 0, 3, 4, 2, 0, 5, 3, 4, 3, 2, 0, 2, 5, 1],
  [1, 0, 3, 3, 0, 2, 4, 0, 5, 2, 5, 3, 4, 1, 5, 4, 1],
  [4, 3, 0, 5, 2, 3, 4, 0, 4, 0, 2, 5, 1, 1, 3, 5, 2]
]

def grid17 := develop 3 2 base17

theorem grid17_certificate : valid 17 50 grid17 = true := by decide

#print axioms grid17_certificate

theorem grid17_slot_nodup : (grid17.flatMap (rowSlots 17)).Nodup := by
  have h := grid17_certificate
  simp only [valid, Bool.and_eq_true] at h
  exact (uniqueSlots_sound 0 _ h.2).1

#print axioms grid17_slot_nodup

/-- Width 17 and height 51: each of the 51 blocks for a fixed symbol
would contain two or three columns. Full pair coverage would imply
exactly 136 pair slots, impossible by parity. -/
theorem impossible_17_51_symbol (pairs triples : Nat)
    (h : pairs + triples = 51) (edges : pairs + 3*triples = 136) : False := by
  omega

#print axioms impossible_17_51_symbol

end BoxLayerAgent1
