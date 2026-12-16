import Std

namespace CircularCycle71

def colors : List (Nat × Nat × Nat) :=
  (List.range 3).flatMap fun a => (List.range 3).flatMap fun b =>
    (List.range 3).map fun c => (a,b,c)

def asc (f : Nat × Nat × Nat) : Nat :=
  (if f.1 < f.2.1 then 1 else 0) +
  (if f.2.1 < f.2.2 then 1 else 0) +
  (if f.2.2 < f.1 then 1 else 0)

def marked (f : Nat × Nat × Nat) : Bool := f.1 < f.2.2

def distinct (f : Nat × Nat × Nat) : Bool :=
  f.1 != f.2.1 && f.1 != f.2.2 && f.2.1 != f.2.2

def m111 (t : Nat) : Nat :=
  ((colors.filter distinct).map (fun f => t ^ asc f)).sum

def m12 (t : Nat) : Nat :=
  ((colors.filter (fun f => f.1 ≤ 1 && f.2.1 ≤ 1 && f.2.2 ≤ 1 && f.1 + f.2.1 + f.2.2 == 2)).map (fun f => t ^ asc f)).sum

def m21 (t : Nat) : Nat :=
  ((colors.filter (fun f => f.1 ≤ 1 && f.2.1 ≤ 1 && f.2.2 ≤ 1 && f.1 + f.2.1 + f.2.2 == 1)).map (fun f => t ^ asc f)).sum

-- The directed 3-cycle cannot have three strict ascents.
theorem cycle_bound : colors.all (fun f => asc f ≤ 2) = true := by decide
-- Adding the strict corner 1→3 permits a top-degree witness.
theorem one_marked_top : ((colors.filter (fun f => distinct f && marked f && asc f == 2)).length) = 1 := by decide
-- At t=2, the monomial coefficient M_3 in omega(G) is 7, but t^3 G(1/t) gives 8.
theorem omega_counterexample : (1 : Int) - m12 2 - m21 2 + m111 2 = 7 := by decide

#print axioms cycle_bound
#print axioms one_marked_top
#print axioms omega_counterexample
end CircularCycle71
