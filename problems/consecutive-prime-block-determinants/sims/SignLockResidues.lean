import Std

def chi2 (n : Nat) : Nat :=
  if n % 8 = 1 || n % 8 = 7 then 1
  else if n % 8 = 3 || n % 8 = 5 then 2
  else 0

def compatible (t e k : Nat) : Bool :=
  let p8 := (1 + 2 * e * k) % 8
  let q8 := (1 + 2 * e * (k + 1)) % 8
  let expectedP := if t = 0 then 1 else if k % 2 = 0 then 1 else 2
  let expectedQ := if t = 0 then (if (k + 1) % 2 = 1 then 2 else 1) else 1
  decide (chi2 p8 = expectedP && chi2 q8 = expectedQ)

def allCases : List (Nat × Nat × Nat) :=
  [(0,1,0),(0,1,1),(0,1,2),(0,1,3),
   (0,3,0),(0,3,1),(0,3,2),(0,3,3),
   (1,1,0),(1,1,1),(1,1,2),(1,1,3),
   (1,3,0),(1,3,1),(1,3,2),(1,3,3)]

def survivors : List (Nat × Nat × Nat) :=
  allCases.filter (fun c => compatible c.1 c.2.1 c.2.2)

def expectedSurvivors : List (Nat × Nat × Nat) :=
  [(0,1,0),(0,1,3),(1,3,0),(1,3,3)]

theorem sign_lock_residue_table : survivors = expectedSurvivors := by
  decide

def orderIsOdd (t k : Nat) : Bool :=
  decide ((t = 0 && k = 0) || (t = 1 && k = 3))

def powerDepth (t k s : Nat) : Nat :=
  if orderIsOdd t k then s + 1 else s

def powerCheck (t e k s : Nat) : Bool :=
  let n := 2 * e * (2 ^ s)
  let d := if orderIsOdd t k then e else 2 * e
  let r := powerDepth t k s
  decide (n % (2 ^ r) = 0 && (n / (2 ^ r)) % d = 0)

def octicCheck (t e k s : Nat) : Bool :=
  if s >= 3 then
    decide (powerDepth t k s >= 3 && ((2 * e * (2 ^ s)) / 8) % 2 = 0)
  else true

def powerCases : List (Nat × Nat × Nat × Nat) :=
  [(0,1,0,2),(0,1,0,3),(0,1,0,4),(0,1,0,5),(0,1,0,6),
   (0,1,3,2),(0,1,3,3),(0,1,3,4),(0,1,3,5),(0,1,3,6),
   (1,3,0,2),(1,3,0,3),(1,3,0,4),(1,3,0,5),(1,3,0,6),
   (1,3,3,2),(1,3,3,3),(1,3,3,4),(1,3,3,5),(1,3,3,6)]

def allPowerChecks : Bool :=
  powerCases.all (fun c => powerCheck c.1 c.2.1 c.2.2.1 c.2.2.2 && octicCheck c.1 c.2.1 c.2.2.1 c.2.2.2)

theorem power_map_divisibility_checks : allPowerChecks = true := by
  decide
