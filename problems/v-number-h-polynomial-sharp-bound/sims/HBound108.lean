import Std

namespace HBound108

-- A literal 9-vertex graph with three length-two arms on P3.
-- Fin 512 encodes all subsets of the vertex set Fin 9 via binary digits.
abbrev V := Fin 9
abbrev Subset := Fin 512

def adj (x y : V) : Bool :=
  let a := min x.val y.val
  let b := max x.val y.val
  (a == 0 && (b == 1 || b == 3)) ||
  (a == 1 && (b == 2 || b == 5)) ||
  (a == 2 && b == 7) || (a == 3 && b == 4) ||
  (a == 5 && b == 6) || (a == 7 && b == 8)

def mem (S : Subset) (x : V) : Bool := S.val.testBit x.val

def verts : List V := List.ofFn id

def independent (S : Subset) : Bool :=
  verts.all fun x => verts.all fun y => !(mem S x && mem S y && adj x y)

def neighborhood (S : Subset) (x : V) : Bool :=
  verts.any fun y => mem S y && adj y x

def cover (S : Subset) : Bool :=
  verts.all fun x => verts.all fun y => !adj x y || neighborhood S x || neighborhood S y

def card (S : Subset) : Nat := (verts.filter (mem S)).length

def subsets : List Subset := List.ofFn id

def count (k : Nat) : Nat :=
  (subsets.filter fun S => independent S && card S == k).length

def counts : List Nat := (List.range 10).map count

-- The exact source parameter is the least cardinality of an independent
-- subset whose open neighborhood is a vertex cover. Check the universal
-- statement, not only a lower bound for one particular witness.
set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem no_small_witness : ∀ S : Subset, independent S = true → cover S = true → 3 ≤ card S := by
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_witness : ∃ S : Subset, independent S = true ∧ cover S = true ∧ card S = 3 := by
  exact ⟨⟨168, by decide⟩, by decide⟩

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem exact_independence_number :
    (∀ S : Subset, independent S = true → card S ≤ 5) ∧
    (∃ S : Subset, independent S = true ∧ card S = 5) := by
  constructor
  · decide
  · exact ⟨⟨341, by decide⟩, by decide⟩

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem exact_counts : counts = [1,9,28,36,17,2,0,0,0,0] := by decide

-- Coefficient of t^k in (1-t)^alpha * P(t/(1-t)).
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def hCoeff (a k : Nat) : Int :=
  ((List.range (min a k + 1)).map fun j =>
    (Int.ofNat (count j)) * (Int.ofNat (choose (a-j) (k-j))) * ((-1 : Int) ^ (k-j))).foldl (· + ·) 0

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem exact_h : (List.range 6).map (hCoeff 5) = [1,4,2,-4,-2,1] := by decide

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem literal_source_counterexample :
    (∀ S : Subset, independent S = true → cover S = true → 3 ≤ card S) ∧
    (∃ S : Subset, independent S = true ∧ cover S = true ∧ card S = 3) ∧
    (∀ S : Subset, independent S = true → card S ≤ 5) ∧
    (∃ S : Subset, independent S = true ∧ card S = 5) ∧
    hCoeff 5 5 ≠ 0 ∧ 2 * 3 + 5 > (9 : Nat) + 1 := by
  refine ⟨no_small_witness, exact_witness, exact_independence_number.1,
    exact_independence_number.2, ?_, by decide⟩
  decide

-- Greedy removal of closed neighborhoods. s selected vertices, k removed
-- neighbors, m remaining edges, i remaining isolates, max degree t+1.
-- The first step contributes at least t to the differential, all subsequent
-- steps at least one, so s+t <= (k-s)+1. Every residual component has
-- a boundary edge to a removed neighbor, giving m+i <= t*k.
-- Proof of the graph-to-inequalities bridge is in the manuscript.
theorem greedy_numeric (n v s k m i t D delta : Nat)
    (hn : n = s+k+2*m+i) (hv : v ≤ s+m)
    (hk : k = s+D) (hs : s+t ≤ D+1)
    (ht : t ≤ D) (hc : m+i ≤ t*k)
    (hdelta : n = 2*v+delta) :
    n ≤ 2*(delta*delta)+3*delta+2 := by
  have hD : D ≤ delta := by omega
  have hsk : k+t ≤ 2*D+1 := by omega
  have hm := Nat.mul_le_mul_left t hsk
  simp only [Nat.mul_add, Nat.mul_one] at hm
  have hmul : t*(2*D) = 2*(t*D) := by ac_rfl
  rw [hmul] at hm
  have h2 : n + 2*(t*t) ≤ 3*D+2+4*(t*D) := by omega
  have hsq : 4*(t*D) ≤ 2*(D*D)+2*(t*t) := by
    let u := D-t
    have htd : D = t+u := by dsimp [u]; omega
    rw [htd]
    simp only [Nat.mul_add, Nat.add_mul]
    rw [Nat.mul_comm u t]
    omega
  have hDD : D*D ≤ delta*delta := Nat.mul_le_mul hD hD
  omega

-- For the weighted objective, p=v+deg(h) is at most n, and
-- 2*v+delta=n. This gives the exact doubled deficit inequality.
theorem deficit_bridge (n v d delta : Nat) (hv : n=2*v+delta)
    (hd : v+d ≤ n) : 2*(2*v+d)+delta ≤ 3*n := by omega

-- If the graph is bipartite, a total dominating set split into its two
-- color classes yields two independent cover witnesses. Their smaller
-- size is at most floor(n/3) by the classical 2n/3 total domination bound.
theorem bipartite_v (n a b v : Nat) (ha : v ≤ a) (hb : v ≤ b)
    (ht : 3*(a+b) ≤ 2*n) : 3*v ≤ n := by omega

theorem bipartite_objective (n v d : Nat) (hv : 3*v ≤ n)
    (hd : v+d+1 ≤ n) : 2*v+d ≤ n+n/3-1 := by omega

theorem bipartite_tree_attainment (p j : Nat) (hp : 2 ≤ p) (hj : j < 3) :
    2*p+(2*p+j-1) = (3*p+j)+(3*p+j)/3-1 := by omega

#print axioms no_small_witness
#print axioms exact_witness
#print axioms exact_independence_number
#print axioms exact_counts
#print axioms exact_h
#print axioms literal_source_counterexample
#print axioms greedy_numeric
#print axioms deficit_bridge
#print axioms bipartite_v
#print axioms bipartite_objective
#print axioms bipartite_tree_attainment
end HBound108
