import Lean

namespace WiesnerFanoCore

/-- Fano incidence matrix used by the order-19 mixed block. -/
def incidence (i j : Fin 7) : Nat :=
  match i.val, j.val with
  | 0, 0 => 1 | 0, 1 => 1 | 0, 2 => 1
  | 1, 1 => 1 | 1, 3 => 1 | 1, 5 => 1
  | 2, 2 => 1 | 2, 3 => 1 | 2, 6 => 1
  | 3, 0 => 1 | 3, 3 => 1 | 3, 4 => 1
  | 4, 1 => 1 | 4, 4 => 1 | 4, 6 => 1
  | 5, 2 => 1 | 5, 4 => 1 | 5, 5 => 1
  | 6, 0 => 1 | 6, 5 => 1 | 6, 6 => 1
  | _, _ => 0

def rowSum (i : Fin 7) : Nat :=
  incidence i 0 + incidence i 1 + incidence i 2 + incidence i 3 +
  incidence i 4 + incidence i 5 + incidence i 6

def colSum (j : Fin 7) : Nat :=
  incidence 0 j + incidence 1 j + incidence 2 j + incidence 3 j +
  incidence 4 j + incidence 5 j + incidence 6 j

def rowIntersection (i j : Fin 7) : Nat :=
  incidence i 0 * incidence j 0 + incidence i 1 * incidence j 1 +
  incidence i 2 * incidence j 2 + incidence i 3 * incidence j 3 +
  incidence i 4 * incidence j 4 + incidence i 5 * incidence j 5 +
  incidence i 6 * incidence j 6

/-- The fixed mixed-block row: 8 on its matched point, 2 on the other
two points of its Fano line. -/
def mixed (i j : Fin 7) : Nat :=
  if i = j then 8 else if incidence i j = 1 then 2 else 0

def mixedRowSum (i : Fin 7) : Nat :=
  mixed i 0 + mixed i 1 + mixed i 2 + mixed i 3 +
  mixed i 4 + mixed i 5 + mixed i 6

def mixedColSum (j : Fin 7) : Nat :=
  mixed 0 j + mixed 1 j + mixed 2 j + mixed 3 j +
  mixed 4 j + mixed 5 j + mixed 6 j

def mixedRowOverlap (i j : Fin 7) : Nat :=
  min (mixed i 0) (mixed j 0) + min (mixed i 1) (mixed j 1) +
  min (mixed i 2) (mixed j 2) + min (mixed i 3) (mixed j 3) +
  min (mixed i 4) (mixed j 4) + min (mixed i 5) (mixed j 5) +
  min (mixed i 6) (mixed j 6)

theorem incidence_row_degree : ∀ i : Fin 7, rowSum i = 3 := by decide
theorem incidence_column_degree : ∀ j : Fin 7, colSum j = 3 := by decide
theorem incidence_pairwise_intersection :
    ∀ i j : Fin 7, i ≠ j → rowIntersection i j = 1 := by decide
theorem mixed_row_total : ∀ i : Fin 7, mixedRowSum i = 12 := by decide
theorem mixed_column_total : ∀ j : Fin 7, mixedColSum j = 12 := by decide
theorem mixed_pairwise_overlap :
    ∀ i j : Fin 7, i ≠ j → mixedRowOverlap i j = 2 := by decide

/-- Exact multiplicities of rows with 0, 1, 2, and 3 star incidences
forced by the threshold profile (8,4,1). -/
theorem star_profile_counts (n0 n1 n2 n3 : Nat)
    (htotal : n0 + n1 + n2 + n3 = 12)
    (hp : n1 + n2 + n3 = 8)
    (hq : n2 + n3 = 4)
    (hr : n3 = 1) :
    n0 = 4 ∧ n1 = 4 ∧ n2 = 3 ∧ n3 = 1 := by
  omega

theorem star_profile_total (n1 n2 n3 : Nat)
    (h1 : n1 = 4) (h2 : n2 = 3) (h3 : n3 = 1) :
    n1 + 2 * n2 + 3 * n3 = 13 := by
  omega

/-- One star incidence in a symmetric AA block must be a diagonal loop:
an off-diagonal cell contributes to two row sums. -/
theorem unique_AA_star_is_diagonal (diagonal offDiagonal : Nat)
    (h : diagonal + 2 * offDiagonal = 1) :
    diagonal = 1 ∧ offDiagonal = 0 := by
  omega

/-- If L₁,L₂ are the two light star-sets (each of size 2), and r is
the unique AA star-loop row, the four rows receiving at least two stars
are L₁ ∪ L₂ ∪ {r}. If t=|L₁∩L₂| and δ records whether r is outside
L₁∪L₂, then 4 = 4-t+δ. -/
theorem light_set_loop_arithmetic (intersection outside : Nat)
    (hint : intersection ≤ 2) (hout : outside ≤ 1)
    (hsupport : 4 = 4 - intersection + outside) :
    (intersection = 0 ∧ outside = 0) ∨
    (intersection = 1 ∧ outside = 1) := by
  omega

end WiesnerFanoCore
