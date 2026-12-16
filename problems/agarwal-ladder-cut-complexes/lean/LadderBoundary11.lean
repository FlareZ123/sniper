import Std
set_option warningAsError true
namespace LadderBoundary11

-- At the boundary k=n-1, all long-gap contradiction counts must be
-- strictly greater than n. Two full fixed endpoints, or one in the
-- sampled occupied tail, supply the extra unit.
theorem other_long (n c M g g0 size : Int)
    (hn : n=c+M) (hg : g0≤g) (hm : g+g0≤M)
    (hsize : c+1+2*(M-g0)≤size) : n<size := by omega
theorem same_long (n c M g l size : Int)
    (hn : n=c+M) (hm : g≤M) (hl : g≤2*l)
    (hsize : c+1+2*(M-g)+2*l≤size) : n<size := by omega

-- Two-column gap at this boundary: both arms retain >=4 free columns.
theorem other_short (n c M g0 size : Int)
    (hn : n=c+M) (hm : 8≤M) (hg : g0≤2)
    (hsize : c+2*(M-g0)≤size) : n<size := by omega
theorem same_short (n c M l size : Int)
    (hn : n=c+M) (hm : 8≤M) (hl : 1≤l)
    (hsize : c+2*(M-2)+2*l≤size) : n<size := by omega

-- Residual ranks <=2 cannot have a connected completion. A possibly
-- fixed mate in the current sampled column accounts for delta<=1.
theorem low_rank_uniform (n c M g d delta T : Int)
    (hn : n=c+M) (hnmin : 17≤n) (hd : 0≤d ∧ d≤2)
    (hdelta : 0≤delta ∧ delta≤1) (hT : T+d+delta=n-1)
    (hTc : T≤2*c) (hg : c-1≤M-g ∨ 6≤M-g) :
    c+d+delta<n-g := by omega

-- Stronger large-gap bound uses initial arm lengths >=7.
theorem large_gap_strict (A B g p c G t : Int)
    (hg : 3≤g) (ht : t=(g-1)/2)
    (hc : 1≤c) (hG : c*t≤G) (hBmin : 7≤B)
    (hA : A≤B+1) (hB : B=G+c+g)
    (hmin : p+(p+1)*t≤A) : p<2*G+c := by
  have htpos : 1≤t := by omega
  have hct := Int.mul_le_mul_of_nonneg_left htpos (show 0≤c by omega)
  rw [Int.mul_one] at hct
  have hG2 : 2≤G := by
    by_cases h : G≤1
    · have hce : c=1 := by omega
      rw [hce,Int.one_mul] at hG
      omega
    · omega
  by_cases hp : p<2*G+c
  · exact hp
  · have hm := Int.mul_le_mul_of_nonneg_right (show 2*G+c≤p by omega)
          (show 0≤t+1 by omega)
    have hpEq : p*(t+1)+t=p+(p+1)*t := by grind
    have hl := Int.mul_le_mul_of_nonneg_left htpos (show 0≤2*G+c-1 by omega)
    rw [Int.mul_one] at hl
    have heq : (2*G+c)*(t+1)-(G+c+t+3)=(2*G+c-1)*t+G-3 := by grind
    omega

-- Short-gap retained free count >=8 gives three spare units.
theorem short_gap_strict (A B p c G : Int)
    (hab : A≤B+1) (hfree : 8≤A-p+B-c)
    (hG : G=B-c-2) : p+3≤2*G+c := by omega

-- If both terminal gaps are nonempty and there is no singleton
-- blocker, both terminals must be full. This gains two rank units.
theorem large_gap_budget (s p c G d : Int)
    (hs : 0≤s) (h : p<2*G+c)
    (hlocal : s-p+c+2*G≤d) : 0<d := by omega
theorem large_gap_full (s p c G d C : Int)
    (hs : 0≤s) (h : p<2*G+c)
    (hd : s+2*G+2*c+2≤d) (hC : C≤p+1+c) : C<d := by omega

theorem short_gap_budget (s p c G f d C : Int)
    (hs : 0≤s) (h : p+3≤2*G+c)
    (hinc : 2*C≤2*f+4) (hC : 0≤C)
    (hd : s-p+c+2*G+f≤d) : C<d ∧ 0<d := by omega

-- The only possible zero-gap-deletion case has exhausted the entire
-- selected rank in the full free through columns plus the anchors.
theorem first_cut_zero (A r p s fixed extras : Int)
    (hs : s=2*A-r) (_hp : 0≤p ∧ p≤1) (hsp : p≤s)
    (hf : p≤fixed) (he : 0≤extras)
    (hbudget : 2*(A-p)+fixed+extras≤r) :
    s=p ∧ fixed=p ∧ extras=0 := by omega

theorem first_cut_full (s p d C : Int)
    (_hs : 0≤s) (_hp : 0≤p ∧ p≤1) (hsp : p≤s)
    (hd : s+2≤d) (hC : C≤p+1) : C<d := by omega

#print axioms other_long
#print axioms same_long
#print axioms other_short
#print axioms same_short
#print axioms low_rank_uniform
#print axioms large_gap_strict
#print axioms short_gap_strict
#print axioms large_gap_budget
#print axioms large_gap_full
#print axioms short_gap_budget
#print axioms first_cut_zero
#print axioms first_cut_full
end LadderBoundary11
