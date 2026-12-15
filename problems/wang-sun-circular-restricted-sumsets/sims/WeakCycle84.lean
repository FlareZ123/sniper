import Std

namespace WeakCycle84

structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def mul (A B : Mat) : Mat :=
  ⟨A.a*B.a+A.b*B.c, A.a*B.b+A.b*B.d,
   A.c*B.a+A.d*B.c, A.c*B.b+A.d*B.d⟩

def det (A : Mat) : Int := A.a*A.d-A.b*A.c

def M (e : Int) : Mat := ⟨e,-1,e*(e-1),-e⟩

theorem det_mul (A B : Mat) : det (mul A B) = det A * det B := by
  simp [det, mul]
  grind

theorem det_M (e : Int) : det (M e) = -e := by
  simp [det, M]
  grind

theorem conjugate_top_left (b c e : Int) :
    (mul (mul (M e) ⟨0,b,c,0⟩) (M e)).a = e*(b*e*(e-1)-c) := by
  simp [mul, M]
  grind

theorem opposite_sign (b c : Int) (h : 0 < -(b*c)) :
    (0 < b ∧ c < 0) ∨ (b < 0 ∧ 0 < c) := by
  have hbc : b*c < 0 := by omega
  by_cases hb : 0 < b
  · left
    refine ⟨hb, ?_⟩
    by_cases hc : c < 0
    · exact hc
    · have hn : 0 ≤ c := by omega
      have hh := Int.mul_nonneg (Int.le_of_lt hb) hn
      omega
  · right
    have hb' : b ≤ 0 := by omega
    have hb0 : b ≠ 0 := by intro hz; simp [hz] at hbc
    have hb'' : b < 0 := by omega
    refine ⟨hb'', ?_⟩
    by_cases hc : 0 < c
    · exact hc
    · have hn : c ≤ 0 := by omega
      have hh := Int.mul_nonneg_of_nonpos_of_nonpos hb' hn
      omega

theorem adjacent_zero_diagonal_impossible (b c e : Int)
    (he : 1 ≤ e) (hdet : 0 < det ⟨0,b,c,0⟩) :
    (mul (mul (M e) ⟨0,b,c,0⟩) (M e)).a ≠ 0 := by
  have h : 0 < -(b*c) := by simpa [det] using hdet
  have ep : 0 < e := by omega
  have em : 0 ≤ e-1 := by omega
  rw [conjugate_top_left]
  rcases opposite_sign b c h with ⟨hb,hc⟩ | ⟨hb,hc⟩
  · have hbe : 0 ≤ b*e := Int.mul_nonneg (Int.le_of_lt hb) (Int.le_of_lt ep)
    have hbee : 0 ≤ b*e*(e-1) := Int.mul_nonneg hbe em
    have hp : 0 < b*e*(e-1)-c := by omega
    exact Int.ne_of_gt (Int.mul_pos ep hp)
  · have hbe : b*e ≤ 0 := Int.mul_nonpos_of_nonpos_of_nonneg (Int.le_of_lt hb) (Int.le_of_lt ep)
    have hbee : b*e*(e-1) ≤ 0 := Int.mul_nonpos_of_nonpos_of_nonneg hbe em
    have hp : b*e*(e-1)-c < 0 := by omega
    exact Int.ne_of_lt (Int.mul_neg_of_pos_of_neg ep hp)

#print axioms det_mul
#print axioms det_M
#print axioms conjugate_top_left
#print axioms adjacent_zero_diagonal_impossible

end WeakCycle84
