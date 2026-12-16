import Lean

/-! Finite and integer cores for the weighted common-neighbor argument.
The graph summation, random-order independence and analytic estimates are
proved in the accompanying manuscript, not asserted as kernel theorems. -/

theorem highPairBudget (c g bad L T : Nat)
    (hc : c = g + bad) (hg : g ≤ L) (ht : 2*L ≤ T) (hh : T < c) :
    c ≤ 2*bad := by omega

theorem deletedPairBudget (c g bad L T : Nat)
    (hc : c = g + bad) (hg : g ≤ L) (hh : T < c) :
    T + 1 ≤ L + bad := by omega

-- A high pair is a nonedge after pruning. A single flag uv -> x
-- cannot represent a high local conflict at both u and v.
theorem oneFlagBudget (adjUX adjVX highUX highVX : Bool)
    (hUX : highUX = true → adjUX = false)
    (hVX : highVX = true → adjVX = false) :
    ¬ ((adjUX = true ∧ highVX = true) ∧
       (adjVX = true ∧ highUX = true)) := by
  intro h
  have hh := hVX h.1.2
  simp [hh] at h

theorem incidenceBudget (m flags loc J : Nat)
    (hf : flags = 2*m) (hl : loc ≤ flags) (hj : J = 2*loc) :
    2*m + J ≤ 6*m := by omega

theorem badOccurrencesBudget (m flags occurrences : Nat)
    (hf : flags = 2*m) (ho : occurrences ≤ 2*flags) :
    occurrences ≤ 4*m := by omega

theorem orderedBadBudget (m bad discarded : Nat)
    (hb : bad ≤ 4*m) (hd : discarded ≤ 2*bad) :
    discarded ≤ 8*m := by omega

-- Two distinct clones of any base vertex meet the cyclic image of
-- at least one of the two, ruling out projection collisions.
theorem cyclicPair : ∀ i j : Fin 3, i ≠ j → (i+1=j ∨ j+1=i) := by decide

theorem cyclicNoFixed : ∀ i : Fin 3, i+1 ≠ i := by decide

-- Enumerate the favorable assignments to the four distinct vertices
-- of one source-image pair. Endpoints share a color; images avoid it.
def goodColor (a b c d : Fin 3) : Bool :=
  a == b && !(c == a) && !(d == a)

def allColors : List (Fin 3 × Fin 3 × Fin 3 × Fin 3) :=
  (List.finRange 3).flatMap fun a =>
  (List.finRange 3).flatMap fun b =>
  (List.finRange 3).flatMap fun c =>
  (List.finRange 3).map fun d => (a,b,c,d)

theorem threeColorCount :
    allColors.length = 81 ∧
    (allColors.filter fun (a,b,c,d) => goodColor a b c d).length = 12 := by decide

#print axioms highPairBudget
#print axioms deletedPairBudget
#print axioms oneFlagBudget
#print axioms incidenceBudget
#print axioms badOccurrencesBudget
#print axioms orderedBadBudget
#print axioms cyclicPair
#print axioms cyclicNoFixed
#print axioms threeColorCount
