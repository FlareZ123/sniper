import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def cells : List Nat := 0 :: (List.range 14).map (fun i => i + 17)
def r (i : Nat) : Nat := (cells.filter fun x => cells.contains ((x + 48 - i % 48) % 48)).length
def tab : List Nat := (List.range 48).map r

def frozen : List Nat := [15,13,12,11,10,9,8,7,6,5,4,3,2,1,0,0,0,1,2,2,2,2,2,2,2,2,2,2,2,2,2,1,0,0,0,1,2,3,4,5,6,7,8,9,10,11,12,13]

def defectCount (T : List Nat) (k : Nat) : Nat :=
  (List.range 48).foldl (fun u d => u + T[d]! * T[(2*d+k)%48]!) 0

def weighted (T : List Nat) : Nat :=
  10 * defectCount T 0 + 6 * (defectCount T 1 + defectCount T 47) +
  defectCount T 2 + defectCount T 46

theorem table_exact : tab = frozen := by decide

theorem exact_defects :
  (defectCount tab 0, defectCount tab 1, defectCount tab 2,
   defectCount tab 47, defectCount tab 46) = (1435,1410,1417,1410,1417) := by
  rw [table_exact]
  decide

theorem weighted_limit : weighted tab = 24 * 1421 := by
  rw [table_exact]
  decide

theorem strict_gap : 12 * 1421 - 5 * 15^3 = 177 := by decide
theorem density_strict : 3 * cells.length < 48 := by decide
#print axioms table_exact
#print axioms exact_defects
#print axioms weighted_limit
#print axioms strict_gap
#print axioms density_strict
