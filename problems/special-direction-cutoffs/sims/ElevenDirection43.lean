import Std

namespace ElevenDirection43

def p : Nat := 43
def n : Nat := 21
def rows : List (Nat × Nat × Nat × Nat) :=
  [(0,27,0,70),(1,1,21,28),(2,35,21,84),(28,36,21,28),(18,37,21,28),(41,36,21,28),(11,5,21,84),(21,36,21,28),(9,1,21,28),(7,7,21,28),(8,37,21,28)]
def R (a c x : Nat) : Nat := (a * x^7 + c) % p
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
theorem all_homogeneous : (List.range 8).all homCheck = true := by decide
theorem total_variance : (rows.map (fun r => r.2.2.2)).sum = n*(p-n) := by decide
theorem total_constant : (rows.map (fun r => r.2.2.1)).sum = 10*n := by decide
theorem distinct_slopes : (rows.map Prod.fst).Nodup := by decide
theorem nonconstant : rows.all (fun r => r.2.2.2 > 0) = true := by decide
#print axioms all_means
#print axioms all_variances
#print axioms all_homogeneous
#print axioms total_variance
#print axioms total_constant
#print axioms distinct_slopes
#print axioms nonconstant
end ElevenDirection43
