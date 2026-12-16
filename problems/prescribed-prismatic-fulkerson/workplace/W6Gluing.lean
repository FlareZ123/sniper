import Std

namespace W6Gluing

/-- The parity of a sum of odd terms is the parity of the number of terms. -/
theorem sum_mod_two_eq_length_mod_two (xs : List Nat)
    (h : forall x, x ∈ xs -> x % 2 = 1) :
    xs.sum % 2 = xs.length % 2 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
      have ha : a % 2 = 1 := h a (by simp)
      have htail : forall x, x ∈ xs -> x % 2 = 1 := by
        intro x hx
        exact h x (by simp [hx])
      simp [List.sum_cons, List.length_cons, Nat.add_mod, ha, ih htail, Nat.add_comm]

/-- An odd number of odd gaps has odd total length. -/
theorem odd_sum_of_odd_length (xs : List Nat)
    (hLen : xs.length % 2 = 1)
    (hOdd : forall x, x ∈ xs -> x % 2 = 1) :
    xs.sum % 2 = 1 := by
  rw [sum_mod_two_eq_length_mod_two xs hOdd]
  exact hLen

/-- Inserting an even number of labels between two consecutive labels
makes their new cyclic distance odd. -/
theorem even_block_gives_odd_gap (k : Nat) (h : k % 2 = 0) :
    (k + 1) % 2 = 1 := by
  calc
    (k + 1) % 2 = (k % 2 + 1 % 2) % 2 := Nat.add_mod k 1 2
    _ = (0 + 1) % 2 := by rw [h]
    _ = 1 := by decide

/-- Adding the preceding W-pairs and even C-blocks does not change
the parity of a compressed C17 position. -/
theorem sum_mod_two_eq_zero_of_even (xs : List Nat)
    (h : forall x, x ∈ xs -> x % 2 = 0) :
    xs.sum % 2 = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
      have ha : a % 2 = 0 := h a (by simp)
      have htail : forall x, x ∈ xs -> x % 2 = 0 := by
        intro x hx
        exact h x (by simp [hx])
      simp [List.sum_cons, List.length_cons, Nat.add_mod, ha, ih htail]

def fullPosition (compressed block : Nat) (previousBlocks : List Nat) : Nat :=
  compressed + 2 * (block + 1) + previousBlocks.sum

theorem full_position_preserves_parity (compressed block : Nat)
    (previousBlocks : List Nat)
    (hEven : forall x, x ∈ previousBlocks -> x % 2 = 0) :
    fullPosition compressed block previousBlocks % 2 = compressed % 2 := by
  simp [fullPosition, Nat.add_mod,
    sum_mod_two_eq_zero_of_even previousBlocks hEven]

/-- Last element of a nonempty parity sequence. -/
def lastValue : List Nat -> Nat
  | [] => 0
  | [x] => x
  | _ :: xs => lastValue xs

/-- Consecutive selected positions have alternating parities, with
the first and last equal. This is exactly the odd-gap condition in
an odd cycle, including the wraparound gap. -/
def alternatingFrom (previous : Nat) : List Nat -> Bool
  | [] => true
  | x :: xs => (x != previous) && alternatingFrom x xs

def oddAlternating (bits : List Nat) : Bool :=
  match bits with
  | [] => false
  | first :: rest =>
      bits.length % 2 == 1 &&
      lastValue bits == first &&
      alternatingFrom first rest

/-- Position parities of selected W labels in their induced order.
For p=q=3, W-position parities alternate 0,1,0,1,0,1. -/
def paritySequence (order selected : List Nat) : List Nat :=
  (order.zipIdx).filterMap fun p =>
    if selected.contains p.1 then some (p.2 % 2) else none

def oddGapBoundary (order selected : List Nat) : Bool :=
  oddAlternating (paritySequence order selected)

/-- All three-element subsets of the six W labels. -/
def triples6 : List (List Nat) :=
  (List.range 6).flatMap fun a =>
    (List.range 6).flatMap fun b =>
      (List.range 6).filterMap fun c =>
        if a < b && b < c then some [a, b, c] else none

def hasCommonTriple (red blue : List Nat) : Bool :=
  triples6.any fun s => oddGapBoundary red s && oddGapBoundary blue s

/-- Both exceptional W6 boundaries have no common odd-gap triple
under their full-23-cycle parity signatures. -/
example :
    hasCommonTriple [0, 1, 2, 3, 4, 5] [0, 3, 1, 4, 2, 5] = false := by
  decide

example :
    hasCommonTriple [0, 1, 2, 3, 4, 5] [0, 2, 4, 1, 3, 5] = false := by
  decide

end W6Gluing
