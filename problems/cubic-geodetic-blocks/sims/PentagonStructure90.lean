import PentagonFactor90

namespace PentagonStructure90
open PentagonFactor90

def neighbors (s : Nat) (allowed : List Nat) : List Row :=
  (allowed.flatMap fun t => shifts.map fun h => (t,h)).filter (moveOK (s,0))
def localStars (s : Nat) (allowed : List Nat) : List (Row × Row × Row) :=
  let ns := neighbors s allowed
  ns.flatMap fun a => ns.flatMap fun b => ns.filterMap fun c =>
    if partition (mask (s,0) a) (mask (s,0) b) (mask (s,0) c) then some (a,b,c) else none

def asList (x : Row × Row × Row) : List Row := [x.1,x.2.1,x.2.2]
def cOK (x : Row × Row × Row) : Bool :=
  let r := asList x
  r.contains (5,-1) || (r.contains (0,-1) && r.contains (1,-1) && r.contains (13,0))
def aOK (x : Row × Row × Row) : Bool :=
  let r := asList x
  r.contains (15,-1) || (r.all (fun a => a.2 == -1) && (r.filter (fun a => typ a.1 == 1)).length == 2 && (r.filter (fun a => typ a.1 == 2)).length == 1)
def dOK (x : Row × Row × Row) : Bool :=
  let r := asList x
  (r.contains (10,-1) && r.all (fun a => a.1 == 10)) ||
  (r.contains (0,-1) && r.contains (7,0) && (r.contains (10,0) || r.contains (10,1))) ||
  (r.contains (0,-1) && r.contains (12,0) && r.contains (13,0))

set_option maxRecDepth 100000 in
theorem c_birth : (localStars 5 states).all cOK = true := by decide
set_option maxRecDepth 100000 in
theorem a_birth : (localStars 15 states).all aOK = true := by decide
set_option maxRecDepth 100000 in
theorem d_structure : (localStars 10 (List.range 15)).all dOK = true := by decide

-- The directed zero implications in the proof have no nonuniform closed set.
def bit (n i : Nat) : Bool := n.testBit i
def closure (n : Nat) : Bool := ports.all fun i =>
  (bit n i || (!bit n (5+(i+2)%5) && !bit n (5+(i+3)%5))) &&
  (bit n (5+i) || (!bit n ((i+1)%5) && !bit n ((i+4)%5)))
set_option maxRecDepth 100000 in
theorem synchronize : (List.range 1024).all (fun n => !(closure n) || n == 0 || n == 1023) = true := by decide

end PentagonStructure90
