import Std

-- Denominator-cleared recursion for the boundary threshold.
def zpair (r p d : Nat) : Nat × Nat :=
  (List.range (r-2)).foldl
    (fun (u,v) j => ((j+1)*(p*v+d*u), d*(r*v+u))) (0,1)

def check (r q : Nat) : Bool :=
  let p := q-2
  let d := 2*(q-1)
  let (u,v) := zpair r p d
  decide (d*u >= (d-2*p)*v)

def table (q threshold : Nat) : Bool :=
  (List.range 21).all (fun i => check (i+2) q == decide (i+2 >= threshold))

theorem threshold_q3 : table 3 11 = true := by decide
theorem threshold_q4 : table 4 6 = true := by decide
theorem threshold_q5 : table 5 5 = true := by decide
theorem threshold_q7 : table 7 4 = true := by decide
theorem threshold_q8 : table 8 3 = true := by decide

theorem tail_scalar : (3:Nat)*4^3+3^2*4^2+3^3*4+3^4 > 2*4^4 := by decide
#print axioms threshold_q3
#print axioms threshold_q4
#print axioms threshold_q5
#print axioms threshold_q7
#print axioms threshold_q8
#print axioms tail_scalar
