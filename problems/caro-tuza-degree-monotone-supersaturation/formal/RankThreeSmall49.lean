import Lean
namespace RankThreeSmall49

def coeffB (u d : Int) : Int :=
  if u = 0 then d*(d+3)+4 else if u = 1 then d*(d+4)+8 else d*(d+3)+8
def coeffC (u d : Int) : Int :=
  if u = 0 then d*(d+2) else if u = 1 then d*(d+4)+4 else d*(2*d+6)+8
def surplusPoly (u d M : Int) : Int := d*M*M - coeffB u d*M - coeffC u d

theorem offsetQuadratic (d : Int) (hd : 2 <= d ∧ d <= 7) :
    d*d - 9*d + 14 <= 0 := by
  have hp := Int.mul_nonneg (show 0 <= d-2 by omega) (show 0 <= 7-d by omega)
  have he : (d-2)*(7-d) = -(d*d-9*d+14) := by grind
  rw [he] at hp
  omega

theorem coeffBound (u d : Int) (hu : 0 <= u ∧ u <= 2)
    (hd : 2 <= d ∧ d <= 7) : coeffB u d < d*13 := by
  have hq := offsetQuadratic d hd
  rcases hu with ⟨hu0, hu2⟩
  by_cases h0 : u = 0
  · subst u
    simp [coeffB]
    have he : d*13-(d*(d+3)+4) = -(d*d-9*d+14)+d+10 := by grind
    omega
  · by_cases h1 : u = 1
    · subst u
      simp [coeffB]
      have he : d*13-(d*(d+4)+8) = -(d*d-9*d+14)+6 := by grind
      have hpos : 0 < d*13-(d*(d+4)+8) := by omega
      omega
    · have h2 : u = 2 := by omega
      subst u
      simp [coeffB]
      have he : d*13-(d*(d+3)+8) = -(d*d-9*d+14)+d+6 := by grind
      have hpos : 0 < d*13-(d*(d+3)+8) := by omega
      omega

theorem surplusAt14 (u d : Int) (hu : 0 <= u ∧ u <= 2)
    (hd : 2 <= d ∧ d <= 7) : 0 < surplusPoly u d 14 := by
  have hq := offsetQuadratic d hd
  rcases hu with ⟨hu0, hu2⟩
  by_cases h0 : u = 0
  · subst u
    simp [surplusPoly, coeffB, coeffC]
    have he : d*14*14-(d*(d+3)+4)*14-d*(d+2) =
        -15*(d*d-9*d+14)+(17*d+154) := by grind
    have hn : 0 <= -(d*d-9*d+14) := by omega
    have hp := Int.mul_nonneg (show 0 <= 15 by omega) hn
    omega
  · by_cases h1 : u = 1
    · subst u
      simp [surplusPoly, coeffB, coeffC]
      have he : d*14*14-(d*(d+4)+8)*14-(d*(d+4)+4) =
          -15*(d*d-9*d+14)+(d+94) := by grind
      have hn : 0 <= -(d*d-9*d+14) := by omega
      have hp := Int.mul_nonneg (show 0 <= 15 by omega) hn
      omega
    · have h2 : u = 2 := by omega
      subst u
      simp [surplusPoly, coeffB, coeffC]
      have he : d*14*14-(d*(d+3)+8)*14-(2*d*(d+3)+8) =
          -16*(d*d-9*d+14)+(4*d+104) := by grind
      have hn : 0 <= -(d*d-9*d+14) := by omega
      have hp := Int.mul_nonneg (show 0 <= 16 by omega) hn
      have hpos : 0 < d*14*14-(d*(d+3)+8)*14-(2*d*(d+3)+8) := by
        rw [he]
        omega
      have hEq : 2*d*(d+3)+8 = d*(2*d+6)+8 := by grind
      omega

theorem surplusPositive (u d M : Int) (hu : 0 <= u ∧ u <= 2)
    (hd : 2 <= d ∧ d <= 7) (hM : 14 <= M) :
    0 < surplusPoly u d M := by
  have hbase := surplusAt14 u d hu hd
  have hb := coeffBound u d hu hd
  have hdpos : 0 < d := by omega
  have hfactor : surplusPoly u d M - surplusPoly u d 14 =
      (M-14)*(d*(M+14)-coeffB u d) := by
    simp [surplusPoly]
    grind
  have hM14 : 28 <= M+14 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hM14 (show 0 <= d by omega)
  have hstep : d*13 < d*28 := by exact Int.mul_lt_mul_of_pos_left (by omega) hdpos
  have hlarge : d*13 < d*(M+14) := by omega
  have hfactorpos : 0 <= (M-14)*(d*(M+14)-coeffB u d) := by
    apply Int.mul_nonneg
    · omega
    · omega
  have hsum : surplusPoly u d M = surplusPoly u d 14 +
      (M-14)*(d*(M+14)-coeffB u d) := by omega
  rw [hsum]
  omega

theorem surplusAt13Except (u d : Int) (hu : 0 <= u ∧ u <= 2)
    (hd : 2 <= d ∧ d <= 7) (hExcept : ¬ (u = 1 ∧ d = 7)) :
    0 < surplusPoly u d 13 := by
  have hq := offsetQuadratic d hd
  rcases hu with ⟨hu0, hu2⟩
  by_cases h0 : u = 0
  · subst u
    simp [surplusPoly, coeffB, coeffC]
    have he : d*13*13-(d*(d+3)+4)*13-d*(d+2) =
        -14*(d*d-9*d+14)+(2*d+144) := by grind
    have hpos : 0 < d*13*13-(d*(d+3)+4)*13-d*(d+2) := by
      rw [he]
      have hn : 0 <= -(d*d-9*d+14) := by omega
      have hp := Int.mul_nonneg (show 0 <= 14 by omega) hn
      omega
    omega
  · by_cases h1 : u = 1
    · subst u
      have hd6 : d <= 6 := by omega
      simp [surplusPoly, coeffB, coeffC]
      have he : d*13*13-(d*(d+4)+8)*13-(d*(d+4)+4) =
          -14*(d*d-9*d+14)+(88-13*d) := by grind
      have hpos : 0 < d*13*13-(d*(d+4)+8)*13-(d*(d+4)+4) := by
        rw [he]
        have hn : 0 <= -(d*d-9*d+14) := by omega
        have hp := Int.mul_nonneg (show 0 <= 14 by omega) hn
        omega
      omega
    · have h2 : u = 2 := by omega
      subst u
      simp [surplusPoly, coeffB, coeffC]
      have he : d*13*13-(d*(d+3)+8)*13-(2*d*(d+3)+8) =
          -15*(d*d-9*d+14)+(98-11*d) := by grind
      have hpos : 0 < d*13*13-(d*(d+3)+8)*13-(2*d*(d+3)+8) := by
        rw [he]
        have hn : 0 <= -(d*d-9*d+14) := by omega
        have hp := Int.mul_nonneg (show 0 <= 15 by omega) hn
        omega
      have hEq : 2*d*(d+3)+8 = d*(2*d+6)+8 := by grind
      omega

theorem surplusExceptional13 : surplusPoly 1 7 13 = -3 := by decide
theorem m14CounterexampleArithmetic :
    13*14 + 13*16 + 14*16 + 2 = 616 ∧
    2*14*13 = 364 ∧ 2*14*16 = 448 ∧ 364 < 448 := by decide

end RankThreeSmall49
