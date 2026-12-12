import Lean
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace MonomialWitness103
abbrev Row := Nat × Nat × Nat
-- t = p denotes infinity.
def rows43 : List Row := [(43,9,42),(1,1,21),(42,42,21),(2,6,21),(41,37,21),(3,36,21),(40,7,21),(4,16,0),(39,27,0),(5,6,21),(38,37,21)]
def rows79 : List Row := [(79,12,0),(20,7,39),(59,72,39),(14,72,39),(65,7,39),(5,20,39),(74,59,39),(37,7,39),(42,72,39),(1,7,39),(78,72,39),(23,69,39),(56,10,39),(38,66,39),(41,13,39)]
def values (p d : Nat) (r : Row) : List Nat :=
  (List.range p).map (fun x => (r.2.1*x^d+r.2.2)%p)
def varianceNumer (p d n : Nat) (r : Row) : Nat :=
  ((values p d r).map (fun z => (max z n-min z n)^2)).foldl (·+·) 0
def moments (p d n : Nat) (rs : List Row) : Bool :=
  rs.all (fun r => ((values p d r).foldl (·+·) 0 == p*n) && (0 < varianceNumer p d n r)) &&
  ((rs.map (varianceNumer p d n)).foldl (·+·) 0 == p*n*(p-n))
def coefficients (p d : Nat) (rs : List Row) : Bool :=
  (List.range (d+1)).all (fun j => (((rs.map (fun r => if r.1 == p then (if j == d then r.2.1 else 0) else r.2.1*r.1^j)).foldl (·+·) 0)%p == 0))
def constants (p n : Nat) (rs : List Row) : Bool :=
  ((rs.map (fun r => r.2.2)).foldl (·+·) 0)%p == ((rs.length-1)*n)%p

theorem distinct43 : (rows43.map Prod.fst).Nodup ∧ rows43.length = 11 := by decide
theorem distinct79 : (rows79.map Prod.fst).Nodup ∧ rows79.length = 15 := by decide
theorem moments43 : moments 43 7 21 rows43 = true := by decide
theorem moments79 : moments 79 13 39 rows79 = true := by decide
theorem coefficients43 : coefficients 43 7 rows43 = true := by decide
theorem coefficients79 : coefficients 79 13 rows79 = true := by decide
theorem constants43 : constants 43 21 rows43 = true := by decide
theorem constants79 : constants 79 39 rows79 = true := by decide
#print axioms distinct43
#print axioms distinct79
#print axioms moments43
#print axioms moments79
#print axioms coefficients43
#print axioms coefficients79
#print axioms constants43
#print axioms constants79
end MonomialWitness103
