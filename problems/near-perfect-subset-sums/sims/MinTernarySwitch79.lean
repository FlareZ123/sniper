import Std

namespace MinTernarySwitch79

def top (M x : Int) : Int := if x = M then 1 else 0

def lap (x y z : Int) : Int := 2*x-y-z

def ternary (x : Int) : Prop := -1 <= x ∧ x <= 1

def bit (x : Int) : Prop := x = 0 ∨ x = 1

-- A maximal-level cut is ternary whenever the integer potential is ternary.
theorem top_cut (M x y z : Int) (hx : x <= M) (hy : y <= M) (hz : z <= M)
    (h : ternary (lap x y z)) : ternary (lap (top M x) (top M y) (top M z)) := by
  unfold top lap ternary at *
  split <;> split <;> split <;> omega

-- The positive support of the maximal-level cut is contained in the original positive support.
theorem top_positive (M x y z : Int) (hx : x <= M) (hy : y <= M) (hz : z <= M)
    (h : ternary (lap x y z)) (hp : lap (top M x) (top M y) (top M z) = 1) :
    lap x y z = 1 := by
  unfold top lap ternary at *
  split at hp <;> split at hp <;> split at hp <;> omega

-- The nonzero support is exactly the disagreement of the two successor bits.
theorem bit_disagreement (x y z : Int) (hx : bit x) (hy : bit y) (hz : bit z)
    (h : ternary (lap x y z)) : lap x y z ≠ 0 ↔ y ≠ z := by
  unfold bit ternary lap at *
  rcases hx with hx|hx <;> rcases hy with hy|hy <;> rcases hz with hz|hz <;> omega

-- A positive boundary edge must continue by one of the two generators.
-- Inputs x=0,x'=1 are adjacent along b-a, and a,b,c are their three successors.
theorem positive_boundary_step (x x' a b c : Int)
    (hx : x=0) (hx' : x'=1) (ha : bit a) (hb : bit b) (hc : bit c)
    (h0 : ternary (lap x a b)) (h1 : ternary (lap x' b c)) :
    (a=0 ∧ b=1) ∨ (b=0 ∧ c=1) := by
  unfold bit ternary lap at *
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hc with hc|hc <;> omega

-- Adjacent positive boundaries are impossible, making the deterministic successor map injective.
theorem no_adjacent_positive_boundaries (x y z : Int) (h : x=0 ∧ y=1) :
    ¬ (y=0 ∧ z=1) := by omega

-- The interval in one layer lies in the disjoint union of the two next-layer preimages.
theorem layer_interval (s G B y : Int) (hG : 0 < G) (hB : 0 <= B ∧ B <= G)
    (hy : s <= y ∧ y < s+G) :
    (s+B-G <= y ∧ y < s+B) ∨ (s+B <= y ∧ y < s+B+G) := by
  omega

theorem layer_partition (s G B y : Int) (hG : 0 < G) :
    ((s+B-G <= y ∧ y < s+B) ∨ (s+B <= y ∧ y < s+B+G)) ↔
    (s+B-G <= y ∧ y < s+B+G) := by
  omega

theorem layer_disjoint (s G B y : Int) :
    ¬ ((s+B-G <= y ∧ y < s+B) ∧ (s+B <= y ∧ y < s+B+G)) := by omega

-- Translating intervals of width 2G by successive multiples of 2G packs them without overlap.
theorem translated_interval_disjoint (s G u v y : Int) (hG : 0 < G) (huv : u < v)
    (hy : s+2*G*u <= y ∧ y < s+2*G*(u+1)) : ¬ (s+2*G*v <= y) := by
  have h : u+1 <= v := by omega
  have hm : 2*G*(u+1) <= 2*G*v := Int.mul_le_mul_of_nonneg_left h (by omega)
  omega

#print axioms top_cut
#print axioms top_positive
#print axioms bit_disagreement
#print axioms positive_boundary_step
#print axioms no_adjacent_positive_boundaries
#print axioms layer_interval
#print axioms layer_partition
#print axioms translated_interval_disjoint

end MinTernarySwitch79
