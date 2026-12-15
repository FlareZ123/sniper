import Std

namespace OddPort2

-- All other-cluster shifted port coordinates are positive at L>=3.
theorem positive_port (L E f delta : Int) (hL : 3≤L) (hf : 1≤f)
    (hd : -1≤delta) (he : E=L*f+delta) : 0<E := by
  have hm := Int.mul_le_mul_of_nonneg_left hf (by omega : 0≤L)
  simp only [Int.mul_one] at hm
  omega

-- A nonadjacent port satisfies R1 even at maximal endpoint bias.
theorem nonadjacent_R1 (L E f delta bu bv : Int) (hL : 3≤L) (hf : 2≤f)
    (hd : -1≤delta) (he : E=L*f+delta) (hu : 0≤bu) (hv : bv≤1) :
    E≥L+bv-bu-1 := by
  have hm := Int.mul_le_mul_of_nonneg_left hf (by omega : 0≤L)
  omega

-- The only possible R1 failure at an adjacent port requires the other
-- edge to run low-to-high and this port to be high with a low neighbor.
theorem R1_failure (L eps w u v : Int)
    (he : 0≤eps ∧ eps≤1) (hw : 0≤w ∧ w≤1)
    (hu : 0≤u ∧ u≤1) (hv : 0≤v ∧ v≤1)
    (h : L+eps-w<L+v-u-1) : eps=0 ∧ w=1 ∧ u=0 ∧ v=1 := by omega

-- For an odd matched thread the long port has bias one. A closer
-- cluster at that port by a full kernel step gives the skew gap.
theorem skew_D (L a b alpha beta : Int)
    (hL : 3≤L) (hab : b+1≤a) (ha : 0≤alpha) (hb : beta≤0) :
    1≤(L*a+alpha)-(L*b+beta) := by
  have hm := Int.mul_le_mul_of_nonneg_left hab (by omega : 0≤L)
  rw [Int.mul_add,Int.mul_one] at hm
  omega

-- Parallel same-bias edges: low-low has relative cost at least L*f,
-- while high-high has relative cost at most L*g+p. A single kernel
-- profile gap excludes equality throughout the admissible interior.
theorem parallel_gap (L p f g : Int) (hL : 3≤L) (hp : 0≤p ∧ p≤L-2)
    (hfg : g+1≤f) : L*g+p<L*f := by
  have hm := Int.mul_le_mul_of_nonneg_left hfg (by omega : 0≤L)
  rw [Int.mul_add,Int.mul_one] at hm
  omega

#print axioms positive_port
#print axioms nonadjacent_R1
#print axioms R1_failure
#print axioms skew_D
#print axioms parallel_gap

end OddPort2
