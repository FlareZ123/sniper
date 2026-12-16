import Std

namespace ExactTournament7

/-- Position in the zero-based upper-triangular edge enumeration of K7. -/
def edgeIndex (i j : Fin 7) : Nat :=
  let a := min i.val j.val
  let b := max i.val j.val
  a * (13-a) / 2 + (b-a-1)

/-- Integer adjacency entry for a graph encoded by its 21-edge bitmask. -/
def adj (mask : Nat) (i j : Fin 7) : Nat :=
  if i == j then 0 else if mask.testBit (edgeIndex i j) then 1 else 0

def B : Fin 7 → Fin 7 → Nat := adj 6820
def C : Fin 7 → Fin 7 → Nat := adj 238600

/-- Literal ordinary integer matrix product, seven summands. -/
def P (i j : Fin 7) : Nat :=
  B i 0 * C 0 j + B i 1 * C 1 j + B i 2 * C 2 j +
  B i 3 * C 3 j + B i 4 * C 4 j + B i 5 * C 5 j +
  B i 6 * C 6 j

theorem factors_simple : ∀ i j : Fin 7,
    B i j = B j i ∧ C i j = C j i ∧
    B i i = 0 ∧ C i i = 0 ∧
    B i j ≤ 1 ∧ C i j ≤ 1 := by
  decide

/-- This explicitly checks the full original tournament matrix definition. -/
theorem product_tournament : ∀ i j : Fin 7,
    (i = j → P i j = 0) ∧
    (i ≠ j → P i j + P j i = 1) := by
  decide

end ExactTournament7
