import Std
namespace Lift79

-- The coefficient of z^k in the matching polynomial of the list of vertices.
-- At fuel >= length, the recurrence is the exact unmatched/matched partition.
def coeff (adj : Nat → Nat → Bool) : Nat → List Nat → Nat → Nat
  | 0, _, k => if k = 0 then 1 else 0
  | f+1, [], k => if k = 0 then 1 else 0
  | f+1, u::us, 0 => 1
  | f+1, u::us, k+1 => coeff adj f us (k+1) +
      ((us.filter (adj u)).map (fun v => coeff adj f (us.erase v) k)).sum

-- Gauged signing: base 0 has no crossed edges. The remaining 6 edge bits
-- represent all signs on K5 after switching fibers.
def bitIndex (u v : Nat) : Nat :=
  let a := min u v - 1
  let b := max u v - 1
  b * (b-1) / 2 + a

def crossed (s u v : Nat) : Bool :=
  if u = 0 || v = 0 then false else s.testBit (bitIndex u v)

def liftAdj (s u v : Nat) : Bool :=
  u / 2 != v / 2 && ((u % 2 != v % 2) == crossed s (u/2) (v/2))

def vertices : List Nat := List.range 10

def vector (s : Nat) : List Nat :=
  (List.range 6).map (coeff (liftAdj s) 10 vertices)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem base_coeffs : vector 0 = [1,20,130,300,225,0] := by decide

-- The statement uses actual graph adjacency, not a precomputed table.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem k5_lift_all_coeffs : ∀ s : Fin 64, ∀ k : Fin 6,
    coeff (liftAdj 0) 10 vertices k.val ≤ coeff (liftAdj s.val) 10 vertices k.val := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem k5_lift_simple_regular : ∀ s : Fin 64,
    (∀ u : Fin 10, liftAdj s.val u.val u.val = false) ∧
    (∀ u v : Fin 10, liftAdj s.val u.val v.val = liftAdj s.val v.val u.val) ∧
    (∀ u : Fin 10, (vertices.filter (liftAdj s.val u.val)).length = 4) := by decide

-- Elementary ratio comparison used for factorial-weighted matching counts.
-- M = number of complete-graph edges, c = missing edges, i = matching size.
-- D_i <= c/(M-c*i) <= 1/(i+2) when c*(2*i+2) <= M.
theorem density_bound (M c i : Nat) (h : c * (2*i+2) ≤ M) :
    c * (i+2) ≤ M - c*i := by
  have h' : c*i + c*(i+2) = c*(2*i+2) := by
    rw [← Nat.mul_add]; congr 1; omega
  omega

-- If successive weighted counts obey b' = b*(1-d)/(2(i+1))
-- and d <= 1/(i+2), the ratio interval lies between consecutive
-- complete-clique ratios. This is the cross-multiplied arithmetic core.
theorem interval_ratio (i N D : Nat) (h : (i+2)*D ≤ N) :
    (i+1)*N ≤ (i+2)*(N-D) := by
  have hD : D ≤ N := by
    have h' : D ≤ (i+2)*D := by
      calc D = 1*D := by simp
           _ ≤ (i+2)*D := Nat.mul_le_mul_right _ (by omega)
    omega
  have hsub : (i+2)*(N-D) = (i+2)*N - (i+2)*D := Nat.mul_sub_left_distrib ..
  have hadd : (i+2)*N = (i+1)*N + N := by
    have h' : i+2 = i+1+1 := by omega
    rw [h', Nat.add_mul]; simp
  omega

#print axioms base_coeffs
#print axioms k5_lift_all_coeffs
#print axioms k5_lift_simple_regular
#print axioms density_bound
#print axioms interval_ratio
end Lift79
