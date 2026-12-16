import Std
namespace StaggeredCascade99
abbrev State := Nat × Nat × Nat
-- Two-bit finite memory; older age 1..4 (4 means 4 or more).
def shift (h a : Nat) : Nat := (2*h+a)%4
def hist (b s k : Nat) : Nat :=
  if k = 0 then shift b s else
    (List.range (k-1)).foldl (fun h _ => shift h 0) (shift (shift b s) 1)
def states : List State := (List.range 4).flatMap fun b =>
  (List.range 2).flatMap fun s => (List.range 4).map fun k => (b,s,k+1)
def h (x : State) : Nat := hist x.1 x.2.1 x.2.2
def ph (x : State) : Nat := hist x.1 x.2.1 (x.2.2-1)
def child (x : State) (a : Nat) : State :=
  if a = 0 then (x.1,x.2.1,min (x.2.2+1) 4) else (ph x,h x%2,1)
def old (x : State) : State := (x.1,1-x.2.1,x.2.2)
def bits : List Nat := [0,1]

theorem histories : states.all (fun x => bits.all (fun a =>
  states.contains (child x a) && h (child x a) == shift (h x) a && ph (child x a) == h x)) = true := by decide

theorem ageCap : ((List.range 4).flatMap fun b => (List.range 2).map fun s => (b,s)).all
  (fun x => hist x.1 x.2 4 == hist x.1 x.2 5 && hist x.1 x.2 3 == hist x.1 x.2 4) = true := by decide

def reset (x : State) : State := child (child (child (child x 1) 1) 1) 1
theorem resetAll : states.all (fun x => reset x == (3,1,1)) = true := by decide

theorem neighborIdentity : states.all (fun g => bits.all (fun t => bits.all (fun a =>
  let p := child g t
  let n := if a = 0 then old p else child g (1-t)
  old (child p a) == child n a))) = true := by decide

-- Exact rational capacity and entropy bounds from the independent Python checker.
theorem lowerThreshold : 27 * 9278942292173459^2 * 2000000000000^2 * 250 >
    511 * 51200000000000000^2 * 1316924589973^2 := by decide
#print axioms histories
#print axioms ageCap
#print axioms resetAll
#print axioms neighborIdentity
#print axioms lowerThreshold
end StaggeredCascade99
