import Std
set_option warningAsError true
namespace LadderDenseBoundary11

-- A long-gap pivot in a proper occupied interval has a full sampled
-- column, a singleton end column beyond it, and a full bounding anchor.
theorem proper_long (n c M g l size : Int)
    (hn : n = c+M) (hm : g <= M) (hl : g <= 2*l)
    (hsize : c+1+2*(M-g)+2*l+1 <= size) : n+2 <= size := by omega

theorem proper_short_other (n c M g0 size : Int)
    (hn : n=c+M) (hm : 8<=M) (hg : g0<=2)
    (hsize : c+2*(M-g0)<=size) : n+1<size := by omega

theorem proper_short_same (n c M l size : Int)
    (hn : n=c+M) (hm : 8<=M) (hl : 1<=l)
    (hsize : c+2*(M-2)+2*l<=size) : n+1<size := by omega

-- An all-column path on n+1 vertices has at most one full column,
-- at most two singleton endpoint columns, and one sampled column.
theorem free_singleton_cut (M full sampled endpoints : Int)
    (hm : 8<=M) (hf : full<=1) (hs : sampled<=1)
    (he : endpoints<=2) : 0<M-full-sampled-endpoints := by omega

-- Stronger than the k=n-1 count: two spare units at every large
-- gap when at least one previous anchor is on the cut arm.
theorem large_gap_two (A B g p c G t : Int)
    (hg : 3<=g) (ht : t=(g-1)/2)
    (hc : 1<=c) (hG : c*t<=G) (hBmin : 7<=B)
    (hA : A<=B+1) (hB : B=G+c+g)
    (hmin : p+(p+1)*t<=A) : p+2<=2*G+c := by
  have htpos : 1<=t := by omega
  have hct := Int.mul_le_mul_of_nonneg_left htpos (show 0<=c by omega)
  rw [Int.mul_one] at hct
  have hG2 : 2<=G := by
    by_cases h : G<=1
    · have hce : c=1 := by omega
      rw [hce,Int.one_mul] at hG
      omega
    · omega
  by_cases hp : p+2<=2*G+c
  · exact hp
  · have hm := Int.mul_le_mul_of_nonneg_right (show 2*G+c-1<=p by omega)
        (show 0<=t+1 by omega)
    have hpEq : p*(t+1)+t=p+(p+1)*t := by grind
    have hl := Int.mul_le_mul_of_nonneg_left htpos (show 0<=2*G+c-2 by omega)
    rw [Int.mul_one] at hl
    have heq : (2*G+c-1)*(t+1)-(G+c+t+3)=(2*G+c-2)*t+G-4 := by grind
    omega

theorem short_gap_three (A B p c G : Int)
    (hab : A<=B+1) (hfree : 8<=A-p+B-c)
    (hG : G=B-c-2) : p+3<=2*G+c := by omega

theorem local_positive (s p c G d : Int)
    (hs : -1<=s) (h : p+2<=2*G+c)
    (hlocal : s-p+c+2*G<=d) : 0<d := by omega

theorem untouched_zero (s p f extras d : Int)
    (hs : -1<=s) (hp : 0<=p ∧ p<=1)
    (hsp : p=1 → 0<=s) (_hf : 0<=f) (_hl : 0<=extras)
    (hd : d=s-p+f+extras) (hz : d=0) :
    s-p>=-1 ∧ f+extras<=1 := by omega

-- Optional anchor mates add one deletion-rank unit each, and every
-- component of the blocker graph contains one optional mate.
theorem blocker_rank (s p c G a extras D C : Int)
    (hs : -1<=s) (h : p+2<=2*G+c)
    (hl : 0<=extras) (hD : D=s-p+c+2*G+a+extras)
    (hC : C<=a) : C<D := by omega

-- At the final isolated-gap state every selected double (including
-- an anchor mate) must be paid for by an empty free column.
theorem terminal_balance (M e single double mates : Int)
    (hcols : e+single+double=M)
    (hsize : single+2*double+mates=M) : e=double+mates := by omega

theorem terminal_two_mates (M e single double mates : Int)
    (hcols : e+single+double=M) (hsize : single+2*double+mates=M)
    (hm : 2<=mates) (hd : 0<=double) : 2<=e := by omega

theorem terminal_one_mate (M e single double mates : Int)
    (hcols : e+single+double=M) (hsize : single+2*double+mates=M)
    (hm : mates=1) (hd : 0<=double) (he : e<=1) : e=1 ∧ double=0 := by omega

theorem one_empty_no_mates (M e single double mates : Int)
    (hcols : e+single+double=M) (hsize : single+2*double+mates=M)
    (hm : mates=0) (he : e=1) : double=1 := by omega

theorem persistent_break (breaks repaired : Int)
    (hb : 3<=breaks) (hr : repaired<=2) : 0<breaks-repaired := by omega

-- The rank-two tail is shelled by a perfect elimination order of
-- the forbidden graph. If both incoming pairs are forbidden, its
-- later-neighbor clique property forbids the later pair itself.
theorem peo_exchange (F : Nat → Nat → Prop) (a b c : Nat)
    (hpeo : ∀ x y z, x<y → x<z → F x y → F x z → F y z)
    (hab : a<b) (hac : a<c) (hbc : ¬ F b c) : ¬F a b ∨ ¬F a c := by
  classical
  by_cases hb : F a b
  · right
    intro hc
    exact hbc (hpeo a b c hab hac hb hc)
  · exact Or.inl hb

#print axioms proper_long
#print axioms proper_short_other
#print axioms proper_short_same
#print axioms free_singleton_cut
#print axioms large_gap_two
#print axioms short_gap_three
#print axioms local_positive
#print axioms untouched_zero
#print axioms blocker_rank
#print axioms terminal_balance
#print axioms terminal_two_mates
#print axioms terminal_one_mate
#print axioms one_empty_no_mates
#print axioms persistent_break
#print axioms peo_exchange
end LadderDenseBoundary11
