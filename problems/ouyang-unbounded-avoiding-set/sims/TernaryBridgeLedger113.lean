import Std

namespace TernaryBridgeLedger113

/-- A cyclic segment consists of a (possibly empty) concatenation of dirty
anchor gaps followed by one clean anchor gap. `extra` is the number of holes
in the dirty gaps minus their number. It is nonnegative. -/
structure Segment where
  clean : Nat
  dirty : Nat
  extra : Nat
  deriving Repr

def length (s : Segment) : Nat := s.clean + s.dirty

def bridgeCost (Q : Nat) (s : Segment) : Nat := s.dirty + Q * s.extra

def defect (Q : Nat) (s : Segment) : Nat := s.clean - Q + bridgeCost Q s

def totalLength (xs : List Segment) : Nat := (xs.map length).sum

def extraHoles (xs : List Segment) : Nat := (xs.map Segment.extra).sum

def totalDefect (Q : Nat) (xs : List Segment) : Nat := (xs.map (defect Q)).sum

/-- Exact defect ledger, with no truncation of the possibly negative surplus.
In the cyclic word the surplus is `xs.length - extraHoles xs` as an integer. -/
theorem ledger (Q : Nat) (xs : List Segment)
    (hc : ∀ s ∈ xs, Q ≤ s.clean) :
    totalLength xs + Q * extraHoles xs = Q * xs.length + totalDefect Q xs := by
  induction xs with
  | nil => simp [totalLength, extraHoles, totalDefect]
  | cons s xs ih =>
    have hs := hc s (by simp)
    have ht := ih (fun x hx => hc x (by simp [hx]))
    simp only [totalLength, extraHoles, totalDefect, List.map_cons, List.sum_cons,
      List.length_cons] at ht ⊢
    rw [Nat.mul_add, Nat.mul_succ]
    simp only [length, defect, bridgeCost] at ht ⊢
    omega

/-- Every individual bridge cost is paid for in the total nonnegative defect. -/
theorem bridge_cost_le (Q : Nat) (xs : List Segment) (s : Segment) (hs : s ∈ xs) :
    bridgeCost Q s ≤ totalDefect Q xs := by
  induction xs with
  | nil => simp at hs
  | cons a xs ih =>
    simp only [List.mem_cons] at hs
    simp only [totalDefect, List.map_cons, List.sum_cons]
    rcases hs with h | h
    · subst a
      unfold defect
      omega
    · have h' := ih h
      unfold totalDefect at h'
      omega

/-- If all clean gaps and all bridges have phase zero, the entire period does. -/
theorem phase_zero (xs : List Segment)
    (hc : ∀ s ∈ xs, s.clean % 3 = 0)
    (hd : ∀ s ∈ xs, s.dirty % 3 = 0) : totalLength xs % 3 = 0 := by
  induction xs with
  | nil => rfl
  | cons s xs ih =>
    have h₁ := hc s (by simp)
    have h₂ := hd s (by simp)
    have h₃ := ih (fun x hx => hc x (by simp [hx])) (fun x hx => hd x (by simp [hx]))
    simp only [totalLength, List.map_cons, List.sum_cons] at h₃ ⊢
    simp only [length] at h₃ ⊢
    omega

/-- A nonzero-phase period of defect at most C necessarily contains a nonzero
phase bridge of cost at most C. This is the precise arithmetic reduction used
by the exact finite-state enumeration. -/
theorem extract_bridge (Q C : Nat) (xs : List Segment)
    (hc : ∀ s ∈ xs, s.clean % 3 = 0)
    (hp : totalLength xs % 3 ≠ 0)
    (hcap : totalDefect Q xs ≤ C) :
    ∃ s ∈ xs, s.dirty % 3 ≠ 0 ∧ bridgeCost Q s ≤ C := by
  classical
  by_cases hn : ∃ s ∈ xs, s.dirty % 3 ≠ 0 ∧ bridgeCost Q s ≤ C
  · exact hn
  · have hd : ∀ s ∈ xs, s.dirty % 3 = 0 := by
      intro s hs
      by_cases h : s.dirty % 3 = 0
      · exact h
      · exact False.elim (hn ⟨s, hs, h, Nat.le_trans (bridge_cost_le Q xs s hs) hcap⟩)
    exact False.elim (hp (phase_zero xs hc hd))

/-- Concrete conditional exclusion at q=323 for Q=81. The only remaining
premise is the finite enumeration result: each nonzero-phase bridge in the
actual segment list has cost >242. The clean lengths are multiples of 3 and
at least 81, by clean-gap rigidity. -/
theorem exclude323 (xs : List Segment)
    (hc : ∀ s ∈ xs, 81 ≤ s.clean ∧ s.clean % 3 = 0)
    (hperiod : totalLength xs = 323)
    (hpositive : extraHoles xs < xs.length)
    (hbridge : ∀ s ∈ xs, s.dirty % 3 ≠ 0 → 242 < bridgeCost 81 s) : False := by
  have h := ledger 81 xs (fun s hs => (hc s hs).1)
  have cap : totalDefect 81 xs ≤ 242 := by omega
  have hp : totalLength xs % 3 ≠ 0 := by rw [hperiod]; decide
  obtain ⟨s, hs, hn, hb⟩ := extract_bridge 81 242 xs (fun s hs => (hc s hs).2) hp cap
  exact Nat.not_lt_of_ge hb (hbridge s hs hn)

#print axioms ledger
#print axioms extract_bridge
#print axioms exclude323

end TernaryBridgeLedger113
