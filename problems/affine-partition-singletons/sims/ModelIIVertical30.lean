import Std

namespace ModelIIVertical30

-- All variables here are integer-valued counts.  Write q = 4s and m = 2s.
-- The geometric projection identity gives (4s-1)*w >= k-2s for any
-- positive projected multiplicity w, and >= k for tangents.
theorem strict_weight (s k w : Int) (hs : 4 <= s)
    (hk : 4*s*s+s < k) (hw : k-2*s <= (4*s-1)*w) : s < w := by
  by_cases hh : s < w
  · exact hh
  have h : w <= s := by omega
  have hnon : 0 <= 4*s-1 := by omega
  have hm := Int.mul_le_mul_of_nonneg_left h hnon
  have he : (4*s-1)*s = 4*s*s-s := by grind
  rw [he] at hm
  omega

theorem half_weight (s k w : Int) (hs : 4 <= s)
    (hk : 4*s*s-3*s+1 < k) (hw : k-2*s <= (4*s-1)*w) : s <= w := by
  by_cases hh : s <= w
  · exact hh
  have h' : w <= s-1 := by omega
  have hnon : 0 <= 4*s-1 := by omega
  have hm := Int.mul_le_mul_of_nonneg_left h' hnon
  have he : (4*s-1)*(s-1) = 4*s*s-5*s+1 := by grind
  rw [he] at hm
  omega

theorem endpoint_weight (s w : Int) (hs : 4 <= s)
    (hw : 4*s*s-5*s+1 <= (4*s-1)*w) : s-1 <= w := by
  by_cases hh : s-1 <= w
  · exact hh
  have h' : w <= s-2 := by omega
  have hnon : 0 <= 4*s-1 := by omega
  have hm := Int.mul_le_mul_of_nonneg_left h' hnon
  have he : (4*s-1)*(s-2) = 4*s*s-9*s+2 := by grind
  rw [he] at hm
  omega

theorem high_tangent (s k w : Int) (hs : 4 <= s)
    (hk : 4*s*s-s < k) (hw : k <= (4*s-1)*w) : s < w := by
  by_cases hh : s < w
  · exact hh
  have h : w <= s := by omega
  have hnon : 0 <= 4*s-1 := by omega
  have hm := Int.mul_le_mul_of_nonneg_left h hnon
  have he : (4*s-1)*s = 4*s*s-s := by grind
  rw [he] at hm
  omega

theorem gap_multiple (s k r : Int) (hs : 4 <= s)
    (hlo : 4*s*s-s < k) (hhi : k <= 4*s*s+s)
    (hr : k = 2*s*r) : k = 4*s*s := by
  have hnon : 0 < 2*s := by omega
  have he : 2*s*(2*s) = 4*s*s := by grind
  have lo : 2*s*(2*s-1) < 2*s*r := by
    have hh : 2*s*(2*s-1) = 4*s*s-2*s := by grind
    rw [hh, ← hr]
    omega
  have hi : 2*s*r < 2*s*(2*s+1) := by
    have hh : 2*s*(2*s+1) = 4*s*s+2*s := by grind
    rw [hh, ← hr]
    omega
  have l := (Int.mul_lt_mul_left hnon).mp lo
  have u := (Int.mul_lt_mul_left hnon).mp hi
  have e : r = 2*s := by omega
  rw [hr,e,he]

theorem too_many_low_dirs (s : Int) (hs : 4 <= s) : 8*s < 4*(3*s-1) := by omega

theorem residue_gap (s d : Int) (hs : 4 <= s) (hd : s < d) :
    12*s*s-2*s+d < (4*s-1)*(2*s+d)+2*d := by
  have hh : (4*s-1)*(2*s+d)+2*d-(12*s*s-2*s+d) = 4*s*(d-s) := by grind
  have hp : 0 < 4*s*(d-s) := Int.mul_pos (by omega) (by omega)
  omega

theorem small_residue_gap (s e : Int) (hs : 4 <= s) (he : 0 < e) (he' : e < s-1) :
    12*s*s+e < (4*s-1)*(4*s+e) := by
  have hh : (4*s-1)*(4*s+e)-(12*s*s+e) = 4*s*(s-1)+(4*s-2)*e := by grind
  have hp : 0 < 4*s*(s-1) := Int.mul_pos (by omega) (by omega)
  have hp' : 0 < (4*s-2)*e := Int.mul_pos (by omega) he
  omega

theorem graph_two_small_parity (s D : Int) : 8*D+4 ≠ 8*s := by omega

theorem small_dependency_impossible (q nsec nt L : Int)
    (hn : 2*nsec+nt <= 2*q) (ht : nt <= 4) (hL : L = nsec+nt)
    (hparallel : q+4 <= L) : False := by omega

theorem endpoint_no_s_divisor (s : Int) (hs : 4 <= s) :
    ¬ s ∣ 4*s*s-3*s+1 := by
  intro h
  have hprod : s ∣ 4*s*s-3*s := ⟨4*s-3, by grind⟩
  have hh := Int.dvd_sub h hprod
  have he : (4*s*s-3*s+1)-(4*s*s-3*s) = 1 := by omega
  rw [he] at hh
  have hn := Int.eq_one_of_dvd_one (by omega : 0 <= s) hh
  omega

theorem endpoint_no_m_divisor (s : Int) (hs : 4 <= s) :
    ¬ (2*s) ∣ 4*s*s-3*s+1 := by
  intro h
  apply endpoint_no_s_divisor s hs
  exact Int.dvd_trans ⟨2, by grind⟩ h

theorem endpoint_no_s_plus_one (s : Int) (hs : 4 <= s) (he : s % 2 = 0) :
    ¬ (s+1) ∣ 4*s*s-3*s+1 := by
  intro h
  have hprod : (s+1) ∣ 4*s*s-3*s-7 := ⟨4*s-7, by grind⟩
  have hh := Int.dvd_sub h hprod
  have heq : (4*s*s-3*s+1)-(4*s*s-3*s-7) = 8 := by omega
  rw [heq] at hh
  have hb : s+1 <= 8 := Int.le_of_dvd (by decide : 0 < (8:Int)) hh
  have hs' : s=4 ∨ s=6 := by omega
  rcases hs' with h4|h6
  · subst s
    exact (by decide : ¬ (4+1 : Int) ∣ 8) hh
  · subst s
    exact (by decide : ¬ (6+1 : Int) ∣ 8) hh

#print axioms strict_weight
#print axioms half_weight
#print axioms endpoint_weight
#print axioms high_tangent
#print axioms gap_multiple
#print axioms too_many_low_dirs
#print axioms residue_gap
#print axioms small_residue_gap
#print axioms graph_two_small_parity
#print axioms small_dependency_impossible
#print axioms endpoint_no_s_divisor
#print axioms endpoint_no_m_divisor
#print axioms endpoint_no_s_plus_one
end ModelIIVertical30
