import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1000

namespace WeightedTuran90

/-- The selected-seed extensions and repair edges. Lists are interpreted
as increasing lists of distinct vertices; the lemma in fact holds for all lists. -/
def edge (seed : List Nat → Prop) (t : Nat) (e : List Nat) : Prop :=
  seed (e.take t) ∨ ¬ ∃ z, z.Sublist e ∧ z.length = t ∧ seed z

theorem coverage (seed : List Nat → Prop) (r R t : Nat)
    (hr : t + R = r) (x : List Nat) (hx : x.length = r + R) :
    ∃ e, e.Sublist x ∧ e.length = r ∧ edge seed t e := by
  have htake : (x.take r).length = r := by simp; omega
  have hdrop : (x.drop r).length = R := by simp; omega
  by_cases h : ∃ z, z.Sublist (x.take r) ∧ z.length = t ∧ seed z
  · obtain ⟨z, hz, hzt, hs⟩ := h
    refine ⟨z ++ x.drop r, ?_, ?_, Or.inl ?_⟩
    · have hsub := hz.append (List.Sublist.refl (x.drop r))
      simpa using hsub
    · simp [hzt, hdrop, hr]
    · simpa [List.take_append, hzt] using hs
  · exact ⟨x.take r, List.take_sublist r x, htake, Or.inr h⟩

/-- Exact factorial product formula for the binomial coefficient. -/
def chooseN (n k : Nat) : Nat :=
  if k > n then 0 else
    ((List.range k).foldl (fun x i => x * (n-i)) 1) /
      ((List.range k).foldl (fun x i => x * (i+1)) 1)

def term (j : Nat) : Nat :=
  let c := chooseN j 25
  let p := if j ≥ 25 then 125 else 204
  chooseN 737 j * chooseN 48 (27-j) *
    (p * 10000^350 + 9875^c * 9796^(351-c))

def numerator : Nat := ((List.range 28).map term).foldl Nat.add 0

theorem witness : 1000 * numerator < 999 * chooseN 677 27 * 10000^351 := by decide

#print axioms coverage
#print axioms witness
end WeightedTuran90
