import Std

def capEdges : List (Nat × Nat) := [(0,9),(0,13),(0,14),(1,2),(1,12),(1,14),(2,3),(2,9),(3,8),(3,9),(4,7),(4,11),(4,12),(5,6),(5,7),(5,11),(6,10),(6,12),(7,11),(8,10),(8,13),(10,13)]
def capBit (m v : Nat) : Bool := m.testBit v
def capIndependent (m : Nat) : Bool := capEdges.all fun (u,v) => !(capBit m u && capBit m v)
def capSize (m : Nat) : Nat := ((List.range 15).filter (capBit m)).length
def capDegree (v : Nat) : Nat := (capEdges.filter fun (a,b) => a == v || b == v).length
def capMask : Nat := 1083

theorem capShape : (List.range 15).all (fun v => capDegree v == (if v == 14 then 2 else 3)) = true := by decide

def capCliques : List (List Nat) := [[0,14],[1,12],[9,2,3],[4,7,11],[5,6],[13,8,10]]
def capHasEdge (u v : Nat) : Bool := capEdges.any fun (a,b) => (a == u && b == v) || (a == v && b == u)
def capTransversals : List (List Nat) → List Nat
| [] => [0]
| c :: cs => c.flatMap fun v => (capTransversals cs).map fun m => 2^v + m

theorem capPartition : (List.range 15).all (fun v => (capCliques.flatten.filter (· == v)).length == 1) = true ∧ capCliques.flatten.length = 15 := by decide

theorem capCliquesComplete : capCliques.all (fun c => c.all (fun u => c.all (fun v => u == v || capHasEdge u v))) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem capUnique : (capTransversals capCliques).filter capIndependent = [capMask] := by decide
theorem capWitness : capIndependent capMask = true ∧ capSize capMask = 6 ∧ capBit capMask 14 = false := by decide

theorem padScore (a b z x : Int) (ha : 0 ≤ a ∧ a ≤ 2) (hb : 0 ≤ b ∧ b ≤ 3) (hz : 0 ≤ z ∧ z ≤ 1 ∧ z ≤ b ∧ b-z ≤ 2) (hx : 0 ≤ x ∧ x ≤ 1) : 2*a + 2*b - a*b - x*z ≤ 6-x := by
  have ha' : a = 0 ∨ a = 1 ∨ a = 2 := by omega
  have hx' : x = 0 ∨ x = 1 := by omega
  rcases ha' with h|h|h <;> rcases hx' with q|q <;> simp [h,q] <;> omega

theorem padUnique (a b z x : Int) (ha : 0 ≤ a ∧ a ≤ 2) (hb : 0 ≤ b ∧ b ≤ 3) (hz : 0 ≤ z ∧ z ≤ 1 ∧ z ≤ b ∧ b-z ≤ 2) (hx : 0 ≤ x ∧ x ≤ 1) (he : 2*a + 2*b - a*b - x*z = 6-x) : a = 0 ∧ b = 3 ∧ z = 1 := by
  have ha' : a = 0 ∨ a = 1 ∨ a = 2 := by omega
  have hx' : x = 0 ∨ x = 1 := by omega
  rcases ha' with h|h|h <;> rcases hx' with q|q <;> simp [h,q] at he ⊢ <;> omega

theorem mixedLoss (r delta e : Int) (hr : 1 ≤ r) (hd : delta ≤ e) : -2*r + delta - e ≤ -2 := by omega

theorem edgeLoss (d : Int) (h : 1 ≤ d) : 1 < 2*d := by omega

theorem andEncoding (x y z a b c : Int) (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1) (hz : 0 ≤ z ∧ z ≤ 1) (ha : 0 ≤ a ∧ a ≤ 1) (hb : 0 ≤ b ∧ b ≤ 1) (hc : 0 ≤ c ∧ c ≤ 1) (e1 : z+a=x) (e2 : z+b=y) (e3 : a+b+c=1) : z = x*y ∧ a=x-z ∧ b=y-z ∧ c=1-a-b := by
  have h : x=0 ∨ x=1 := by omega
  rcases h with h|h <;> simp [h] at e1 ⊢ <;> omega

#print axioms capShape
#print axioms capPartition
#print axioms capCliquesComplete
#print axioms capUnique
#print axioms capWitness
#print axioms padScore
#print axioms padUnique
#print axioms mixedLoss
#print axioms edgeLoss
#print axioms andEncoding
