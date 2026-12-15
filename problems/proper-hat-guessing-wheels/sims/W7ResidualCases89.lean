import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def N : Nat := 7

def bit (x i : Nat) : Bool := (x / 2^i) % 2 == 1
def weight (x : Nat) : Nat := (List.range N).filter (fun i => bit x i) |>.length
def independent (x : Nat) : Bool :=
  !(List.range N).any (fun i => bit x i && bit x ((i+1)%N))
def run3 (x : Nat) : Bool :=
  (List.range N).any (fun i => bit x i && bit x ((i+1)%N) && bit x ((i+2)%N))
def adjacent (x : Nat) : Bool := weight x == 2 && !independent x
def following (x : Nat) : Nat :=
  (((List.range N).find? (fun i => bit x ((i+N-1)%N) && bit x ((i+N-2)%N) && !bit x i)).getD N)
def avoid (p q j : Nat) : Bool :=
  !bit p j &&
    (independent (Nat.lor p q) ||
      (adjacent (Nat.lor p q) && following (Nat.lor p q) == j &&
        !(bit p ((j+N-2)%N) && bit q ((j+N-2)%N))))
def forbiddenCheck (a b c : Nat) : Bool :=
  (independent (Nat.lor a b) && independent (Nat.lor a c) && !run3 (Nat.lor b c)) ||
  (adjacent (Nat.lor b c) && avoid b a (following (Nat.lor b c)) &&
    avoid c a (following (Nat.lor b c))) ||
  (independent (Nat.lor b c) &&
    (List.range N).any (fun j =>
      !bit (Nat.lor b c) j && avoid b a j && avoid c a j))
def forbidden (p q r : Nat) : Bool :=
  forbiddenCheck p q r || forbiddenCheck q p r || forbiddenCheck r p q
def rot (x r : Nat) : Nat := ((x * 2^r) + x / 2^(N-r)) % 128
def maskLt (a b : Nat) : Bool :=
  decide (weight a < weight b) || (weight a == weight b && decide (a < b))
def maskLe (a b : Nat) : Bool := !maskLt b a
def sort3 (a b c : Nat) : Nat × Nat × Nat :=
  if maskLe a b then
    if maskLe b c then (a,b,c)
    else if maskLe a c then (a,c,b) else (c,a,b)
  else
    if maskLe a c then (b,a,c)
    else if maskLe b c then (b,c,a) else (c,b,a)
def code3 (t : Nat × Nat × Nat) : Nat :=
  let (a,b,c) := t
  a * 128 * 128 + b * 128 + c
def minList (xs : List Nat) : Nat := xs.foldl Nat.min 1000000000
def canonCode (a b c : Nat) : Nat :=
  minList ((List.range N).map (fun r =>
    code3 (sort3 (rot a r) (rot b r) (rot c r))))
def masks (k : Nat) : List Nat := (List.range 128).filter (fun x => weight x == k)
def patternCodes (k1 k2 k3 : Nat) : List Nat :=
  (((masks k1).flatMap (fun a =>
    (masks k2).flatMap (fun b =>
      (masks k3).map (fun c => canonCode a b c)))).eraseDups)
def decodeA (c : Nat) : Nat := c / (128*128)
def decodeB (c : Nat) : Nat := (c / 128) % 128
def decodeC (c : Nat) : Nat := c % 128
def residual (k1 k2 k3 : Nat) : List Nat :=
  (patternCodes k1 k2 k3).filter (fun c => !forbidden (decodeA c) (decodeB c) (decodeC c))
def residual022 : List Nat := residual 0 2 2
def residual112 : List Nat := residual 1 1 2
def residualAll : List Nat := residual022 ++ residual112
def hardCases : List Nat := [
  code3 (0,3,6), code3 (0,3,12), code3 (0,3,24),
  code3 (1,2,6), code3 (1,2,12), code3 (1,2,24),
  code3 (1,2,48), code3 (1,2,65), code3 (1,2,68), code3 (1,2,96)
]
theorem pattern022_count : (patternCodes 0 2 2).length = 33 := by decide
theorem pattern112_count : (patternCodes 1 1 2).length = 84 := by decide
theorem residual022_count : residual022.length = 20 := by decide
theorem residual112_count : residual112.length = 56 := by decide
theorem hard_cases_distinct : hardCases.eraseDups.length = 10 := by decide
theorem hard_cases_in_residual : hardCases.all (fun c => residualAll.contains c) = true := by decide
