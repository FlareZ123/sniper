import Lean

namespace EvenHeightAlternatingClosure94

theorem integer_pair_cancels_of_small_sum (x y : Int)
    (hlo : -1 < x + y) (hhi : x + y < 1) : x + y = 0 := by
  omega

theorem alternating_second_difference (x y z : Int)
    (hxy : y = -x) (hyz : z = -y) :
    z - 2 * y + x = 4 * x := by
  omega

theorem alternating_mode_zero (x y z : Int)
    (hxy : y = -x) (hyz : z = -y)
    (hlo : -4 < z - 2 * y + x)
    (hhi : z - 2 * y + x < 4) : x = 0 := by
  have h := alternating_second_difference x y z hxy hyz
  omega

theorem top_alternating_mode_zero
    (zPrev zNow zPrev' zNow' q p K K' D : Int)
    (hsum : (zPrev - zPrev') + (zNow - zNow') = 0)
    (hH : 0 < zPrev + zNow - 2 * q)
    (hK : K = (zPrev - zNow) * (zPrev + zNow - 2 * q) - p ^ 2)
    (hK' : K' = (zPrev' - zNow') * (zPrev' + zNow' - 2 * q) - p ^ 2)
    (hbandLo : -D <= K - K')
    (hbandHi : K - K' <= D)
    (hlarge : D < 2 * (zPrev + zNow - 2 * q)) :
    zPrev = zPrev' ∧ zNow = zNow' := by
  let e := zPrev - zPrev'
  have hx : (zPrev - zNow) - (zPrev' - zNow') = 2 * e := by
    dsimp [e]
    omega
  let H := zPrev + zNow - 2 * q
  have hHpos : 0 < H := by dsimp [H]; exact hH
  have hH' : zPrev' + zNow' - 2 * q = H := by dsimp [H]; omega
  let X := zPrev - zNow
  let X' := zPrev' - zNow'
  have hcancel : (X * H - p ^ 2) - (X' * H - p ^ 2) = X * H - X' * H := by omega
  have hmass : K - K' = 2 * (e * H) := by
    calc
      K - K' = (X * H - p ^ 2) - (X' * H - p ^ 2) := by
        dsimp [X, X', H]
        rw [hK, hK', hH']
      _ = X * H - X' * H := hcancel
      _ = (X - X') * H := by rw [← Int.sub_mul]
      _ = 2 * (e * H) := by
        have hx' : X - X' = 2 * e := by dsimp [X, X']; exact hx
        rw [hx', Int.mul_assoc]
  have he : e = 0 := by
    by_cases he0 : e = 0
    · exact he0
    · have hpos : e >= 1 ∨ e <= -1 := by omega
      rcases hpos with hp | hn
      · have hmul1 : H <= e * H := by
          simpa using (Int.mul_le_mul_of_nonneg_right hp (show 0 <= H by omega))
        have hmul : 2 * H <= 2 * (e * H) :=
          Int.mul_le_mul_of_nonneg_left (a := H) (b := e * H) (c := 2) hmul1 (by omega)
        have hfalse : False := by omega
        exact False.elim hfalse
      · have hmul1 : e * H <= -H := by
          simpa using (Int.mul_le_mul_of_nonneg_right hn (show 0 <= H by omega))
        have hmul : 2 * (e * H) <= -2 * H := by
          have hh := Int.mul_le_mul_of_nonneg_left (a := e * H) (b := -H) (c := 2) hmul1 (by omega)
          calc
            2 * (e * H) <= 2 * (-H) := hh
            _ = -2 * H := by rw [Int.mul_neg, Int.neg_mul_eq_neg_mul]
        have hfalse : False := by omega
        exact False.elim hfalse
  constructor <;> dsimp [e] at he <;> omega

theorem mass_band_difference (A D K K' : Int)
    (hKlo : A <= K) (hKhi : K <= A + D)
    (hKlo' : A <= K') (hKhi' : K' <= A + D) :
    -D <= K - K' ∧ K - K' <= D := by
  omega

theorem top_height_large_of_mass_width
    (A D X H p Xmax : Int)
    (hH : 0 < H) (hXmax : 0 < Xmax)
    (hXbound : X <= Xmax)
    (hMass : A <= X * H - p ^ 2)
    (hScale : D * Xmax < 2 * A) :
    D < 2 * H := by
  have hp2 : 0 <= p ^ 2 := Int.sq_nonneg p
  have hA_XH : A <= X * H := by omega
  have hXH : X * H <= Xmax * H :=
    Int.mul_le_mul_of_nonneg_right hXbound (by omega)
  have hA_XmaxH : A <= Xmax * H := by omega
  have hscaled : D * Xmax < 2 * (Xmax * H) := by
    calc
      D * Xmax < 2 * A := hScale
      _ <= 2 * (Xmax * H) :=
        Int.mul_le_mul_of_nonneg_left hA_XmaxH (by omega)
  by_cases hlt : D < 2 * H
  · exact hlt
  · have hnot : 2 * H <= D := by omega
    have hmul : (2 * H) * Xmax <= D * Xmax :=
      Int.mul_le_mul_of_nonneg_right hnot (by omega)
    have hcomm : (2 * H) * Xmax = 2 * (Xmax * H) := by
      calc
        (2 * H) * Xmax = 2 * (H * Xmax) := by rw [Int.mul_assoc]
        _ = 2 * (Xmax * H) := by rw [Int.mul_comm H Xmax]
    omega

#print axioms EvenHeightAlternatingClosure94.top_alternating_mode_zero
#print axioms EvenHeightAlternatingClosure94.top_height_large_of_mass_width
#print axioms EvenHeightAlternatingClosure94.alternating_mode_zero
