import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 3000000

namespace Splitter104

/-- Bit mask for the neighbors in row j; diagonal is ignored by filtering j outside S. -/
def splitters (rows : List Nat) (s : Nat) : List Nat :=
  (List.range rows.length).filter fun j =>
    let t := (rows[j]!) &&& s
    !(s.testBit j) && t != 0 && t != s

def pop (n s : Nat) : Nat := ((List.range n).filter (fun j => s.testBit j)).length

def properNontrivial (n s : Nat) : Bool := 2 <= pop n s && pop n s < n

def isPrime (rows : List Nat) : Bool :=
  (List.range (2 ^ rows.length)).all fun s =>
    !(properNontrivial rows.length s) || !(splitters rows s).isEmpty

/-- Set of sizes of proper nontrivial subsets, with at least two outsiders,
    which have exactly one external splitter. -/
def nearSizes (rows : List Nat) : List Nat :=
  (List.range rows.length).filter fun k =>
    2 <= k && k + 1 < rows.length &&
      (List.range (2 ^ rows.length)).any fun s =>
        pop rows.length s == k && (splitters rows s).length == 1

/-- Source's cycle family. -/
def cycleRows (n : Nat) : List Nat :=
  (List.range n).map fun i => (1 <<< ((i+n-1)%n)) ||| (1 <<< ((i+1)%n))

/-- Undirected cycle with chord 0--3. -/
def chordRows (n : Nat) : List Nat :=
  (cycleRows n).zipIdx |>.map fun (r,i) =>
    if i == 0 then r ||| 8 else if i == 3 then r ||| 1 else r

theorem chord6 : isPrime (chordRows 6) = true ∧ nearSizes (chordRows 6) = [2] := by decide

theorem chord7 : isPrime (chordRows 7) = true ∧ nearSizes (chordRows 7) = [2] := by decide

theorem chord8 : isPrime (chordRows 8) = true ∧ nearSizes (chordRows 8) = [2] := by decide

/-- A directed six-state witness with a near-module of size four and no others. -/
def directed6 : List Nat := [8,44,26,48,4,2]
theorem directed6_exact : isPrime directed6 = true ∧ nearSizes directed6 = [4] := by decide

/-- Three bits contain two equal bits, the pigeonhole step for the obstruction
    "a unique splitter of a triple forces a unique splitter of some pair." -/
theorem three_bits (a b c : Bool) : a = b ∨ a = c ∨ b = c := by
  cases a <;> cases b <;> cases c <;> decide

/-- Row-dependence identity for nI-J: if k rows have sum zero in the
    appropriate restricted columns, no nonzero coefficient survives when k<n.
    Here `s` represents the sum of coefficients. -/
theorem rank_scalar (n k s : Int) (h : k < n) (eq : n*s = k*s) : s = 0 := by
  have hz : (n-k)*s = 0 := by grind
  have hp : n-k ≠ 0 := by omega
  exact (Int.mul_eq_zero.mp hz).resolve_left hp

#print axioms chord6
#print axioms chord7
#print axioms chord8
#print axioms directed6_exact
#print axioms three_bits
#print axioms rank_scalar
end Splitter104
