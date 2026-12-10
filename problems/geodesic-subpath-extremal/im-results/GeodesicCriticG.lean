import Std

namespace GeodesicCriticG

set_option warningAsError true
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

/-- F[m] is the maximum prefix value over all positive compositions of m.
The recurrence follows by choosing the first part a and an optimal tail. -/
def fTable : Array Nat := Id.run do
  let mut F : Array Nat := #[1]
  for m0 in List.range 148 do
    let m := m0 + 1
    let mut best := 0
    for a0 in List.range m do
      let a := a0 + 1
      best := max best (1 + a * F[m-a]!)
    F := F.push best
  return F

/-- The simplified recurrence used by the Critic certificate: it only considers
a nonoptimal composition whose first part differs from the maximizing first part. -/
def gSimpleTable : Array Nat := Id.run do
  let F := fTable
  let mut G : Array Nat := #[0]
  for m0 in List.range 148 do
    let m := m0 + 1
    let fm := F[m]!
    let mut best := 0
    for a0 in List.range m do
      let a := a0 + 1
      let x := 1 + a * F[m-a]!
      if x < fm then best := max best x
    G := G.push best
  return G

/-- Exact second-distinct-value recurrence. A composition beginning with a
has either an optimal tail (the first candidate) or a nonoptimal tail whose
value is at most G[m-a] (the second candidate). -/
def gExactTable : Array Nat := Id.run do
  let F := fTable
  let mut G : Array Nat := #[0]
  for m0 in List.range 148 do
    let m := m0 + 1
    let fm := F[m]!
    let mut best := 0
    for a0 in List.range m do
      let a := a0 + 1
      let x := 1 + a * F[m-a]!
      if x < fm then best := max best x
      let tailG := G[m-a]!
      if tailG > 0 then best := max best (1 + a * tailG)
    G := G.push best
  return G

/-- The certificate's simplified G table agrees exactly with the full
second-best recurrence at every mass used in the 115..148 proof. -/
def tablesAgree : Bool :=
  (List.range 149).all (fun m => gSimpleTable[m]! == gExactTable[m]!)

theorem g_tables_agree : tablesAgree = true := by decide

theorem f_table_length : fTable.size = 149 := by decide
theorem g_table_length : gSimpleTable.size = 149 := by decide

#print axioms g_tables_agree

end GeodesicCriticG
