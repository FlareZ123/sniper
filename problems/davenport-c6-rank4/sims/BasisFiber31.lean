import Lean

set_option maxRecDepth 8192
set_option maxHeartbeats 0

abbrev Triple := Nat × Nat × Nat
abbrev Profile := Nat × Nat × Nat × Nat

def triples : List Triple := (List.range 5).flatMap fun a =>
  (List.range 5).flatMap fun b => (List.range 5).map fun c => (a,b,c)

def tsum (x : Triple) : Nat := x.1+x.2.1+x.2.2

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def small3 : List Triple := triples.filter fun t => 1 <= tsum t && tsum t <= 4
def targets3 : List Triple := triples.filter fun t => tsum t == 9

def kvalCoeff (a e : Triple) : Nat :=
  (small3.foldl (fun s b => if b.1 <= e.1 && b.2.1 <= e.2.1 && b.2.2 <= e.2.2 then
    (s + (fact (tsum b) / (fact b.1 * fact b.2.1 * fact b.2.2)) *
      (5-a.1)^b.1 * (5-a.2.1)^b.2.1 * (5-a.2.2)^b.2.2) % 5
    else s) 0)

-- Minus signs are irrelevant for equality of the coefficient vectors.
def code (a : Triple) : Nat := targets3.foldl (fun n e => 5*n+kvalCoeff a e) 0

def h5Coeff (a b r : Nat) : Nat :=
  ((List.range (r+1)).foldl (fun s i =>
    (List.range (6-r)).foldl (fun t j => if i+j <= 4 then
      (t + (fact (i+j)/(fact i * fact j))*(5-a)^i*(5-b)^j) % 5 else t) s) 0)

theorem h5NoLinearFactor : (List.range 5).all (fun a => (List.range 5).all (fun b =>
  [1,2,3,4].any (fun r => h5Coeff a b r != 0))) = true := by decide

-- The sorted signatures of the 100 nonexceptional directions are all distinct,
-- and none equals the signature of one of the 25 exceptional directions.
def signatureRows : List (Nat × Bool) := triples.map fun a => (code a, tsum a % 5 == 4)

def nonexceptionalUnique (rs : List (Nat × Bool)) : Bool :=
  match rs with
  | [] => true
  | r :: tail =>
    tail.all (fun s => r.1 != s.1 || (r.2 && s.2)) && nonexceptionalUnique tail

theorem quotientSeparation : nonexceptionalUnique signatureRows = true := by decide

def capBound (r : Nat) : Nat := match r with
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 6 | _ => 32

def allowed (a b c d : Nat) : Bool :=
  4*a+3*b+2*c+d == 15 && a+b > 0 && a+b <= 4 &&
  (a == 0 || b+c+d <= capBound (4-a)) && c <= capBound (4-a-b) &&
  (b == 0 || a+b+c+d <= 8)

def profiles : List Profile := (List.range 5).flatMap fun a => (List.range 5).flatMap fun b =>
  (List.range 8).flatMap fun c => ((List.range 16).filter fun d => allowed a b c d).map fun d => (a,b,c,d)

theorem highProfiles : profiles = [(0,1,5,2),(0,1,6,0),(0,3,1,4),(0,4,0,3),
  (1,0,5,1),(1,2,1,3),(1,3,0,2),(3,1,0,0)] := by decide

#print axioms h5NoLinearFactor
#print axioms quotientSeparation
#print axioms highProfiles
