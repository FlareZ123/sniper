import Std

/-!
Agent 43: a load-shifting gadget replacing one edge, without triple
replication of every main vertex.

There are three new rows, each with unsigned potential R.  Their complete
3-by-3 internal block has two columns with potential S and one with T.
The old row U, of potential u, meets the first two new columns; the old
column V, of potential v, meets all three new rows.  The old edge U--V
is deleted.  All five new potential types and every actual edge are
explicitly certified below.
-/

namespace SingleEdgeGadget43

def rowPotential (u v : Rat) : Rat := (1 : Rat) / 9 + u / 3 - 2 * v / 3
def firstColumnPotential (u v : Rat) : Rat := (1 : Rat) / 6 - u / 2 + v / 2
def lastColumnPotential (u v : Rat) : Rat := (2 : Rat) / 9 - u / 3 + 2 * v / 3

/-- Three new-row margins and the two types of new-column margins. -/
theorem margins (u v : Rat) :
    4 * rowPotential u v + 2 * firstColumnPotential u v +
        lastColumnPotential u v + v = 1 ∧
    4 * firstColumnPotential u v + 3 * rowPotential u v + u = 1 ∧
    3 * lastColumnPotential u v + 3 * rowPotential u v = 1 := by
  dsimp [rowPotential, firstColumnPotential, lastColumnPotential]
  grind

/-- Each old endpoint receives its old edge load plus precisely 1/3. -/
theorem endpointLoads (u v : Rat) :
    2 * (u + firstColumnPotential u v) = u + v + (1 : Rat) / 3 ∧
    3 * (rowPotential u v + v) = u + v + (1 : Rat) / 3 := by
  dsimp [rowPotential, firstColumnPotential]
  grind

/-- These are all four classes of actual entries in the gadget. -/
theorem edgeValues (u v : Rat) :
    rowPotential u v + firstColumnPotential u v = (5 : Rat) / 18 - (u + v) / 6 ∧
    rowPotential u v + lastColumnPotential u v = (1 : Rat) / 3 ∧
    u + firstColumnPotential u v = (1 : Rat) / 6 + (u + v) / 2 ∧
    rowPotential u v + v = (1 : Rat) / 9 + (u + v) / 3 := by
  dsimp [rowPotential, firstColumnPotential, lastColumnPotential]
  grind

/-- Positive potentials certify the additive extension at zero entries as well. -/
theorem potentialsPositive (u v : Rat)
    (hu : 0 < u) (hv : 0 < v)
    (hu' : u ≤ (1 : Rat) / 7) (hv' : v ≤ (1 : Rat) / 7) :
    0 < rowPotential u v ∧ 0 < firstColumnPotential u v ∧
      0 < lastColumnPotential u v := by
  dsimp [rowPotential, firstColumnPotential, lastColumnPotential]
  grind

theorem edgesPositive (u v : Rat)
    (hu : 0 < u) (hv : 0 < v)
    (hu' : u ≤ (1 : Rat) / 7) (hv' : v ≤ (1 : Rat) / 7) :
    0 < rowPotential u v + firstColumnPotential u v ∧
    0 < rowPotential u v + lastColumnPotential u v ∧
    0 < u + firstColumnPotential u v ∧
    0 < rowPotential u v + v := by
  dsimp [rowPotential, firstColumnPotential, lastColumnPotential]
  grind

/-- Full literal certificate, containing neither a finite sample nor assumed margins. -/
theorem certificate (u v : Rat)
    (hu : 0 < u) (hv : 0 < v)
    (hu' : u ≤ (1 : Rat) / 7) (hv' : v ≤ (1 : Rat) / 7) :
    (0 < rowPotential u v ∧ 0 < firstColumnPotential u v ∧
      0 < lastColumnPotential u v) ∧
    (0 < rowPotential u v + firstColumnPotential u v ∧
      0 < rowPotential u v + lastColumnPotential u v ∧
      0 < u + firstColumnPotential u v ∧ 0 < rowPotential u v + v) ∧
    (4 * rowPotential u v + 2 * firstColumnPotential u v +
        lastColumnPotential u v + v = 1 ∧
      4 * firstColumnPotential u v + 3 * rowPotential u v + u = 1 ∧
      3 * lastColumnPotential u v + 3 * rowPotential u v = 1) ∧
    (2 * (u + firstColumnPotential u v) = u + v + (1 : Rat) / 3 ∧
      3 * (rowPotential u v + v) = u + v + (1 : Rat) / 3) := by
  exact ⟨potentialsPositive u v hu hv hu' hv',
    edgesPositive u v hu hv hu' hv', margins u v, endpointLoads u v⟩

#print axioms margins
#print axioms endpointLoads
#print axioms edgeValues
#print axioms potentialsPositive
#print axioms edgesPositive
#print axioms certificate

end SingleEdgeGadget43
