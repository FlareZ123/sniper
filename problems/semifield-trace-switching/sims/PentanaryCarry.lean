import Lean
namespace PentanaryCarry
abbrev State := Nat × Nat × Nat

def digit (a i : Nat) : Nat := (a / 5^i) % 5

def asc (a : Nat) : Nat :=
  ((List.range 5).map (fun i => digit a i - digit a ((i+4)%5))).foldl (· + ·) 0

def step (t c r : Nat) : Nat × Nat := Id.run do
  let mut out := 0
  let mut nxt := 0
  for i in List.range 5 do
    let s := digit t i + r + (if c.testBit i then 1 else 0)
    out := out + (s%5)*5^i
    nxt := nxt + (s/5)*2^i
  return (out,nxt)

def transitions (t : Nat) (s : State) : List State :=
  [0,1,2,3,4].filterMap (fun r =>
    let (a,c) := step t s.1 r
    let f := (if r != 0 then 1 else 0) + (if r != 4 then 2 else 0)
    if asc a <= 4 then some (c,s.2.1 ||| f,min 2 (s.2.2+1)) else none)

def closure (t : Nat) (start : List State) : List State :=
  ((List.range 256).foldl (fun seen _ =>
    (seen ++ seen.flatMap (transitions t)).eraseDups) start)

def noAlias (A B : Nat) : Bool :=
  [1,2,3].all (fun s => asc (A+s*781) > 4) &&
  (List.range 16).all (fun i =>
    let start := transitions A (2*i,0,0)
    let seen := closure B start
    seen.all (fun s => (transitions B s).all (fun r => seen.contains r)) &&
    !(seen.contains (i,3,2)))

theorem binomial1 : noAlias 73 124 = true := by native_decide
theorem binomial2 : noAlias 247 120 = true := by native_decide
theorem binomial3 : noAlias 323 24 = true := by native_decide
#print axioms binomial1
#print axioms binomial2
#print axioms binomial3
end PentanaryCarry
