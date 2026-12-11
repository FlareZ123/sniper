import Std

namespace TangentCone33

-- Combinatorial extended-Rees divisor bridge (weight-coordinate arithmetic).
theorem rees_face_without_auxiliary (ord j k : Int) :
    j-k ≤ ord ↔ j ≤ ord+k := by omega

theorem rees_face_with_auxiliary (ord j k : Int) :
    j-k+1 ≤ ord ↔ j+1 ≤ ord+k := by omega

-- Minimal rationally independent, mod-p-dependent triangle circuit:
-- t ≤ E−V+1, 2E ≤ 3t, and 2E ≤ V(V−1).
-- For 2≤V≤6, its support must be the full 6-vertex closed triangulation.
theorem six_vertex_circuit_counts (v e t : Nat)
    (hv : 2 ≤ v) (hv6 : v ≤ 6)
    (hc : t+v ≤ e+1) (hi : 2*e ≤ 3*t)
    (he : 2*e ≤ v*(v-1)) : v=6 ∧ e=15 ∧ t=10 := by
  have hvCases : v=2 ∨ v=3 ∨ v=4 ∨ v=5 ∨ v=6 := by omega
  rcases hvCases with h|h|h|h|h <;> subst v <;> simp at he <;> omega

-- If positive integer multiplicities have weighted sum 0, and the weights
-- are not all zero, then at least one signed weight is positive.
theorem weighted_triple_high (a b c x y z : Int)
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (h : x*a+y*b+z*c=0) (hn : ¬ (a=0 ∧ b=0 ∧ c=0)) :
    0<a ∨ 0<b ∨ 0<c := by
  by_cases ha0 : 0 < a
  · exact Or.inl ha0
  by_cases hb0 : 0 < b
  · exact Or.inr (Or.inl hb0)
  by_cases hc0 : 0 < c
  · exact Or.inr (Or.inr hc0)
  have ha : a ≤ 0 := by omega
  have hb : b ≤ 0 := by omega
  have hc : c ≤ 0 := by omega
  have xa := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hx) ha
  have yb := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hy) hb
  have zc := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hz) hc
  have ez : x*a=0 ∧ y*b=0 ∧ z*c=0 := by omega
  rcases ez with ⟨ex,ey,ez⟩
  rw [Int.mul_eq_zero] at ex ey ez
  omega

-- If a long factorization using a pair has total weight <0, at least one
-- of the two weights is negative. In particular its endpoints cannot both
-- be designated as positive ('high').
theorem weighted_long_pair (a b x y : Int)
    (hx : 0<x) (hy : 0<y) (h : x*a+y*b<0) : a<0 ∨ b<0 := by
  by_cases ha0 : a < 0
  · exact Or.inl ha0
  by_cases hb0 : b < 0
  · exact Or.inr hb0
  have ha : 0 ≤ a := by omega
  have hb : 0 ≤ b := by omega
  have xa := Int.mul_nonneg (Int.le_of_lt hx) ha
  have yb := Int.mul_nonneg (Int.le_of_lt hy) hb
  omega

-- Triangle facets of the deletion of the auxiliary vertex, after its link
-- is cyclically ordered. No independent subset of the boundary pentagon
-- can hit every deletion triangle.
theorem pentagon_no_hitting : ∀ a b c d e : Bool,
    (!(a && b) && !(b && c) && !(c && d) && !(d && e) && !(e && a)) = true →
    ((a || b || d) && (b || c || e) && (c || d || a) && (d || e || b) && (e || a || c)) = false := by decide

-- Enumerated 3-subsets of the five non-apex vertices.  A bit mask indicates
-- which triangles occur. Exactly the five Möbius-band facets are forced by
-- the edge degrees 1 on the pentagon and 2 on its diagonals.
def tri5 : List (Nat × Nat × Nat) :=
  [(0,1,2),(0,1,3),(0,1,4),(0,2,3),(0,2,4),(0,3,4),
   (1,2,3),(1,2,4),(1,3,4),(2,3,4)]
def triHas (t : Nat × Nat × Nat) (a : Nat) : Bool :=
  a==t.1 || a==t.2.1 || a==t.2.2
def selected5 (mask : Nat) : List (Nat × Nat × Nat) :=
  (tri5.zipIdx.filter (fun t => mask.testBit t.2)).map Prod.fst
def edgeDegree (mask a b : Nat) : Nat :=
  (selected5 mask).countP (fun t => triHas t a && triHas t b)
def pattern5 (mask : Nat) : Bool :=
  [(0,1),(1,2),(2,3),(3,4),(0,4)].all (fun (a,b) => edgeDegree mask a b == 1) &&
  [(0,2),(0,3),(1,3),(1,4),(2,4)].all (fun (a,b) => edgeDegree mask a b == 2)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
-- Bits 1,3,4,7,8 are the five triangles {i,i+1,i+3} mod 5.
theorem forced_mobius : ∀ mask : Fin 1024, pattern5 mask.val = true → mask.val = 410 := by decide

-- Persistence cancellation is nonnegative, with the exact identity
-- obtained from dimensions in one relative long exact sequence.
theorem relative_rank_identity (old new ker coker rel lowerKer : Nat)
    (h : old + coker = new + ker) (hr : rel = coker + lowerKer) :
    rel + old = new + ker + lowerKer := by omega

-- Any two high vertices with both endpoints high contradict a long edge;
-- this is the all-integer form of the weighted-average obstruction.
theorem weighted_length_defect (s j a b x y : Int)
    (h : x*a+y*b=s) :
    x*(j*a-s)+y*(j*b-s) = (j-x-y)*s := by
  simp [Int.mul_sub, ← Int.mul_assoc, Int.sub_mul]
  -- Commutativity puts the two j-weighted terms together.
  calc
    x*j*a - x*s + (y*j*b - y*s) = j*(x*a+y*b)-x*s-y*s := by
      simp [Int.mul_add, Int.mul_left_comm, Int.mul_comm]
      omega
    _ = j*s-x*s-y*s := by rw [h]
    _ = j*s-x*s-y*s := rfl

-- Replacing the nonminimum part by the minimum-weight path with the
-- same number of terms and the same residue allows d additional copies of m.
theorem residue_path_replacement (m n w a q d l : Nat)
    (hw : w = a+d*m) (hn : n=w+q*m) :
    n=a+(d+q)*m ∧ l+q ≤ l+(d+q) := by
  rw [Nat.add_mul]
  omega

-- At a breakpoint the new order is the length of a factorization without m;
-- a predecessor, if present, must have an order at least two smaller.
theorem predecessor_order_bound (m ord prev : Nat)
    (ho : ord+1 ≤ m) (hj : prev+1 < ord) : prev+3 ≤ m := by omega

theorem weighted_triple_defect (s j a b c x y z : Int)
    (h : x*a+y*b+z*c=s) (hl : x+y+z=j) :
    x*(j*a-s)+y*(j*b-s)+z*(j*c-s)=0 := by
  have h' : x*(j*a-s)+y*(j*b-s)+z*(j*c-s) =
      j*(x*a+y*b+z*c)-(x+y+z)*s := by
    simp [Int.mul_sub, Int.mul_add, Int.mul_left_comm, Int.mul_comm]
    omega
  rw [h',h,hl,Int.sub_self]

#print axioms residue_path_replacement
#print axioms predecessor_order_bound
#print axioms weighted_triple_defect
#print axioms rees_face_without_auxiliary
#print axioms rees_face_with_auxiliary
#print axioms six_vertex_circuit_counts
#print axioms weighted_triple_high
#print axioms weighted_long_pair
#print axioms pentagon_no_hitting
#print axioms forced_mobius
#print axioms relative_rank_identity
#print axioms weighted_length_defect
end TangentCone33
