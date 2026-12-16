import Std
namespace AdditionalDirections110
abbrev Row := Nat × Nat × Nat × Nat

def R (p d a c x : Nat) : Nat := (a*x^d+c)%p
def meanCheck (p n d : Nat) (r : Row) : Bool :=
  ((List.range p).map (R p d r.2.1 r.2.2.1)).sum == p*n
def varCheck (p n d : Nat) (r : Row) : Bool :=
  ((List.range p).map (fun x => (let z := R p d r.2.1 r.2.2.1 x; ((z-n)+(n-z))^2))).sum == p*r.2.2.2
def homCheck (p d : Nat) (rows : List Row) (j : Nat) : Bool :=
  ((rows.map (fun r => r.2.1 * (if r.1 == p then (if j == d then 1 else 0) else r.1^j))).sum % p)==0

def cert (p n d k : Nat) (rows : List Row) : Bool :=
  rows.all (meanCheck p n d) && rows.all (varCheck p n d) &&
  (List.range (d+1)).all (homCheck p d rows) &&
  ((rows.map (fun r => r.2.2.2)).sum == n*(p-n)) &&
  ((rows.map (fun r => r.2.2.1)).sum % p == ((k-1)*n)%p) &&
  rows.all (fun r => r.2.2.2 > 0) && (rows.length == k) &&
  (rows.map Prod.fst).Nodup

def rows12 : List Row :=
  [(0,1,21,28),(1,36,21,28),(16,10,0,70),(41,6,21,28),(2,31,21,112),(14,36,21,28),(12,7,21,28),(8,7,21,28),(34,1,21,28),(6,36,21,28),(38,37,21,28),(11,7,21,28)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness12 : cert 43 21 7 12 rows12 = true := by decide
#print axioms witness12

def rows16 : List Row :=
  [(43,3,1,70),(0,32,29,42),(1,33,29,14),(42,33,29,14),(2,27,29,14),(41,27,29,14),(3,11,1,42),(40,11,1,42),(4,27,29,14),(39,27,29,14),(12,16,1,14),(31,16,1,14),(13,32,29,42),(30,32,29,42),(20,10,1,14),(23,10,1,14)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness16 : cert 43 15 14 16 rows16 = true := by decide
#print axioms witness16

def rows17 : List Row :=
  [(61,1,30,60),(0,1,30,60),(1,30,60,30),(47,30,0,30),(13,30,0,30),(3,11,30,60),(19,11,30,60),(39,11,30,60),(7,50,30,60),(24,50,30,60),(30,50,30,60),(28,1,30,60),(35,1,30,60),(59,1,30,60),(36,50,30,60),(45,50,30,60),(41,50,30,60)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness17 : cert 61 30 15 17 rows17 = true := by decide
#print axioms witness17

end AdditionalDirections110
