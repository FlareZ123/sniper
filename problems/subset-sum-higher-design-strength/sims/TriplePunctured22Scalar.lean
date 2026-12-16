import Std

namespace TriplePunctured22Scalar

def bit (b : Bool) : Int := if b then 1 else 0

-- The three singleton events are pairwise disjoint except the first and
-- third at an involutory deleted direction. Their coincidence excludes both
-- doubling events on the allowed ground set.
theorem delta_cap (u v w s t r : Bool)
    (huv : (u && v) = false) (hvw : (v && w) = false)
    (htr : (t && r) = false)
    (huw : (u && w) = true → t = false ∧ r = false) :
    bit u + bit v + bit w + bit s + bit t + bit r ≤ 3 := by
  cases u <;> cases v <;> cases w <;> cases s <;> cases t <;> cases r <;>
    simp_all [bit]

theorem outside_forces_zero_four (q h : Nat) (hq : 4 ≤ q) (hh : 6 ≤ h) :
    1 + 2*q < (q-1)*h - 2 := by
  have hm : (q-1)*6 ≤ (q-1)*h := Nat.mul_le_mul_left (q-1) hh
  omega

theorem outside_forces_zero_two (h : Nat) (hh : 8 ≤ h) :
    5 < h-2 := by omega

theorem inside_q_four_cut (h t : Nat) (hh : 8 ≤ h) (ht : 4*t ≤ h)
    (hc : h-5 ≤ t) : False := by omega

theorem inside_q_two_cut (h t : Nat) (hh : 2*t ≤ h) (hc : h ≤ t+9) : h ≤ 18 := by omega

theorem odd_cut (n t : Nat) (hn : 11 ≤ n) (ht : 3*t ≤ n) : t+5 < n-2 := by omega

theorem uniform_requires_small_q (q d e : Nat) (he : e ≤ 3) (hd : d + q/2 = e) : q ≤ 7 := by omega

#print axioms delta_cap
#print axioms outside_forces_zero_four
#print axioms outside_forces_zero_two
#print axioms inside_q_four_cut
#print axioms inside_q_two_cut
#print axioms odd_cut
#print axioms uniform_requires_small_q

end TriplePunctured22Scalar
