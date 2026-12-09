import Std

namespace PaletteReservoir79

-- A histogram records the number of row sums in each residue class.
abbrev Hist := Nat × Nat × Nat × Nat

def profiles (n : Nat) : List Hist :=
  (List.range (n+1)).flatMap fun a =>
    (List.range (n-a+1)).flatMap fun b =>
      (List.range (n-a-b+1)).map fun c => (a,b,c,n-a-b-c)

def mass : Hist → Nat
  | (a,b,c,d) => a+b+c+d

def res : Hist → Nat
  | (_,b,c,d) => (b+2*c+3*d)%4

def choices (h : Hist) (s : Nat) : List Hist :=
  let (a,b,c,d) := h
  (List.range (a+1)).flatMap fun i =>
    (List.range (b+1)).flatMap fun j =>
      (List.range (c+1)).flatMap fun k =>
        ((List.range (d+1)).filter fun l => (i+j+k+l)%4 == s).map fun l =>
          (a-i+l,b-j+i,c-k+j,d-l+k)

def step (states : List Hist) (s : Nat) : List Hist :=
  (states.flatMap (fun h => choices h s)).eraseDups

def word : Hist → List Nat
  | (a,b,c,d) => List.replicate a 0 ++ List.replicate b 1 ++ List.replicate c 2 ++ List.replicate d 3

def reach (m : Nat) (cs : List Nat) : List Hist := cs.foldl step [(m,0,0,0)]

def factorCheck (m n : Nat) : Bool :=
  (profiles n).all fun c =>
    let R := reach m (word c)
    (profiles m).all fun h => res h != res c || R.contains h

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem factor56 : factorCheck 5 6 = true := by decide

-- Distinguished row with modulus four; all other rows have modulus two.
abbrev State := Nat × Nat

def halfChoices (k : Nat) (h : State) (s : Nat) : List State :=
  let (r,w) := h
  (List.range 2).flatMap fun b =>
    (List.range (k-w+1)).flatMap fun i =>
      ((List.range (w+1)).filter fun j => (b+i+j)%4 == s).map fun j =>
        ((r+b)%4,w+i-j)

def halfStep (k : Nat) (states : List State) (s : Nat) : List State :=
  (states.flatMap (fun h => halfChoices k h s)).eraseDups

def halfReach (k : Nat) (cs : List Nat) : List State :=
  cs.foldl (halfStep k) [(0,0)]

def halfCheck (k n : Nat) : Bool :=
  (profiles n).all fun c =>
    let R := halfReach k (word c)
    (List.range 4).all fun r =>
      (List.range (k+1)).all fun w =>
        (r+w)%2 != res c %2 || R.contains (r,w)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem half54 : halfCheck 4 4 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem half63 : halfCheck 5 3 = true := by decide

-- Four-row fixed-sector: only the two displayed column profiles fail.
def fourFixed5 : Bool :=
  (profiles 5).all fun c =>
    let (a,b,d,e) := c
    let R := halfReach 3 (word c)
    let ok := (List.range 4).all fun r =>
      (List.range 4).all fun w =>
        (r+w)%2 != res c %2 || R.contains (r,w)
    ok == !(a == 5 || (a == 4 && b == 0 && d == 1 && e == 0))

theorem four_fixed5 : fourFixed5 = true := by decide

-- Sector 0 prescribes a distinguished row sum p (0 or 1). Sector 1
-- shifts that row's sum and every column residue by two modulo four.
def shifted : Hist → Hist
  | (a,b,c,d) => (c,d,a,b)

def twoCheck (k n : Nat) (allowException : Bool) : Bool :=
  (profiles n).all fun c =>
    let R := halfReach k (word c)
    let S := halfReach k (word (shifted c))
    (List.range 2).all fun p =>
      (List.range (k+1)).all fun w =>
        (p+w)%2 != res c %2 ||
          ((R.contains (p,w) || S.contains (p+2,w)) ==
            !(allowException && c == (0,0,0,4) && p == 1 && w == 3))

theorem four_two3 : twoCheck 3 3 false = true := by decide
theorem four_two4 : twoCheck 3 4 true = true := by decide

-- Four exact twins have row parities (p,1-p,1-p,1-p).
def fourTwin2 : Bool :=
  (profiles 2).all fun c =>
    let R := halfReach 3 (word c)
    let S := halfReach 3 (word (shifted c))
    (List.range 2).all fun p =>
      let w := 3*(1-p)
      (p+w)%2 != res c %2 || R.contains (p,w) || S.contains (p+2,w)

theorem four_twin2 : fourTwin2 = true := by decide

-- Explicit obstruction to universal full modulo-four factors on K5,5.
theorem factor55_fail :
    (reach 5 [2,2,2,2,2]).contains (0,0,1,4) = false := by decide

#print axioms factor56
#print axioms half54
#print axioms half63
#print axioms four_fixed5
#print axioms four_two3
#print axioms four_two4
#print axioms four_twin2
#print axioms factor55_fail

end PaletteReservoir79
