import Std
set_option linter.unusedVariables false
namespace Agent30Dominant

theorem dominant_quota (L M a b : Int) (h : a+b=L+M-3) (ha : b≤a) (hm : M≤L) : b≤L-2 := by omega
theorem exterior_large_quota (L M a b : Int) (h : a+b=L+M-3) (ha : b≤a) (hb : M<b) : b≤L-4 := by omega
theorem interior_reflection (L t d : Int) (ht : 1≤t ∧ t≤L-4) (hd : d≤t) : 1≤L-3-t ∧ L-1-d≥(L-3-t)+2 := by omega
theorem third_hole_left (d k t : Int) (hd : d≥t+2) (hk : 0≤k ∧ k≤1) (ht : 1≤t) : k≤t ∧ t+1≤d-1 := by omega
theorem one_hole_wrap (L b s : Int) (hs : 1≤s ∧ 2*s≤L) (hb : 0≤b ∧ b≤L-2) (hw : L≤b+s) : 0≤b+s-L ∧ b+s-L<b ∧ L-s≤b := by omega
theorem distinguishing_allocation (L b s w : Int) (hs : 1≤s ∧ 2*s≤L) (hw : 1≤w ∧ w≤L-s) (hb : b≤L-2 ∧ L≤b+s) : 0≤b-w ∧ b-w<b ∧ b+s-L≤b-w := by omega
theorem one_exterior_cycle (L s u v M : Int) (hs : 2*s≤L) (hu : L-s<u) (hv : L-s<v) (hm : u+v≤M ∧ M<L) : False := by omega
theorem forbidden_short_low (L b s : Int) (h : L≤b+s) : L-b-1<s := by omega
theorem forbidden_short_high (L M s : Int) (h : L-s<M) : L-M<s := by omega
theorem full_reservoir_deficit (M b d : Int) (hb : b≤M) (hd : 0≤d ∧ d≤b) (h : b≤M-2 ∨ b=M-1 ∧ 1≤d ∨ b=M ∧ 2≤d) : 0≤b-d ∧ b-d≤M-2 := by omega
theorem smallest_allocation (L M b w : Int) (hM : 3≤M) (hb : M-1≤b ∧ b≤L-3) (hw : 1≤w ∧ 2*w≤M) : 1≤b-w ∧ b-w≤L-4 := by omega
theorem high_endpoint (L M a b : Int) (h : a+b=L+M-3) (ha : b≤a) (hb : b=L-2) : M≥b+1 := by omega
theorem endpoint_small_cycle (L M w : Int) (hL : 3≤L) (hM : M≤L) (hw : 1≤w ∧ 2*w≤M) : 0≤L-2-w ∧ L-2-w≤L-3 := by omega
theorem fixed_block_count (L b d k h : Int) (hb : d=b+1) (hk : 0≤k ∧ k<h ∧ h≤d) : 0≤d-(h-k) ∧ d-(h-k)≤b := by omega
theorem compensation_nonboundary (L M : Int) (h : M+2≤L) : L+M≤2*(L-1) := by omega
theorem compensation_boundary (L M b : Int) (h : M≤L ∧ L≤M+1) (hb : b≤L-2) : b≤M-2 ∨ (L=M+1 ∧ b=M-1) := by omega
theorem compensation_count (L M b u : Int) (h : b-(M-2)≤u ∧ u≤b) : 0≤b-u ∧ b-u≤M-2 := by omega

#print axioms dominant_quota
#print axioms exterior_large_quota
#print axioms interior_reflection
#print axioms third_hole_left
#print axioms one_hole_wrap
#print axioms distinguishing_allocation
#print axioms one_exterior_cycle
#print axioms forbidden_short_low
#print axioms forbidden_short_high
#print axioms full_reservoir_deficit
#print axioms smallest_allocation
#print axioms high_endpoint
#print axioms endpoint_small_cycle
#print axioms fixed_block_count
#print axioms compensation_nonboundary
#print axioms compensation_boundary
#print axioms compensation_count
end Agent30Dominant
