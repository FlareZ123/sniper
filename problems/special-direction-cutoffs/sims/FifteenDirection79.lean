import Std

namespace FifteenDirection79

def p : Nat := 79
def n : Nat := 39
def rows : List (Nat × Nat × Nat × Nat) :=
  [(1,10,39,52),(23,72,39,52),(55,76,39,52),
   (2,60,0,312),(46,37,0,312),(31,61,78,312),
   (4,72,39,52),(13,76,39,52),(62,10,39,52),
   (10,72,39,52),(72,76,39,52),(76,10,39,52),
   (22,72,39,52),(32,76,39,52),(25,10,39,52)]
def R (a c x : Nat) : Nat := (a * x^13 + c) % p
def meanCheck (r : Nat × Nat × Nat × Nat) : Bool :=
  (List.range p |>.map (R r.2.1 r.2.2.1) |>.sum) == p*n
def varCheck (r : Nat × Nat × Nat × Nat) : Bool :=
  (List.range p |>.map (fun x => (let z := R r.2.1 r.2.2.1 x; ((z-n)+(n-z))^2)) |>.sum) == p*r.2.2.2
def homCheck (j : Nat) : Bool :=
  ((rows.map (fun r => r.2.1 * r.1^j)).sum % p) == 0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_means : rows.all meanCheck = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_variances : rows.all varCheck = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_homogeneous : (List.range 14).all homCheck = true := by decide
theorem total_variance : (rows.map (fun r => r.2.2.2)).sum = n*(p-n) := by decide
theorem total_constant : (rows.map (fun r => r.2.2.1)).sum = 14*n := by decide
theorem distinct_slopes : (rows.map Prod.fst).Nodup := by decide
theorem nonconstant : rows.all (fun r => r.2.2.2 > 0) = true := by decide
#print axioms all_means
#print axioms all_variances
#print axioms all_homogeneous
#print axioms total_variance
#print axioms total_constant
#print axioms distinct_slopes
#print axioms nonconstant
end FifteenDirection79
