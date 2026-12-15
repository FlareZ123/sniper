import Std

/-! Arithmetic separation lemmas for the constructive arbitrary-power
path/cycle multiset arrangements. No arithmetic bound is assumed via
native_decide. The sorted-block allocation and its bijection with
positions are proved in the companion manuscript. -/
namespace SunPower7

private theorem monoMul (a b k : Int) (h : a ≤ b) (hk : 0 ≤ k) :
    a*k ≤ b*k := by
  have hp := Int.mul_nonneg (show 0 ≤ b-a by omega) hk
  have he : (b-a)*k = b*k-a*k := by grind
  omega

/-- Two occurrences in one sorted block of length at most k are
either in one quotient row or cross exactly once. A length-k block
starts at a multiple of k; this excludes a one-column drop. -/
theorem cycle_block_geometry
    (k start len q q' u v : Int)
    (hk : 1 ≤ k) (hc : len ≤ k)
    (hu : 0 ≤ u ∧ u < k) (hv : 0 ≤ v ∧ v < k)
    (hi : start ≤ q*k+u)
    (hij : q*k+u < q'*k+v)
    (hj : q'*k+v < start+len)
    (halign : len = k → ∃ t : Int, start=t*k) :
    (q=q' ∧ u<v) ∨ (q'=q+1 ∧ v+2≤u) := by
  have hq : q ≤ q' := by
    by_cases h : q≤q'
    · exact h
    · have hp := monoMul (q'+1) q k (by omega) (by omega)
      have he : (q'+1)*k=q'*k+k := by grind
      omega
  by_cases heq : q=q'
  · left
    exact ⟨heq, by rw [heq] at hij; omega⟩
  · right
    have hq1 : q'=q+1 := by
      by_cases h : q'=q+1
      · exact h
      · have hp := monoMul (q+2) q' k (by omega) (by omega)
        have he : (q+2)*k=q*k+2*k := by grind
        omega
    have hm : q'*k=q*k+k := by rw [hq1]; grind
    have huv : v+1≤u := by omega
    refine ⟨hq1, ?_⟩
    by_cases h : v+2≤u
    · exact h
    · have hl : len=k := by omega
      have hs : start=q*k+u := by omega
      obtain ⟨t,ht⟩ := halign hl
      by_cases hlt : t≤q
      · have hp := monoMul t q k hlt (by omega)
        omega
      · have hp := monoMul (q+1) t k (by omega) (by omega)
        have he : (q+1)*k=q*k+k := by grind
        omega

def offset (i r : Int) : Int := if i≤r then i else r

private theorem offset_pair (u v r : Int)
    (hu : 0≤u) (hv : 0≤v) (hr : 0≤r) :
    (0≤offset u r ∧ offset u r≤r) ∧
    (0≤offset v r ∧ offset v r≤r) ∧
    (u≤v → offset u r≤offset v r) ∧
    (v≤u → offset v r≤offset u r) := by
  by_cases h1 : u≤r <;> by_cases h2 : v≤r <;>
    simp [offset,h1,h2] <;> omega

def cpos (L r q u : Int) : Int := u*L+offset u r+q

/-- Literal circular separation of two allocated positions: both arcs
have length at least L. The total number of positions is k*L+r. -/
theorem cycle_position_gap
    (k L r start len q q' u v : Int)
    (hk : 1≤k) (hL : 1≤L) (hr : 0≤r ∧ r<k)
    (hc : len≤k)
    (hu : 0≤u ∧ u<k) (hv : 0≤v ∧ v<k)
    (hi : start≤q*k+u)
    (hij : q*k+u<q'*k+v)
    (hj : q'*k+v<start+len)
    (halign : len=k → ∃ t : Int, start=t*k) :
    (L≤cpos L r q' v-cpos L r q u ∧
      cpos L r q' v-cpos L r q u≤k*L+r-L) ∨
    (L≤cpos L r q u-cpos L r q' v ∧
      cpos L r q u-cpos L r q' v≤k*L+r-L) := by
  have hs := cycle_block_geometry k start len q q' u v hk hc hu hv hi hij hj halign
  obtain ⟨ha,hb,hab,hba⟩ := offset_pair u v r hu.1 hv.1 hr.1
  rcases hs with ⟨heq,huv⟩ | ⟨heq,hvu⟩
  · left
    have hp := monoMul (u+1) v L (by omega) (by omega)
    have hupper := monoMul v (u+k-1) L (by omega) (by omega)
    have h1 : (u+1)*L=u*L+L := by grind
    have h2 : (u+k-1)*L=u*L+k*L-L := by grind
    have hm := hab (by omega)
    unfold cpos
    omega
  · right
    have hp := monoMul (v+2) u L (by omega) (by omega)
    have hupper := monoMul u (v+k-1) L (by omega) (by omega)
    have h1 : (v+2)*L=v*L+2*L := by grind
    have h2 : (v+k-1)*L=v*L+k*L-L := by grind
    have hm := hba (by omega)
    unfold cpos
    omega

/-- A column block gives spacing L inside its own column. -/
theorem path_same_column (L u v c : Int)
    (hL : 1≤L) (h : u<v) : L≤(v*L+c)-(u*L+c) := by
  have hp := monoMul (u+1) v L (by omega) (by omega)
  have he : (u+1)*L=u*L+L := by grind
  omega

/-- Crossing a descending-column boundary, including the jump from
long to short columns, cannot produce too-close equal colors. -/
theorem path_cross_gap (k L H a b u v c c' : Int)
    (hL : 1≤L) (hH : k≤H) (hcount : H-a+b≤k)
    (hu : a≤u) (hv : v<b)
    (hsection : c'<c ∨ (H=k+1 ∧ c=0 ∧ c'=L-1)) :
    L≤(u*L+c)-(v*L+c') := by
  rcases hsection with h | ⟨hH',hc,hc'⟩
  · have hp := monoMul (v+1) u L (by omega) (by omega)
    have he : (v+1)*L=v*L+L := by grind
    omega
  · have hp := monoMul (v+2) u L (by omega) (by omega)
    have he : (v+2)*L=v*L+2*L := by grind
    omega

/-- The full-size k+1 blocks of the path construction fit wholly in
the r longer columns, in decreasing multiplicity order. -/
theorem long_column_capacity (k r t : Nat) (ht : t≤r) :
    t*(k+1)≤r*(k+1) := Nat.mul_le_mul_right (k+1) ht

/-- For L=2, the general formulas exactly recover Sun's three bounds
(no natural-number truncation of negative targets). -/
theorem sun_bound_arithmetic (m k : Int) :
    k*2*(m-2)+1 = (2*k)*m-2*(2*k)+1 ∧
    k*2*(m-2)+(m-1)+1 = (2*k+1)*m-2*(2*k+1)+2 ∧
    (k-1)*2*(m-2)+3*(m-3)+1 = (2*k+1)*m-2*(2*k+1)-2 := by grind

#print axioms cycle_block_geometry
#print axioms cycle_position_gap
#print axioms path_same_column
#print axioms path_cross_gap
#print axioms long_column_capacity
#print axioms sun_bound_arithmetic
end SunPower7
