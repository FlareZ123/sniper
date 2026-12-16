import Init

def masks : List Nat := [127,123,92,127,439,447,87,507,103,102,253,242,287,127,127]

def hasBit (n i : Nat) : Bool := n / (2 ^ i) % 2 == 1

def popcount9 (S : Nat) : Nat := ((List.range 9).filter (fun i => hasBit S i)).length

def intersects9 (A S : Nat) : Bool := (List.range 9).any (fun i => hasBit A i && hasBit S i)

def neighCount (S : Nat) : Nat := (masks.filter (fun A => intersects9 A S)).length

def contribution (S k : Nat) : Nat :=
  let s := popcount9 S
  let n := 15 - neighCount S
  if decide (s <= k) && decide (k - s <= n) then Nat.choose n (k - s) else 0

def coefficient (k : Nat) : Nat :=
  (List.range 512).foldl (fun acc S => acc + contribution S k) 0

def coefficients : List Nat := (List.range 16).map coefficient

def hallChecks : Bool :=
  (List.range 512).all (fun S =>
    if S == 0 then true else decide (3 <= neighCount S - popcount9 S))

def rowDegree (i : Nat) : Nat := (masks.filter (fun A => hasBit A i)).length

def columnDegrees : List Nat := masks.map popcount9

def edgeCount : Nat := columnDegrees.foldl (fun acc d => acc + d) 0

def quotientStep (qs : List Int) (k : Nat) : List Int :=
  let q2 := if k < 2 then 0 else qs.getD (k - 2) 0
  let q4 := if k < 4 then 0 else qs.getD (k - 4) 0
  qs ++ [Int.ofNat (coefficient k) - 3 * q2 - q4]

def quotientCoefficients : List Int := (List.range 16).foldl quotientStep []

theorem exact_independence_coefficients :
  coefficients = [1,24,183,713,1883,3787,5935,7269,6978,5252,3077,1378,456,105,15,1] := by
  decide

theorem strict_hall_slack_all_masks : hallChecks = true := by
  decide

theorem exact_row_degrees :
  (List.range 9).map rowDegree = [12,13,12,10,13,12,12,5,4] := by
  decide

theorem exact_column_degrees :
  columnDegrees = [7,6,4,7,7,8,5,8,5,4,7,5,6,7,7] := by
  decide

theorem exact_edge_count : edgeCount = 93 := by
  decide

theorem exact_quotient_coefficients :
  quotientCoefficients = [1,24,180,641,1342,1840,1729,1108,449,88,1,6,4,-1,2,-2] := by
  decide
