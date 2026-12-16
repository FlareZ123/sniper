import Std

namespace HeightThree80

def modDist (n a b : Nat) : Nat := min ((a+n-b)%n) ((b+n-a)%n)
def port (a : Nat) : Nat := 10 + 2*((2*a)%5) + a/5

def edges : List (Nat × Nat) :=
  ((List.range 5).map fun i => (i,(i+1)%5)) ++
  ((List.range 5).map fun i => (i,i+5)) ++
  ((List.range 10).map fun i => (i/2+5,i+10)) ++
  ((List.range 10).map fun a => (20+a, port a)) ++
  ((List.range 10).map fun a => (20+a,20+(a+1)%10))

def neighbors (v : Nat) : List Nat :=
  edges.filterMap fun (a,b) => if a==v then some b else if b==v then some a else none

def walks (a b : Nat) : Nat → Nat
  | 0 => if a==b then 1 else 0
  | k+1 => (neighbors a).foldl (fun s u => s+walks u b k) 0

def demandsRow (a : Nat) : Bool :=
  (List.range 10).all fun b =>
    let p := port b
    let noShort := (List.range 5).all fun k => walks (port a) p k == 0
    let tie := noShort && (walks (port a) p 5 >= 2)
    tie == ((modDist 10 a b == 3) || (modDist 10 a b == 4))

-- Divide the literal ten rows to make kernel reduction bounded.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_demands : (List.range 10).all demandsRow = true := by decide

-- The demand graph has only two allowable lateral D-edges at each node.
theorem permitted_step : (List.range 10).all (fun a => (List.range 10).all (fun b =>
  (((modDist 10 a b == 3) || (modDist 10 a b == 4)) && (modDist 5 (2*a%5) (2*b%5) == 2)) ==
    (modDist 10 a b == 4))) = true := by decide

theorem two_forced_steps_not_demand : (List.range 10).all (fun a =>
  let b := (a+4)%10
  let c := (b+4)%10
  (modDist 10 a b == 4) && (modDist 10 b c == 4) && (modDist 10 a c == 2)) = true := by decide

theorem layer_count (g d c e : Nat) (he : e ≤ 5) (hs : g+d+2*c+2*e=40) (hc : c≤d) :
  60 ≤ 40+g+d+c := by omega

#print axioms exact_demands
#print axioms permitted_step
#print axioms two_forced_steps_not_demand
#print axioms layer_count
end HeightThree80
