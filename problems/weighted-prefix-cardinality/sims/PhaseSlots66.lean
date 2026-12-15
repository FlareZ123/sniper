import Std

namespace PhaseSlots66

theorem same_residue_gap (m a b : Nat) (he : a % m = b % m)
    (hab : a < b) : a+m <= b := by
  have ha := Nat.mod_add_div a m
  have hb := Nat.mod_add_div b m
  have hdiv : a/m+1 <= b/m := by
    by_cases h : b/m <= a/m
    · have hmul := Nat.mul_le_mul_left m h
      omega
    · omega
  have hmul := Nat.mul_le_mul_left m hdiv
  rw [Nat.mul_add, Nat.mul_one] at hmul
  omega

/-- The highest slot of a fixed residue below a cutoff. -/
theorem top_slot (m S T r e u j i : Nat)
    (_hm : 0 < m) (_hr : r < m) (_he : e < m)
    (hT : T % m = r) (ht : T <= S)
    (hu : u % m = e) (_hcut : u <= S - r)
    (hbig : S - T < u + m)
    (hij : i % m = r) (hi : i + u <= S)
    (hje : j % m = e) (hj : T + j <= S) :
    i <= T ∧ j <= u := by
  have htu : T + u + m > S := by omega
  constructor
  · by_cases h : i <= T
    · exact h
    · have hgap := same_residue_gap m T i (hT.trans hij.symm) (show T < i by omega)
      omega
  · by_cases h : j <= u
    · exact h
    · have hgap := same_residue_gap m u j (hu.trans hje.symm) (show u < j by omega)
      omega

/-- For an odd leading exponent, the available phase slots total A-1. -/
theorem two_phase_total (i j : Nat) (hi : i % 2 = 1) :
    (i - 1) / 2 + j / 2 + (i+j+(j%2)-1)/2 = i+j-1 := by
  omega

/-- A rank-two tag at slot k fits its prescribed a-degree. -/
theorem tag_degree (s k : Nat) (hk : k <= s) (hpos : 1 <= k) :
    1+(k-1)+(s-k)=s := by omega

/-- A general slot (r,t) fits and avoids the two pure marker paths. -/
theorem general_tag_degree (m r t s : Nat)
    (hr : 0 < r) (hrm : r < m) (hs : r+t <= s) :
    r+t+(s-r-t)=s ∧ r < m ∧ 0 < r := by omega

#print axioms same_residue_gap
#print axioms top_slot
#print axioms two_phase_total
#print axioms tag_degree
#print axioms general_tag_degree
end PhaseSlots66
