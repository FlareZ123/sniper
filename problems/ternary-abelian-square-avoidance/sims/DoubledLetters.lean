import Std

namespace DoubledLetters

-- Exact equality of Parikh vectors on a ternary alphabet.
def parikhEq (u v : List Nat) : Bool :=
  (u.count 0 == v.count 0) && (u.count 1 == v.count 1) && (u.count 2 == v.count 2)

-- Check whether the prefix is neither 00 nor an abelian square of period >= 2.
def headGood (w : List Nat) : Bool :=
  !(w.take 2 == [0,0]) &&
  (List.range (w.length / 2 + 1)).all (fun k =>
    k < 2 || !(parikhEq (w.take k) ((w.drop k).take k)))

-- All letters ternary, no 00, no prohibited abelian square in any factor.
def Clean : List Nat → Prop
  | [] => True
  | a :: w => a ≤ 2 ∧ Clean w ∧ headGood (a :: w) = true

-- Exhaustive enumeration by prepending. All newly introduced factors start
-- at the new head; every other factor is already checked in the tail.
def words : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (words n).flatMap fun w =>
      ([0,1,2].map (fun a => a :: w)).filter headGood

theorem complete (w : List Nat) (h : Clean w) : w ∈ words w.length := by
  induction w with
  | nil => simp [words]
  | cons a w ih =>
    obtain ⟨ha, hw, hg⟩ := h
    have hmem : a ∈ ([0,1,2] : List Nat) := by
      have : a = 0 ∨ a = 1 ∨ a = 2 := by omega
      simpa using this
    simp only [List.length_cons, words, List.mem_flatMap, List.mem_filter, List.mem_map]
    exact ⟨w, ih hw, ⟨⟨a, hmem, rfl⟩, hg⟩⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem enumeration_empty : words 64 = [] := by native_decide

theorem no_clean_length_64 (w : List Nat) (h : Clean w) (len : w.length = 64) : False := by
  have hm := complete w h
  rw [len, enumeration_empty] at hm
  simp at hm

#print axioms complete
#print axioms enumeration_empty
#print axioms no_clean_length_64
end DoubledLetters
