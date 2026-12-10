import Std
namespace Gewirtz62

def blocks : Array Nat := #[1656,1926,6246,6552,27808,29504,43532,46098,49364,49450,73930,74036,84498,87052,101696,103072,140357,151683,165937,197385,272643,279077,296073,331857,395968,398624,417816,491526,533137,542793,561413,590883,655532,655698,706048,735232,789524,791050,827488,868736,1060905,1066257,1081923,1116293,1182730,1184276,1220992,1261664,1310898,1311052,1366016,1385984,1575712,1578176,1597446,1671192]

def adj (i j : Nat) : Bool := i != j && (blocks[i]! &&& blocks[j]!) == 0

def closed (i j : Nat) : Bool := i == j || adj i j

def vertices : List Nat := List.range 56

def dot (i j : Nat) : Nat := (vertices.filter (fun x => closed i x && closed j x)).length

def matching : List (Nat × Nat) := [(0,54),(1,55),(2,51),(3,47),(4,49),(5,48),(6,53),(7,19),(8,44),(9,45),(10,52),(11,42),(12,46),(13,38),(14,40),(15,41),(16,39),(17,36),(18,37),(20,34),(21,35),(22,33),(23,32),(24,31),(25,43),(26,30),(27,29),(28,50)]

theorem adjacency_symm (i j : Nat) : adj i j = adj j i := by
  by_cases h : i = j
  · subst j; rfl
  · have h2 : j ≠ i := Ne.symm h
    have h3 : (i != j) = true := bne_iff_ne.mpr h
    have h4 : (j != i) = true := bne_iff_ne.mpr h2
    simp [adj, h3, h4, Nat.and_comm]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_dot (i j : Fin 56) : dot i.val j.val = if i=j then 11 else 2 := by
  decide +revert

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem adjacent_no_common (i j : Fin 56) : adj i.val j.val = true →
    (vertices.filter (fun x => adj i.val x && adj j.val x)).length = 0 := by
  decide +revert

theorem triangleFree (i j k : Fin 56) : ¬ (adj i.val j.val = true ∧ adj j.val k.val = true ∧ adj k.val i.val = true) := by
  intro ⟨hij,hjk,hki⟩
  have hik : adj i.val k.val = true := (adjacency_symm i.val k.val).trans hki
  have hm : k.val ∈ vertices.filter (fun x => adj i.val x && adj j.val x) := by
    simp [vertices, k.isLt, hik, hjk]
  have h := adjacent_no_common i j hij
  have he := List.length_eq_zero_iff.mp h
  simp [he] at hm

theorem perfectMatching : (matching.all (fun e => adj e.1 e.2)) = true ∧
    (matching.flatMap (fun e => [e.1,e.2])).Nodup ∧ matching.length=28 := by decide

-- Algebraic consequence of closed-neighborhood counting plus Cauchy-Schwarz.
-- hmix is 121 a^2 <= (56-b)(2a^2+9a), divided by a>0.
theorem residual_bound (a b : Int) (h1 : b ≤ 2*a) (h2 : a ≤ 2*b)
    (hmix : 2*a*b + 9*(a+b) ≤ 504) : a+b ≤ 25 := by
  have hp := Int.mul_nonneg (show 0 ≤ 2*a-b by omega) (show 0 ≤ 2*b-a by omega)
  have hprod : 2*(a+b)*(a+b) ≤ 9*a*b := by grind
  have hquad : 4*(a+b)*(a+b)+81*(a+b) ≤ 4536 := by grind
  by_cases hn : a+b ≤ 25
  · exact hn
  have hlarge : 26 ≤ a+b := by omega
  have hsq := Int.mul_nonneg (show 0 ≤ a+b-26 by omega) (show 0 ≤ a+b+26 by omega)
  have hsquare : 676 ≤ (a+b)*(a+b) := by grind
  have hfour : 2704 ≤ 4*(a+b)*(a+b) := by grind
  omega

#print axioms adjacency_symm
#print axioms exact_dot
#print axioms triangleFree
#print axioms perfectMatching
#print axioms residual_bound
end Gewirtz62
