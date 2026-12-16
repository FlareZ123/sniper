import Std
set_option warningAsError true
namespace LadderLongestGap11

-- The first far column divides the original cycle into two free arms.
theorem initial_arms (n k : Int) (hk : 16 ≤ k) (h : k+2 ≤ n) :
    let q := n-k
    let A := n/2-1
    let B := n-n/2-1
    let r := k-2
    2 ≤ q ∧ 8 ≤ A ∧ A ≤ B ∧ B ≤ A+1 ∧ r = A+B-q ∧
      q-1 ≤ 2*A-r ∧ 2 ≤ 2*B-r := by
  dsimp; omega

-- General gap-center count, with one full fixed bounding column.
-- Applicable to both pivots in a central column of length >=2.
theorem other_gap_count (n c M g g0 size : Int)
    (hn : n = c+M) (hg : g0 ≤ g) (hm : g+g0 ≤ M)
    (hsize : c+2*(M-g0) ≤ size) : n ≤ size := by omega

theorem same_gap_count (n c M g l size : Int)
    (hn : n = c+M) (hm : g ≤ M) (hl : g ≤ 2*l)
    (hsize : c+2*(M-g)+2*l ≤ size) : n ≤ size := by omega

-- Longest-gap splitting creates children at least t=floor((g-1)/2)
-- when the current maximal gap is g. In the case g>=3, t>=1.
theorem large_gap_anchor_bound (A B g p c G t : Int)
    (hg : 3 ≤ g) (ht : t = (g-1)/2)
    (hc : 1 ≤ c) (hG : c ≤ G)
    (hA : A ≤ B+1) (hB : B = G+c+g)
    (hmin : p+(p+1)*t ≤ A) : p ≤ 2*G+c := by
  have htpos : 1 ≤ t := by omega
  by_cases hp : p ≤ 2*G+c
  · exact hp
  · have hm := Int.mul_le_mul_of_nonneg_right (show 2*G+c+1 ≤ p by omega)
          (show 0 ≤ t+1 by omega)
    have hpEq : p*(t+1)+t = p+(p+1)*t := by grind
    have hl := Int.mul_le_mul_of_nonneg_left htpos (show 0 ≤ 2*G+c by omega)
    have hdiff : (2*G+c+1)*(t+1) - (G+c+t+3) = (2*G+c)*t+G-2 := by grind
    rw [Int.mul_one] at hl
    omega

-- At g=2, each length>=6 arm retains at least three free columns;
-- each length>=7 arm retains at least four. The geometric recursion
-- proof of these retained-column bounds is in the manuscript.
theorem small_gap_anchor_bound (A B p c G : Int)
    (_hA : 6 ≤ A) (hB : 6 ≤ B) (hab : A ≤ B+1)
    (hp : A-p ≥ 3) (hc : B-c ≥ 3)
    (hp7 : 7 ≤ A → 4 ≤ A-p)
    (hG : G = B-c-2) : p+2 ≤ 2*G+c := by
  by_cases h : A ≤ B
  · omega
  · have h' := hp7 (by omega)
    omega

-- Gap rank before fixing local variables, large-gap case.
theorem large_gap_local_rank (s p c G d : Int)
    (hs : 1 ≤ s) (h : p ≤ 2*G+c)
    (hd : s-p+c+2*G ≤ d) : 0 < d := by omega

-- No fixed singleton blocker in the large-gap case implies every
-- sampled nonempty anchor is full, and the optional root mate is
-- selected (one extra unit of budget).
theorem large_gap_no_singleton (s p c G d C : Int)
    (hs : 1 ≤ s) (h : p ≤ 2*G+c)
    (hd : s+2*G+2*c+1 ≤ d) (hC : C ≤ p+1+c) : C < d := by omega

-- If the cut arm had no earlier anchor then the other arm has at most
-- one, and that arm was originally a longest one.
theorem first_cut_local (s q p d : Int) (hq : 2 ≤ q)
    (hs : q-1 ≤ s) (hp : 0 ≤ p ∧ p ≤ 1)
    (hsp : p=1 → q ≤ s) (hd : s-p ≤ d) : 0 < d := by
  by_cases h : p=1
  · have h' := hsp h; omega
  · omega

theorem first_cut_no_singleton (s p d C : Int)
    (hs : 1 ≤ s) (hp : 0 ≤ p ∧ p ≤ 1)
    (hsp : p=1 → 2 ≤ s) (hd : s+1 ≤ d) (hC : C ≤ p+1) : C < d := by
  by_cases h : p=1
  · have h' := hsp h; omega
  · omega

-- At g=2 only endpoints of nonempty mandatory gaps need be full.
-- Each sampled full anchor is incident to at most two such gaps,
-- and the two terminal columns account for at most four incidences.
theorem small_gap_no_singleton (s p c G f d C : Int)
    (hs : 1 ≤ s) (h : p+2 ≤ 2*G+c)
    (hinc : 2*C ≤ 2*f+4) (hC : 0 ≤ C)
    (hd : s-p+c+2*G+f ≤ d) : C < d ∧ 0 < d := by omega

#print axioms initial_arms
#print axioms other_gap_count
#print axioms same_gap_count
#print axioms large_gap_anchor_bound
#print axioms small_gap_anchor_bound
#print axioms large_gap_local_rank
#print axioms large_gap_no_singleton
#print axioms first_cut_local
#print axioms first_cut_no_singleton
#print axioms small_gap_no_singleton
end LadderLongestGap11
