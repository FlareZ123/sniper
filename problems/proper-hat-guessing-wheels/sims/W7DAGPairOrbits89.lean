import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def pairs : List (Nat × Nat) := (List.range 8).flatMap (fun h =>
  ((List.range 8).filter (fun k => h < k)).map (fun k => (h,k)))
def goodIds : List Nat := (List.range 28).filter (fun i =>
  let (h,k) := pairs[i]!
  Nat.xor h k != 4)
def trId (i t : Nat) : Nat :=
  let (h,k) := pairs[i]!
  let a := Nat.xor h t
  let b := Nat.xor k t
  (pairs.idxOf (min a b,max a b))
def canon (i j : Nat) : Nat := ((List.range 8).map (fun t =>
  2^(trId i t) + 2^(trId j t))).foldl min (2^28)
def masks : List Nat := ((goodIds.flatMap (fun i =>
  ((goodIds.filter (fun j => i < j)).map (fun j => canon i j)))).eraseDups)
def hard : List Nat := [8193,4194305,4202496]
def expected : List Nat := [3,5,6,17,18,20,33,34,36,48,65,66,68,80,96,132,144,160,192,258,272,288,320,528,544,576,2112,4128,8193,8208,8224,8256,16416,16448,20480,32832,34816,131088,131584,4194305,4194306,4194308,4202496,8388610,8388612,8388864,16777220,16777344]
theorem pair_count : pairs.length = 28 := by decide
theorem good_count : goodIds.length = 24 := by decide
theorem orbit_count : masks.length = 48 := by decide
theorem all_expected : masks.all (fun m => expected.contains m) = true := by decide
theorem expected_distinct : expected.eraseDups.length = 48 := by decide
theorem hard_members : hard.all (fun m => masks.contains m) = true := by decide
