import Std

namespace OptimalPolynomial39

def pdeg (a : Nat) : Nat := a.log2

def premFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if a == 0 || b == 0 || pdeg a < pdeg b then a
      else premFuel k (a ^^^ (b <<< (pdeg a - pdeg b))) b

def prem (a b : Nat) : Nat := premFuel (pdeg a + 1) a b

def pgcdFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if b == 0 then a else pgcdFuel k b (prem a b)

def pgcd (a b : Nat) : Nat := pgcdFuel (pdeg a + pdeg b + 3) a b

def pmulFuel : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b => (if b % 2 == 1 then a else 0) ^^^ pmulFuel k (a <<< 1) (b >>> 1)

def pmul (a b : Nat) : Nat := pmulFuel (pdeg b+1) a b

def span : List Nat → List Nat
  | [] => [0]
  | b::bs => let v := span bs; v ++ v.map (· ^^^ b)

def goodPair (n a b : Nat) : Bool :=
  a == 0 || b == 0 || a == b || n + pdeg (pgcd a b) <= max (pdeg a) (pdeg b)

def good (n : Nat) (bs : List Nat) : Bool :=
  let v := span bs
  v.all (fun a => v.all (goodPair n a))

def graph (f h : Nat) : List Nat := [1,f,(f <<< 1) ^^^ 4,(f <<< 2) ^^^ h]

def baseCases : List (Nat × List Nat) :=
  [(5,[1,32,86,146]),(6,graph 98 20),(7,graph 158 26),(8,graph 418 20),
   (9,graph 706 6),(10,graph 1546 6),(11,graph 2618 6),(12,graph 4698 6),
   (13,graph 8482 6),(14,graph 16842 6),(15,graph 33138 6),(16,graph 65538 6),
   (17,graph 131122 6),(18,graph 262458 6),(19,graph 524794 6),(20,graph 1048698 6),
   (21,graph 2097578 6)]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem base_cases : baseCases.all (fun (n,bs) => good n bs && bs.map pdeg == [0,n,n+1,n+2]) = true := by decide

def correction (p : Nat) : Nat := (if p.testBit 1 then 4 else 0) ^^^ (if p.testBit 2 then 6 else 0)
def value (f p c : Nat) : Nat := pmul f p ^^^ correction p ^^^ c
def determinant (p q c d : Nat) : Nat := pmul p (correction q ^^^ d) ^^^ pmul q (correction p ^^^ c)
def conditions (f m : Nat) : Bool :=
  (List.range 8).all fun p => (List.range p).all fun q =>
    if q == 0 then true else
      (List.range 2).all fun c => (List.range 2).all fun d =>
        let w := determinant p q c d
        w != 0 && prem m w == 0 && pdeg (pgcd (value f p c) (value f q d)) <= max (pdeg p) (pdeg q)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem crt_conditions : conditions 706 7017352 = true ∧ pdeg 7017352 = 22 := by decide

theorem degree11_witness : good 4 [1,16,42,132] = true := by decide

def insertZero (a low : Nat) : Nat := a % (2^low) + (a / (2^low)) * (2^(low+1))
def candidates (low : Nat) : List (List Nat) :=
  (List.range (2^low)).flatMap fun a => (List.range 8).flatMap fun b =>
    (List.range 8).flatMap fun c => (List.range 8).map fun d =>
      [2^low+a, 16+insertZero b low, 32+insertZero c low, 64+insertZero d low]

def obstruct (low : Nat) : Bool := (candidates low).all (fun bs => !(good 4 bs))

-- Split into four exact finite enumerations, using native reflection.
set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem obstruction0 : obstruct 0 = true := by native_decide
set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem obstruction1 : obstruct 1 = true := by native_decide
set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem obstruction2 : obstruct 2 = true := by native_decide
set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem obstruction3 : obstruct 3 = true := by native_decide

#print axioms base_cases
#print axioms crt_conditions
#print axioms degree11_witness
#print axioms obstruction0
#print axioms obstruction1
#print axioms obstruction2
#print axioms obstruction3
end OptimalPolynomial39
