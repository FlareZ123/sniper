import Std
namespace HPendant92

def edges : List (Nat × Nat) := [(0,1),(1,2),(0,3),(3,4),(1,5),(5,6),(2,7),(7,8)]
def has (m i : Nat) : Bool := m.testBit i
def indep (m : Nat) : Bool := edges.all (fun e => !(has m e.1 && has m e.2))
def nbr (m i : Nat) : Bool := edges.any (fun e => (e.1 == i && has m e.2) || (e.2 == i && has m e.1))
def covers (m : Nat) : Bool := edges.all (fun e => nbr m e.1 || nbr m e.2)
def size (m : Nat) : Nat := ((List.range 9).filter (has m)).length

def allInd : List Nat := (List.range 512).filter indep
def allWitness : List Nat := allInd.filter covers

def fCounts : List Nat := (List.range 10).map fun j => (allInd.filter fun m => size m == j).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_ind_counts : fCounts = [1,9,28,36,17,2,0,0,0,0] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_small_witness : (allWitness.all fun m => size m >= 3) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem arm_witness : indep 168 = true ∧ covers 168 = true ∧ size 168 = 3 := by decide

theorem top_h_nonzero : (-1 : Int) + 9 - 28 + 36 - 17 + 2 = 1 := by decide
theorem violation : 2*3+5 > (9:Nat)+1 := by decide

theorem upper_three_halves (n a v d : Nat) (hv1 : v ≤ a) (hv2 : v+a ≤ n) (hd : d ≤ a) :
    2*(2*v+d) ≤ 3*n := by omega
theorem arm_excess (p a : Nat) (ha : 1 ≤ a) : 2*p+(p+a) = 3*p+1+(a-1) := by omega

theorem clique_formula (p r : Nat) (hp : 2 ≤ p) (hr : 1 ≤ r) :
    2*((p-1)*r+1)+(p*r+1) = p*(2*r+1)+1+(p-2)*(r-1) := by
  have p1 : p-1+1=p := by omega
  have p2 : p-2+2=p := by omega
  have r1 : r-1+1=r := by omega
  have h1 := congrArg (fun x : Nat => x*r) p1
  have h2 := congrArg (fun x : Nat => x*r) p2
  have h3 := congrArg (fun x : Nat => (p-2)*x) r1
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at h1 h2 h3 ⊢
  have h4 : p * (2 * r) = 2 * (p*r) := by ac_rfl
  have h5 : 2 * (p-1) * r = 2 * ((p-1)*r) := by ac_rfl
  rw [h4]
  omega

#print axioms exact_ind_counts
#print axioms no_small_witness
#print axioms arm_witness
#print axioms top_h_nonzero
#print axioms violation
#print axioms upper_three_halves
#print axioms arm_excess
#print axioms clique_formula
end HPendant92
