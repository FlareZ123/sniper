import Std

namespace ShiftedTame

theorem two_shifts (n H U k m : Int) (hn : 0 < n) (_hH : 0 <= H) (hU : 0 <= U)
    (hbig : H+U < n) (hklo : -H <= k) (hkhi : k <= H)
    (hlo : 0 <= m*n+k) (hhi : m*n+k <= n+U) : m=0 ∨ m=1 := by
  by_cases hm : m < 0
  · have hh := Int.mul_le_mul_of_nonneg_right (show m <= -1 by omega) (show 0 <= n by omega)
    simp at hh
    omega
  · by_cases hm2 : 2 <= m
    · have hh := Int.mul_le_mul_of_nonneg_right hm2 (show 0 <= n by omega)
      omega
    · omega

theorem interior_deletion (C q r d L W lam : Int)
    (hC : 1 <= C) (hr : 0 <= r ∧ r < C) (_hd : 1 <= d)
    (hL : q-2*d <= L)
    (hW : W <= C*q+r-C*(C+2*d+4))
    (hlam : C*lam <= W+C*(C-1)) : lam <= L-2 := by
  by_cases hh : lam <= L-2
  · exact hh
  · have hmul := Int.mul_le_mul_of_nonneg_left (show q-2*d-1 <= lam by omega) (show 0 <= C by omega)
    simp only [Int.mul_sub,Int.mul_add,Int.mul_one] at hmul hW hlam
    have H : C*(2*d)=2*(C*d) := by grind
    rw [H] at hmul hW
    omega

theorem length_difference (n C B d L L' W W' : Int)
    (hn : 0 < n) (hd : 0 <= d) (hB : C*B <= n)
    (hCL : C*L <= n+C*B) (hW : W <= C*L) (hW' : 0 <= W')
    (heq : n*(L'-L)=d*(W-W')) : L' <= L+2*d := by
  by_cases h : L' <= L+2*d
  · exact h
  · have hm := Int.mul_le_mul_of_nonneg_left (show 2*d+1 <= L'-L by omega) (show 0 <= n by omega)
    have hb := Int.mul_le_mul_of_nonneg_left (show W-W' <= n+n by omega) hd
    simp only [Int.mul_add,Int.mul_one] at hm hb
    have hh : n*(2*d)=d*n+d*n := by grind
    rw [hh] at hm
    omega

#print axioms two_shifts
#print axioms interior_deletion
#print axioms length_difference
end ShiftedTame
