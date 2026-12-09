import Std
open List
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace ThinSlices56

def modpow (p x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => (x * modpow p x n) % p

def vals (p : Nat) : List Nat := List.range p

def sub (p a b : Nat) : Nat := (a + p - b % p) % p

def inv (p a : Nat) : Nat := modpow p a (p-2)

def rootPoly (p : Nat) (ts : List Nat) (x : Nat) : Nat :=
  ts.foldl (fun w z => w * sub p x z % p) 1

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, a::as => (choose k as).map (a :: ·) ++ choose (k+1) as

def normalizedRoots (p k : Nat) : List (List Nat) :=
  (choose (k-2) ((vals p).drop 2)).map (fun xs => 0::1::xs)

def isSquare (p a : Nat) : Bool := modpow p a ((p-1)/2) == 1

def complement (p : Nat) (ts : List Nat) : List Nat :=
  (vals p).filter fun z => !ts.contains z

def mixedChars (ts : List Nat) : Bool :=
  let vs := (complement 11 ts).map (rootPoly 11 ts)
  vs.any (isSquare 11) && vs.any (fun v => !isSquare 11 v)

def fourthMom (ts : List Nat) (a : Nat) : Nat :=
  (((vals 11).map fun z => modpow 11 z a * modpow 11 (rootPoly 11 ts z) 4).sum) % 11

theorem derivative_mixed_character : (normalizedRoots 11 4).all mixedChars = true := by decide

theorem derivative_fourth_moment :
  (normalizedRoots 11 4).all (fun ts => (vals 4).any (fun a => fourthMom ts a != 0)) = true := by decide

def allowed (p : Nat) (c : Nat) : Bool :=
  c == 0 || c == 1 || c == p-1 || c == (p+1)/2 || c == (p-1)/2

def allowedVals (p : Nat) : List Nat := [0,1,p-1,(p+1)/2,(p-1)/2]

def candidates (p : Nat) (ts : List Nat) : Nat :=
  let zs := complement p ts
  let w := zs.map fun z => sub p 0 (rootPoly p ts z)
  let z0 := zs[0]!
  let z1 := zs[1]!
  let d := inv p (sub p z1 z0)
  let w0 := inv p w[0]!
  let w1 := inv p w[1]!
  ((allowedVals p).flatMap fun c0 => (allowedVals p).filterMap fun c1 =>
    if c0 == 0 && c1 == 0 then none else
    let l0 := c0*w0%p
    let l1 := c1*w1%p
    if (zs.zip w).all (fun (z, v) =>
      allowed p ((l0*sub p z1 z + l1*sub p z z0)*d*v%p)) then some () else none).length

theorem low_patterns_11 :
  (normalizedRoots 11 4).all (fun ts => candidates 11 ts <= 4) = true := by decide
-- Split p=13 by the first of the three extra roots to limit kernel reduction.
def low13 (a : Nat) : Bool :=
  ((normalizedRoots 13 5).filter (fun ts => ts[2]! == a)).all (fun ts => candidates 13 ts <= 2)
theorem low_patterns_13_2 : low13 2 = true := by decide
theorem low_patterns_13_3 : low13 3 = true := by decide
theorem low_patterns_13_4 : low13 4 = true := by decide
theorem low_patterns_13_5 : low13 5 = true := by decide
theorem low_patterns_13_6 : low13 6 = true := by decide
theorem low_patterns_13_7 : low13 7 = true := by decide
theorem low_patterns_13_8 : low13 8 = true := by decide
theorem low_patterns_13_9 : low13 9 = true := by decide
theorem low_patterns_13_10 : low13 10 = true := by decide

-- All centered normalized graph polynomials of degree seven satisfying the
-- first three moments have the form below. This checks the quartic ratio.
def normGraph7 (a b : Nat) : List Nat :=
  let c := sub 11 0 (6*a*a%11)
  let d := sub 11 0 (a*b%11)
  let s := 6*sub 11 (a*a*a%11) (b*b%11)%11
  [0,s,d,c,b,a,0,1]

def poly (p : Nat) (cs : List Nat) (x : Nat) : Nat :=
  cs.reverse.foldl (fun r c => (r*x+c)%p) 0

def gm (p : Nat) (cs : List Nat) (b j : Nat) : Nat :=
  (((vals p).map fun x => modpow p x b * modpow p (poly p cs x) j).sum) % p

def quarticOK (a b : Nat) : Bool :=
  if a*b*sub 11 (4*a*a*a%11) (b*b%11)%11 != 0 then true else
    let f := normGraph7 a b
    let v := sub 11 0 (gm 11 f 0 4)
    gm 11 f 3 1 == 10 && gm 11 f 2 2 == 0 &&
      (if a==0 && b==0 then v==0 else isSquare 11 v)

theorem normalized_degree_seven_quartic :
  (vals 11).all (fun a => (vals 11).all (quarticOK a)) = true := by decide

-- Other graph degrees: finite normalized coefficient tests (at most 11^3).
def tuples (p : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (vals p).flatMap fun a => (tuples p n).map (a :: ·)
def lowMom (cs : List Nat) : Bool :=
  gm 11 cs 0 2 == 0 && gm 11 cs 1 2 == 0 && gm 11 cs 0 3 == 0
def graphSmallOK (d : Nat) : Bool :=
  (tuples 11 (d-3)).all fun cs =>
    !lowMom ([0,0] ++ cs ++ [0,1]) || (if d == 5 then false else cs.all (· == 0))
theorem normalized_degree_three : graphSmallOK 3 = true := by decide
theorem normalized_degree_four : graphSmallOK 4 = true := by decide
theorem normalized_degree_five : graphSmallOK 5 = true := by decide
theorem normalized_degree_six : graphSmallOK 6 = true := by decide

#print axioms derivative_mixed_character
#print axioms derivative_fourth_moment
#print axioms low_patterns_11
#print axioms low_patterns_13_2
#print axioms low_patterns_13_3
#print axioms low_patterns_13_4
#print axioms low_patterns_13_5
#print axioms low_patterns_13_6
#print axioms low_patterns_13_7
#print axioms low_patterns_13_8
#print axioms low_patterns_13_9
#print axioms low_patterns_13_10
#print axioms normalized_degree_seven_quartic
#print axioms normalized_degree_three
#print axioms normalized_degree_four
#print axioms normalized_degree_five
#print axioms normalized_degree_six
end ThinSlices56
