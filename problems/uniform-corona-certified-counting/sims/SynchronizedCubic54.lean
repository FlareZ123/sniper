import Std

inductive Phase where
  | falseFull | trueFull | deficient
  deriving DecidableEq, BEq, Repr

def countOK (k a : Nat) (p : Phase) : Prop :=
  match p with
  | .falseFull | .trueFull => a = k
  | .deficient => a < k

def hasTrue (p q : Phase) : Nat :=
  if p = .trueFull ∨ q = .trueFull then 1 else 0

def compatible (p q : Phase) : Prop :=
  ¬ (p = .trueFull ∧ q = .falseFull) ∧
  ¬ (p = .falseFull ∧ q = .trueFull)

def rewardOK (p q : Phase) (r : Nat) : Prop :=
  r ≤ 1 ∧ ((p = .falseFull ∨ q = .falseFull) → r = 0)

/-- The selected count in the two cycles and their shared reward vertex. -/
theorem blockUpper (k l a b r : Nat) (p q : Phase)
    (ha : countOK k a p) (hb : countOK l b q)
    (hc : compatible p q) (hr : rewardOK p q r) :
    a + b + r ≤ k + l + hasTrue p q := by
  cases p <;> cases q <;> simp [countOK, compatible, rewardOK, hasTrue] at * <;> omega

/-- Equality forces complete, agreeing parity states and the canonical reward. -/
theorem blockEquality (k l a b r : Nat) (p q : Phase)
    (ha : countOK k a p) (hb : countOK l b q)
    (hc : compatible p q) (hr : rewardOK p q r)
    (he : a + b + r = k + l + hasTrue p q) :
    (p = .falseFull ∧ q = .falseFull ∧ a = k ∧ b = l ∧ r = 0) ∨
    (p = .trueFull ∧ q = .trueFull ∧ a = k ∧ b = l ∧ r = 1) := by
  cases p <;> cases q <;> simp [countOK, compatible, rewardOK, hasTrue] at * <;> omega

/-- All four inter-block true-port conflicts imply that the extracted flags are independent. -/
theorem extractedIndependent (p q u v : Phase)
    (h00 : ¬ (p = .trueFull ∧ u = .trueFull))
    (h01 : ¬ (p = .trueFull ∧ v = .trueFull))
    (h10 : ¬ (q = .trueFull ∧ u = .trueFull))
    (h11 : ¬ (q = .trueFull ∧ v = .trueFull)) :
    ¬ (hasTrue p q = 1 ∧ hasTrue u v = 1) := by
  cases p <;> cases q <;> cases u <;> cases v <;>
    simp [hasTrue] at *

-- The Director's cap: independently check the six-clique certificate, with
-- no reliance on a native_decide oracle. The switched edge (0,9) crosses cliques.
def capEdges54 : List (Nat × Nat) := [(0,9),(0,13),(0,14),(1,2),(1,12),(1,14),(2,3),(2,9),(3,8),(3,9),(4,7),(4,11),(4,12),(5,6),(5,7),(5,11),(6,10),(6,12),(7,11),(8,10),(8,13),(10,13)]
def capCliques54 : List (List Nat) := [[0,14],[1,12],[9,2,3],[4,7,11],[5,6],[13,8,10]]
def capHasEdge54 (es : List (Nat × Nat)) (u v : Nat) : Bool :=
  es.any fun (a,b) => (a == u && b == v) || (a == v && b == u)
def capMinus54 := capEdges54.filter (· != (0,9))
def capMask54 : Nat := 1083
def capIndependent54 (es : List (Nat × Nat)) (m : Nat) : Bool :=
  es.all fun (u,v) => !(m.testBit u && m.testBit v)
def capTransversals54 : List (List Nat) → List Nat
| [] => [0]
| c :: cs => c.flatMap fun v => (capTransversals54 cs).map fun m => 2^v + m

theorem capShape54 : (List.range 15).all (fun v => (capEdges54.filter fun (a,b) => a == v || b == v).length == (if v == 14 then 2 else 3)) = true := by decide

theorem capPartition54 : (List.range 15).all (fun v => (capCliques54.flatten.filter (· == v)).length == 1) = true ∧ capCliques54.flatten.length = 15 := by decide

theorem capMinusCliques54 : capCliques54.all (fun c => c.all (fun u => c.all (fun v => u == v || capHasEdge54 capMinus54 u v))) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem capUnique54 : (capTransversals54 capCliques54).filter (capIndependent54 capEdges54) = [capMask54] := by decide

theorem capWitness54 : capIndependent54 capEdges54 capMask54 = true ∧ capMask54.testBit 0 = true ∧ capMask54.testBit 9 = false ∧ capMask54.testBit 14 = false := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem capMinusAlternative54 : ((capTransversals54 capCliques54).filter (capIndependent54 capMinus54)).all (fun m => m.testBit 0 && (m == capMask54 || m.testBit 9)) = true := by decide

-- A cycle cover of K minus edge 0--9; a connected union of these cycles is bridgeless.
def capCycles54 : List (List Nat) := [[13,10,6,12,1,14,0],[13,8,10],[2,3,8,10,6,12,1],[2,9,3],[4,11,5,6,12],[7,11,5],[4,7,5,6,12]]
def cycleEdges54 : List Nat → List (Nat × Nat)
| [] => []
| a :: rest => (a :: rest).zip (rest ++ [a])
def capCycleEdges54 := capCycles54.flatMap cycleEdges54

theorem capCycleCover54 : capMinus54.all (fun (u,v) => capHasEdge54 capCycleEdges54 u v) = true ∧ capCycleEdges54.all (fun (u,v) => capHasEdge54 capMinus54 u v) = true := by decide

theorem capCycleSimple54 : capCycles54.all (fun c => c.length >= 3 && c.all (fun v => (c.filter (· == v)).length == 1)) = true := by decide

#print axioms blockUpper
#print axioms blockEquality
#print axioms extractedIndependent
#print axioms capShape54
#print axioms capPartition54
#print axioms capMinusCliques54
#print axioms capUnique54
#print axioms capWitness54
#print axioms capMinusAlternative54
#print axioms capCycleCover54
#print axioms capCycleSimple54
