import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace A1Sextic

-- The 28 homogeneous degree-six integer coefficients.
structure Sextic where
  c006 : Int
  c015 : Int
  c024 : Int
  c033 : Int
  c042 : Int
  c051 : Int
  c060 : Int
  c105 : Int
  c114 : Int
  c123 : Int
  c132 : Int
  c141 : Int
  c150 : Int
  c204 : Int
  c213 : Int
  c222 : Int
  c231 : Int
  c240 : Int
  c303 : Int
  c312 : Int
  c321 : Int
  c330 : Int
  c402 : Int
  c411 : Int
  c420 : Int
  c501 : Int
  c510 : Int
  c600 : Int

def eval (c : Sextic) (a b z : Int) : Int :=
  c.c006*(z^6) +
  c.c015*(b^1*z^5) +
  c.c024*(b^2*z^4) +
  c.c033*(b^3*z^3) +
  c.c042*(b^4*z^2) +
  c.c051*(b^5*z^1) +
  c.c060*(b^6) +
  c.c105*(a^1*z^5) +
  c.c114*(a^1*b^1*z^4) +
  c.c123*(a^1*b^2*z^3) +
  c.c132*(a^1*b^3*z^2) +
  c.c141*(a^1*b^4*z^1) +
  c.c150*(a^1*b^5) +
  c.c204*(a^2*z^4) +
  c.c213*(a^2*b^1*z^3) +
  c.c222*(a^2*b^2*z^2) +
  c.c231*(a^2*b^3*z^1) +
  c.c240*(a^2*b^4) +
  c.c303*(a^3*z^3) +
  c.c312*(a^3*b^1*z^2) +
  c.c321*(a^3*b^2*z^1) +
  c.c330*(a^3*b^3) +
  c.c402*(a^4*z^2) +
  c.c411*(a^4*b^1*z^1) +
  c.c420*(a^4*b^2) +
  c.c501*(a^5*z^1) +
  c.c510*(a^5*b^1) +
  c.c600*(a^6)

def coeffs (c : Sextic) : List Int := [c.c006, c.c015, c.c024, c.c033, c.c042, c.c051, c.c060, c.c105, c.c114, c.c123, c.c132, c.c141, c.c150, c.c204, c.c213, c.c222, c.c231, c.c240, c.c303, c.c312, c.c321, c.c330, c.c402, c.c411, c.c420, c.c501, c.c510, c.c600]
def positive (c : Sextic) : Bool := (coeffs c).all (fun x => decide (0 < x))

theorem allPos (c : Sextic) (h : positive c = true) (a b z : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hz : 0 ≤ z) (hn : 0 < a ∨ 0 < b ∨ 0 < z) : 0 < eval c a b z := by
  unfold positive at h
  have hpos := List.all_eq_true.mp h
  have hc006 : 0 < c.c006 := by
    have h0 := hpos c.c006 (by simp [coeffs])
    simpa using h0
  have hc015 : 0 < c.c015 := by
    have h0 := hpos c.c015 (by simp [coeffs])
    simpa using h0
  have hc024 : 0 < c.c024 := by
    have h0 := hpos c.c024 (by simp [coeffs])
    simpa using h0
  have hc033 : 0 < c.c033 := by
    have h0 := hpos c.c033 (by simp [coeffs])
    simpa using h0
  have hc042 : 0 < c.c042 := by
    have h0 := hpos c.c042 (by simp [coeffs])
    simpa using h0
  have hc051 : 0 < c.c051 := by
    have h0 := hpos c.c051 (by simp [coeffs])
    simpa using h0
  have hc060 : 0 < c.c060 := by
    have h0 := hpos c.c060 (by simp [coeffs])
    simpa using h0
  have hc105 : 0 < c.c105 := by
    have h0 := hpos c.c105 (by simp [coeffs])
    simpa using h0
  have hc114 : 0 < c.c114 := by
    have h0 := hpos c.c114 (by simp [coeffs])
    simpa using h0
  have hc123 : 0 < c.c123 := by
    have h0 := hpos c.c123 (by simp [coeffs])
    simpa using h0
  have hc132 : 0 < c.c132 := by
    have h0 := hpos c.c132 (by simp [coeffs])
    simpa using h0
  have hc141 : 0 < c.c141 := by
    have h0 := hpos c.c141 (by simp [coeffs])
    simpa using h0
  have hc150 : 0 < c.c150 := by
    have h0 := hpos c.c150 (by simp [coeffs])
    simpa using h0
  have hc204 : 0 < c.c204 := by
    have h0 := hpos c.c204 (by simp [coeffs])
    simpa using h0
  have hc213 : 0 < c.c213 := by
    have h0 := hpos c.c213 (by simp [coeffs])
    simpa using h0
  have hc222 : 0 < c.c222 := by
    have h0 := hpos c.c222 (by simp [coeffs])
    simpa using h0
  have hc231 : 0 < c.c231 := by
    have h0 := hpos c.c231 (by simp [coeffs])
    simpa using h0
  have hc240 : 0 < c.c240 := by
    have h0 := hpos c.c240 (by simp [coeffs])
    simpa using h0
  have hc303 : 0 < c.c303 := by
    have h0 := hpos c.c303 (by simp [coeffs])
    simpa using h0
  have hc312 : 0 < c.c312 := by
    have h0 := hpos c.c312 (by simp [coeffs])
    simpa using h0
  have hc321 : 0 < c.c321 := by
    have h0 := hpos c.c321 (by simp [coeffs])
    simpa using h0
  have hc330 : 0 < c.c330 := by
    have h0 := hpos c.c330 (by simp [coeffs])
    simpa using h0
  have hc402 : 0 < c.c402 := by
    have h0 := hpos c.c402 (by simp [coeffs])
    simpa using h0
  have hc411 : 0 < c.c411 := by
    have h0 := hpos c.c411 (by simp [coeffs])
    simpa using h0
  have hc420 : 0 < c.c420 := by
    have h0 := hpos c.c420 (by simp [coeffs])
    simpa using h0
  have hc501 : 0 < c.c501 := by
    have h0 := hpos c.c501 (by simp [coeffs])
    simpa using h0
  have hc510 : 0 < c.c510 := by
    have h0 := hpos c.c510 (by simp [coeffs])
    simpa using h0
  have hc600 : 0 < c.c600 := by
    have h0 := hpos c.c600 (by simp [coeffs])
    simpa using h0
  have nc006 : 0 ≤ c.c006*(z^6) := Int.mul_nonneg (Int.le_of_lt hc006) (Int.pow_nonneg hz : 0 ≤ z^6)
  have nc015 : 0 ≤ c.c015*(b^1*z^5) := Int.mul_nonneg (Int.le_of_lt hc015) (Int.mul_nonneg (Int.pow_nonneg hb : 0 ≤ b^1) (Int.pow_nonneg hz : 0 ≤ z^5))
  have nc024 : 0 ≤ c.c024*(b^2*z^4) := Int.mul_nonneg (Int.le_of_lt hc024) (Int.mul_nonneg (Int.pow_nonneg hb : 0 ≤ b^2) (Int.pow_nonneg hz : 0 ≤ z^4))
  have nc033 : 0 ≤ c.c033*(b^3*z^3) := Int.mul_nonneg (Int.le_of_lt hc033) (Int.mul_nonneg (Int.pow_nonneg hb : 0 ≤ b^3) (Int.pow_nonneg hz : 0 ≤ z^3))
  have nc042 : 0 ≤ c.c042*(b^4*z^2) := Int.mul_nonneg (Int.le_of_lt hc042) (Int.mul_nonneg (Int.pow_nonneg hb : 0 ≤ b^4) (Int.pow_nonneg hz : 0 ≤ z^2))
  have nc051 : 0 ≤ c.c051*(b^5*z^1) := Int.mul_nonneg (Int.le_of_lt hc051) (Int.mul_nonneg (Int.pow_nonneg hb : 0 ≤ b^5) (Int.pow_nonneg hz : 0 ≤ z^1))
  have nc060 : 0 ≤ c.c060*(b^6) := Int.mul_nonneg (Int.le_of_lt hc060) (Int.pow_nonneg hb : 0 ≤ b^6)
  have nc105 : 0 ≤ c.c105*(a^1*z^5) := Int.mul_nonneg (Int.le_of_lt hc105) (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^1) (Int.pow_nonneg hz : 0 ≤ z^5))
  have nc114 : 0 ≤ c.c114*(a^1*b^1*z^4) := Int.mul_nonneg (Int.le_of_lt hc114) (Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^1) (Int.pow_nonneg hb : 0 ≤ b^1)) (Int.pow_nonneg hz : 0 ≤ z^4))
  have nc123 : 0 ≤ c.c123*(a^1*b^2*z^3) := Int.mul_nonneg (Int.le_of_lt hc123) (Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^1) (Int.pow_nonneg hb : 0 ≤ b^2)) (Int.pow_nonneg hz : 0 ≤ z^3))
  have nc132 : 0 ≤ c.c132*(a^1*b^3*z^2) := Int.mul_nonneg (Int.le_of_lt hc132) (Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^1) (Int.pow_nonneg hb : 0 ≤ b^3)) (Int.pow_nonneg hz : 0 ≤ z^2))
  have nc141 : 0 ≤ c.c141*(a^1*b^4*z^1) := Int.mul_nonneg (Int.le_of_lt hc141) (Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^1) (Int.pow_nonneg hb : 0 ≤ b^4)) (Int.pow_nonneg hz : 0 ≤ z^1))
  have nc150 : 0 ≤ c.c150*(a^1*b^5) := Int.mul_nonneg (Int.le_of_lt hc150) (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^1) (Int.pow_nonneg hb : 0 ≤ b^5))
  have nc204 : 0 ≤ c.c204*(a^2*z^4) := Int.mul_nonneg (Int.le_of_lt hc204) (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^2) (Int.pow_nonneg hz : 0 ≤ z^4))
  have nc213 : 0 ≤ c.c213*(a^2*b^1*z^3) := Int.mul_nonneg (Int.le_of_lt hc213) (Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^2) (Int.pow_nonneg hb : 0 ≤ b^1)) (Int.pow_nonneg hz : 0 ≤ z^3))
  have nc222 : 0 ≤ c.c222*(a^2*b^2*z^2) := Int.mul_nonneg (Int.le_of_lt hc222) (Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^2) (Int.pow_nonneg hb : 0 ≤ b^2)) (Int.pow_nonneg hz : 0 ≤ z^2))
  have nc231 : 0 ≤ c.c231*(a^2*b^3*z^1) := Int.mul_nonneg (Int.le_of_lt hc231) (Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^2) (Int.pow_nonneg hb : 0 ≤ b^3)) (Int.pow_nonneg hz : 0 ≤ z^1))
  have nc240 : 0 ≤ c.c240*(a^2*b^4) := Int.mul_nonneg (Int.le_of_lt hc240) (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^2) (Int.pow_nonneg hb : 0 ≤ b^4))
  have nc303 : 0 ≤ c.c303*(a^3*z^3) := Int.mul_nonneg (Int.le_of_lt hc303) (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^3) (Int.pow_nonneg hz : 0 ≤ z^3))
  have nc312 : 0 ≤ c.c312*(a^3*b^1*z^2) := Int.mul_nonneg (Int.le_of_lt hc312) (Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^3) (Int.pow_nonneg hb : 0 ≤ b^1)) (Int.pow_nonneg hz : 0 ≤ z^2))
  have nc321 : 0 ≤ c.c321*(a^3*b^2*z^1) := Int.mul_nonneg (Int.le_of_lt hc321) (Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^3) (Int.pow_nonneg hb : 0 ≤ b^2)) (Int.pow_nonneg hz : 0 ≤ z^1))
  have nc330 : 0 ≤ c.c330*(a^3*b^3) := Int.mul_nonneg (Int.le_of_lt hc330) (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^3) (Int.pow_nonneg hb : 0 ≤ b^3))
  have nc402 : 0 ≤ c.c402*(a^4*z^2) := Int.mul_nonneg (Int.le_of_lt hc402) (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^4) (Int.pow_nonneg hz : 0 ≤ z^2))
  have nc411 : 0 ≤ c.c411*(a^4*b^1*z^1) := Int.mul_nonneg (Int.le_of_lt hc411) (Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^4) (Int.pow_nonneg hb : 0 ≤ b^1)) (Int.pow_nonneg hz : 0 ≤ z^1))
  have nc420 : 0 ≤ c.c420*(a^4*b^2) := Int.mul_nonneg (Int.le_of_lt hc420) (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^4) (Int.pow_nonneg hb : 0 ≤ b^2))
  have nc501 : 0 ≤ c.c501*(a^5*z^1) := Int.mul_nonneg (Int.le_of_lt hc501) (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^5) (Int.pow_nonneg hz : 0 ≤ z^1))
  have nc510 : 0 ≤ c.c510*(a^5*b^1) := Int.mul_nonneg (Int.le_of_lt hc510) (Int.mul_nonneg (Int.pow_nonneg ha : 0 ≤ a^5) (Int.pow_nonneg hb : 0 ≤ b^1))
  have nc600 : 0 ≤ c.c600*(a^6) := Int.mul_nonneg (Int.le_of_lt hc600) (Int.pow_nonneg ha : 0 ≤ a^6)
  unfold eval
  rcases hn with ha0 | hb0 | hz0
  · have hp : 0 < c.c600*a^6 := Int.mul_pos hc600 (Int.pow_pos ha0)
    omega
  · have hp : 0 < c.c060*b^6 := Int.mul_pos hc060 (Int.pow_pos hb0)
    omega
  · have hp : 0 < c.c006*z^6 := Int.mul_pos hc006 (Int.pow_pos hz0)
    omega

def trans01 (c : Sextic) : Sextic :=
  ⟨64*c.c006,
   32*c.c015 + 32*c.c105,
   16*c.c024 + 16*c.c114 + 16*c.c204,
   8*c.c033 + 8*c.c123 + 8*c.c213 + 8*c.c303,
   4*c.c042 + 4*c.c132 + 4*c.c222 + 4*c.c312 + 4*c.c402,
   2*c.c051 + 2*c.c141 + 2*c.c231 + 2*c.c321 + 2*c.c411 + 2*c.c501,
   1*c.c060 + 1*c.c150 + 1*c.c240 + 1*c.c330 + 1*c.c420 + 1*c.c510 + 1*c.c600,
   64*c.c105,
   32*c.c114 + 64*c.c204,
   16*c.c123 + 32*c.c213 + 48*c.c303,
   8*c.c132 + 16*c.c222 + 24*c.c312 + 32*c.c402,
   4*c.c141 + 8*c.c231 + 12*c.c321 + 16*c.c411 + 20*c.c501,
   2*c.c150 + 4*c.c240 + 6*c.c330 + 8*c.c420 + 10*c.c510 + 12*c.c600,
   64*c.c204,
   32*c.c213 + 96*c.c303,
   16*c.c222 + 48*c.c312 + 96*c.c402,
   8*c.c231 + 24*c.c321 + 48*c.c411 + 80*c.c501,
   4*c.c240 + 12*c.c330 + 24*c.c420 + 40*c.c510 + 60*c.c600,
   64*c.c303,
   32*c.c312 + 128*c.c402,
   16*c.c321 + 64*c.c411 + 160*c.c501,
   8*c.c330 + 32*c.c420 + 80*c.c510 + 160*c.c600,
   64*c.c402,
   32*c.c411 + 160*c.c501,
   16*c.c420 + 80*c.c510 + 240*c.c600,
   64*c.c501,
   32*c.c510 + 192*c.c600,
   64*c.c600⟩
theorem trans01_eval (c : Sextic) (a b z : Int) :
    eval (trans01 c) a b z = eval c (2*a+b) (b) (2*z) := by
  simp only [eval, trans01]
  grind

def trans02 (c : Sextic) : Sextic :=
  ⟨1*c.c006 + 1*c.c105 + 1*c.c204 + 1*c.c303 + 1*c.c402 + 1*c.c501 + 1*c.c600,
   2*c.c015 + 2*c.c114 + 2*c.c213 + 2*c.c312 + 2*c.c411 + 2*c.c510,
   4*c.c024 + 4*c.c123 + 4*c.c222 + 4*c.c321 + 4*c.c420,
   8*c.c033 + 8*c.c132 + 8*c.c231 + 8*c.c330,
   16*c.c042 + 16*c.c141 + 16*c.c240,
   32*c.c051 + 32*c.c150,
   64*c.c060,
   2*c.c105 + 4*c.c204 + 6*c.c303 + 8*c.c402 + 10*c.c501 + 12*c.c600,
   4*c.c114 + 8*c.c213 + 12*c.c312 + 16*c.c411 + 20*c.c510,
   8*c.c123 + 16*c.c222 + 24*c.c321 + 32*c.c420,
   16*c.c132 + 32*c.c231 + 48*c.c330,
   32*c.c141 + 64*c.c240,
   64*c.c150,
   4*c.c204 + 12*c.c303 + 24*c.c402 + 40*c.c501 + 60*c.c600,
   8*c.c213 + 24*c.c312 + 48*c.c411 + 80*c.c510,
   16*c.c222 + 48*c.c321 + 96*c.c420,
   32*c.c231 + 96*c.c330,
   64*c.c240,
   8*c.c303 + 32*c.c402 + 80*c.c501 + 160*c.c600,
   16*c.c312 + 64*c.c411 + 160*c.c510,
   32*c.c321 + 128*c.c420,
   64*c.c330,
   16*c.c402 + 80*c.c501 + 240*c.c600,
   32*c.c411 + 160*c.c510,
   64*c.c420,
   32*c.c501 + 192*c.c600,
   64*c.c510,
   64*c.c600⟩
theorem trans02_eval (c : Sextic) (a b z : Int) :
    eval (trans02 c) a b z = eval c (2*a+z) (2*b) (z) := by
  simp only [eval, trans02]
  grind

def trans10 (c : Sextic) : Sextic :=
  ⟨64*c.c006,
   64*c.c015,
   64*c.c024,
   64*c.c033,
   64*c.c042,
   64*c.c051,
   64*c.c060,
   32*c.c015 + 32*c.c105,
   64*c.c024 + 32*c.c114,
   96*c.c033 + 32*c.c123,
   128*c.c042 + 32*c.c132,
   160*c.c051 + 32*c.c141,
   192*c.c060 + 32*c.c150,
   16*c.c024 + 16*c.c114 + 16*c.c204,
   48*c.c033 + 32*c.c123 + 16*c.c213,
   96*c.c042 + 48*c.c132 + 16*c.c222,
   160*c.c051 + 64*c.c141 + 16*c.c231,
   240*c.c060 + 80*c.c150 + 16*c.c240,
   8*c.c033 + 8*c.c123 + 8*c.c213 + 8*c.c303,
   32*c.c042 + 24*c.c132 + 16*c.c222 + 8*c.c312,
   80*c.c051 + 48*c.c141 + 24*c.c231 + 8*c.c321,
   160*c.c060 + 80*c.c150 + 32*c.c240 + 8*c.c330,
   4*c.c042 + 4*c.c132 + 4*c.c222 + 4*c.c312 + 4*c.c402,
   20*c.c051 + 16*c.c141 + 12*c.c231 + 8*c.c321 + 4*c.c411,
   60*c.c060 + 40*c.c150 + 24*c.c240 + 12*c.c330 + 4*c.c420,
   2*c.c051 + 2*c.c141 + 2*c.c231 + 2*c.c321 + 2*c.c411 + 2*c.c501,
   12*c.c060 + 10*c.c150 + 8*c.c240 + 6*c.c330 + 4*c.c420 + 2*c.c510,
   1*c.c060 + 1*c.c150 + 1*c.c240 + 1*c.c330 + 1*c.c420 + 1*c.c510 + 1*c.c600⟩
theorem trans10_eval (c : Sextic) (a b z : Int) :
    eval (trans10 c) a b z = eval c (a) (2*b+a) (2*z) := by
  simp only [eval, trans10]
  grind

def trans12 (c : Sextic) : Sextic :=
  ⟨1*c.c006 + 1*c.c015 + 1*c.c024 + 1*c.c033 + 1*c.c042 + 1*c.c051 + 1*c.c060,
   2*c.c015 + 4*c.c024 + 6*c.c033 + 8*c.c042 + 10*c.c051 + 12*c.c060,
   4*c.c024 + 12*c.c033 + 24*c.c042 + 40*c.c051 + 60*c.c060,
   8*c.c033 + 32*c.c042 + 80*c.c051 + 160*c.c060,
   16*c.c042 + 80*c.c051 + 240*c.c060,
   32*c.c051 + 192*c.c060,
   64*c.c060,
   2*c.c105 + 2*c.c114 + 2*c.c123 + 2*c.c132 + 2*c.c141 + 2*c.c150,
   4*c.c114 + 8*c.c123 + 12*c.c132 + 16*c.c141 + 20*c.c150,
   8*c.c123 + 24*c.c132 + 48*c.c141 + 80*c.c150,
   16*c.c132 + 64*c.c141 + 160*c.c150,
   32*c.c141 + 160*c.c150,
   64*c.c150,
   4*c.c204 + 4*c.c213 + 4*c.c222 + 4*c.c231 + 4*c.c240,
   8*c.c213 + 16*c.c222 + 24*c.c231 + 32*c.c240,
   16*c.c222 + 48*c.c231 + 96*c.c240,
   32*c.c231 + 128*c.c240,
   64*c.c240,
   8*c.c303 + 8*c.c312 + 8*c.c321 + 8*c.c330,
   16*c.c312 + 32*c.c321 + 48*c.c330,
   32*c.c321 + 96*c.c330,
   64*c.c330,
   16*c.c402 + 16*c.c411 + 16*c.c420,
   32*c.c411 + 64*c.c420,
   64*c.c420,
   32*c.c501 + 32*c.c510,
   64*c.c510,
   64*c.c600⟩
theorem trans12_eval (c : Sextic) (a b z : Int) :
    eval (trans12 c) a b z = eval c (2*a) (2*b+z) (z) := by
  simp only [eval, trans12]
  grind

def trans20 (c : Sextic) : Sextic :=
  ⟨64*c.c006,
   64*c.c015,
   64*c.c024,
   64*c.c033,
   64*c.c042,
   64*c.c051,
   64*c.c060,
   192*c.c006 + 32*c.c105,
   160*c.c015 + 32*c.c114,
   128*c.c024 + 32*c.c123,
   96*c.c033 + 32*c.c132,
   64*c.c042 + 32*c.c141,
   32*c.c051 + 32*c.c150,
   240*c.c006 + 80*c.c105 + 16*c.c204,
   160*c.c015 + 64*c.c114 + 16*c.c213,
   96*c.c024 + 48*c.c123 + 16*c.c222,
   48*c.c033 + 32*c.c132 + 16*c.c231,
   16*c.c042 + 16*c.c141 + 16*c.c240,
   160*c.c006 + 80*c.c105 + 32*c.c204 + 8*c.c303,
   80*c.c015 + 48*c.c114 + 24*c.c213 + 8*c.c312,
   32*c.c024 + 24*c.c123 + 16*c.c222 + 8*c.c321,
   8*c.c033 + 8*c.c132 + 8*c.c231 + 8*c.c330,
   60*c.c006 + 40*c.c105 + 24*c.c204 + 12*c.c303 + 4*c.c402,
   20*c.c015 + 16*c.c114 + 12*c.c213 + 8*c.c312 + 4*c.c411,
   4*c.c024 + 4*c.c123 + 4*c.c222 + 4*c.c321 + 4*c.c420,
   12*c.c006 + 10*c.c105 + 8*c.c204 + 6*c.c303 + 4*c.c402 + 2*c.c501,
   2*c.c015 + 2*c.c114 + 2*c.c213 + 2*c.c312 + 2*c.c411 + 2*c.c510,
   1*c.c006 + 1*c.c105 + 1*c.c204 + 1*c.c303 + 1*c.c402 + 1*c.c501 + 1*c.c600⟩
theorem trans20_eval (c : Sextic) (a b z : Int) :
    eval (trans20 c) a b z = eval c (a) (2*b) (2*z+a) := by
  simp only [eval, trans20]
  grind

def trans21 (c : Sextic) : Sextic :=
  ⟨64*c.c006,
   192*c.c006 + 32*c.c015,
   240*c.c006 + 80*c.c015 + 16*c.c024,
   160*c.c006 + 80*c.c015 + 32*c.c024 + 8*c.c033,
   60*c.c006 + 40*c.c015 + 24*c.c024 + 12*c.c033 + 4*c.c042,
   12*c.c006 + 10*c.c015 + 8*c.c024 + 6*c.c033 + 4*c.c042 + 2*c.c051,
   1*c.c006 + 1*c.c015 + 1*c.c024 + 1*c.c033 + 1*c.c042 + 1*c.c051 + 1*c.c060,
   64*c.c105,
   160*c.c105 + 32*c.c114,
   160*c.c105 + 64*c.c114 + 16*c.c123,
   80*c.c105 + 48*c.c114 + 24*c.c123 + 8*c.c132,
   20*c.c105 + 16*c.c114 + 12*c.c123 + 8*c.c132 + 4*c.c141,
   2*c.c105 + 2*c.c114 + 2*c.c123 + 2*c.c132 + 2*c.c141 + 2*c.c150,
   64*c.c204,
   128*c.c204 + 32*c.c213,
   96*c.c204 + 48*c.c213 + 16*c.c222,
   32*c.c204 + 24*c.c213 + 16*c.c222 + 8*c.c231,
   4*c.c204 + 4*c.c213 + 4*c.c222 + 4*c.c231 + 4*c.c240,
   64*c.c303,
   96*c.c303 + 32*c.c312,
   48*c.c303 + 32*c.c312 + 16*c.c321,
   8*c.c303 + 8*c.c312 + 8*c.c321 + 8*c.c330,
   64*c.c402,
   64*c.c402 + 32*c.c411,
   16*c.c402 + 16*c.c411 + 16*c.c420,
   64*c.c501,
   32*c.c501 + 32*c.c510,
   64*c.c600⟩
theorem trans21_eval (c : Sextic) (a b z : Int) :
    eval (trans21 c) a b z = eval c (2*a) (b) (2*z+b) := by
  simp only [eval, trans21]
  grind

theorem scale_eval (c : Sextic) (a b z : Int) : eval c (2*a) (2*b) (2*z) = 64*eval c a b z := by
  unfold eval
  grind

inductive Tree where
  | leaf
  | ab : Tree → Tree → Tree
  | ac : Tree → Tree → Tree
  | bc : Tree → Tree → Tree

def check (c : Sextic) : Tree → Bool
  | .leaf => positive c
  | .ab l r => check (trans01 c) l && check (trans10 c) r
  | .ac l r => check (trans02 c) l && check (trans20 c) r
  | .bc l r => check (trans12 c) l && check (trans21 c) r

theorem check_sound (t : Tree) (c : Sextic) (hc : check c t = true) (a b z : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hz : 0 ≤ z) (hn : 0 < a ∨ 0 < b ∨ 0 < z) : 0 < eval c a b z := by
  induction t generalizing c a b z with
  | leaf => exact allPos c hc a b z ha hb hz hn
  | ab l r ihl ihr =>
    have hh := Bool.and_eq_true_iff.mp hc
    by_cases h : b ≤ a
    · have hp := ihl (trans01 c) hh.1 (a-b) (2*b) z (by omega) (by omega) (by omega) (by omega)
      rw [trans01_eval] at hp
      have he : 2*(a-b)+2*b = 2*a := by omega
      rw [he, scale_eval] at hp
      omega
    · have hp := ihr (trans10 c) hh.2 (2*a) (b-a) z (by omega) (by omega) (by omega) (by omega)
      rw [trans10_eval] at hp
      have he : 2*(b-a)+2*a = 2*b := by omega
      rw [he, scale_eval] at hp
      omega
  | ac l r ihl ihr =>
    have hh := Bool.and_eq_true_iff.mp hc
    by_cases h : z ≤ a
    · have hp := ihl (trans02 c) hh.1 (a-z) b (2*z) (by omega) (by omega) (by omega) (by omega)
      rw [trans02_eval] at hp
      have he : 2*(a-z)+2*z = 2*a := by omega
      rw [he, scale_eval] at hp
      omega
    · have hp := ihr (trans20 c) hh.2 (2*a) b (z-a) (by omega) (by omega) (by omega) (by omega)
      rw [trans20_eval] at hp
      have he : 2*(z-a)+2*a = 2*z := by omega
      rw [he, scale_eval] at hp
      omega
  | bc l r ihl ihr =>
    have hh := Bool.and_eq_true_iff.mp hc
    by_cases h : z ≤ b
    · have hp := ihl (trans12 c) hh.1 a (b-z) (2*z) (by omega) (by omega) (by omega) (by omega)
      rw [trans12_eval] at hp
      have he : 2*(b-z)+2*z = 2*b := by omega
      rw [he, scale_eval] at hp
      omega
    · have hp := ihr (trans21 c) hh.2 a (2*b) (z-b) (by omega) (by omega) (by omega) (by omega)
      rw [trans21_eval] at hp
      have he : 2*(z-b)+2*b = 2*z := by omega
      rw [he, scale_eval] at hp
      omega

def negA (c : Sextic) : Sextic :=
  ⟨c.c006, c.c015, c.c024, c.c033, c.c042, c.c051, c.c060, -c.c105, -c.c114, -c.c123, -c.c132, -c.c141, -c.c150, c.c204, c.c213, c.c222, c.c231, c.c240, -c.c303, -c.c312, -c.c321, -c.c330, c.c402, c.c411, c.c420, -c.c501, -c.c510, c.c600⟩
theorem negA_eval (c : Sextic) (a b z : Int) : eval (negA c) a b z = eval c (-a) (b) z := by
  simp only [eval, negA]
  grind

def negB (c : Sextic) : Sextic :=
  ⟨c.c006, -c.c015, c.c024, -c.c033, c.c042, -c.c051, c.c060, c.c105, -c.c114, c.c123, -c.c132, c.c141, -c.c150, c.c204, -c.c213, c.c222, -c.c231, c.c240, c.c303, -c.c312, c.c321, -c.c330, c.c402, -c.c411, c.c420, c.c501, -c.c510, c.c600⟩
theorem negB_eval (c : Sextic) (a b z : Int) : eval (negB c) a b z = eval c (a) (-b) z := by
  simp only [eval, negB]
  grind

def negAB (c : Sextic) : Sextic :=
  ⟨c.c006, -c.c015, c.c024, -c.c033, c.c042, -c.c051, c.c060, -c.c105, c.c114, -c.c123, c.c132, -c.c141, c.c150, c.c204, -c.c213, c.c222, -c.c231, c.c240, -c.c303, c.c312, -c.c321, c.c330, c.c402, -c.c411, c.c420, -c.c501, c.c510, c.c600⟩
theorem negAB_eval (c : Sextic) (a b z : Int) : eval (negAB c) a b z = eval c (-a) (-b) z := by
  simp only [eval, negAB]
  grind

theorem even_eval (c : Sextic) (a b z : Int) : eval c (-a) (-b) (-z) = eval c a b z := by
  unfold eval
  grind

theorem upperHalf (c : Sextic) (t0 t1 t2 t3 : Tree)
    (h0 : check c t0 = true) (h1 : check (negB c) t1 = true)
    (h2 : check (negA c) t2 = true) (h3 : check (negAB c) t3 = true)
    (a b z : Int) (hz : 0 ≤ z) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < eval c a b z := by
  by_cases ha : 0 ≤ a <;> by_cases hb : 0 ≤ b
  · have hp := check_sound t0 (c) h0 (a) (b) z (by omega) (by omega) hz (by omega)
    exact hp
  · have hp := check_sound t1 (negB c) h1 (a) (-b) z (by omega) (by omega) hz (by omega)
    rw [negB_eval] at hp
    simpa using hp
  · have hp := check_sound t2 (negA c) h2 (-a) (b) z (by omega) (by omega) hz (by omega)
    rw [negA_eval] at hp
    simpa using hp
  · have hp := check_sound t3 (negAB c) h3 (-a) (-b) z (by omega) (by omega) hz (by omega)
    rw [negAB_eval] at hp
    simpa using hp

theorem allDirections (c : Sextic) (t0 t1 t2 t3 : Tree)
    (h0 : check c t0 = true) (h1 : check (negB c) t1 = true)
    (h2 : check (negA c) t2 = true) (h3 : check (negAB c) t3 = true)
    (a b z : Int) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < eval c a b z := by
  by_cases hz : 0 ≤ z
  · exact upperHalf c t0 t1 t2 t3 h0 h1 h2 h3 a b z hz hn
  · have hp := upperHalf c t0 t1 t2 t3 h0 h1 h2 h3 (-a) (-b) (-z) (by omega) (by omega)
    rwa [even_eval] at hp

def profile (k l h a b : Int) (j : Nat) : Int := k*(h*a)^j + l*(h*b)^j + h*(-k*a-l*b)^j

def P (z t p3 p4 p5 p6 : Int) : Int :=
  196192*z^6 - 1350458*z^4*t + 1751613*z^3*p3 + 2072032*z^2*t^2 + 2696453*z^2*p4
  - 6515526*z*t*p3 - 5573536*z*p5 + 91315*t^3 - 857125*t*p4 + 8241432*p3^2 + 1970274*p6

def F (k l h a b z : Int) : Int :=
  P z (profile k l h a b 2) (profile k l h a b 3) (profile k l h a b 4) (profile k l h a b 5) (profile k l h a b 6) - 100*(z^2 + profile k l h a b 2)^3

def p117 : Sextic := ⟨196092, 0, (-75642448), 588541968, 12990010376, (-216231542016), 1062676486256, 0, (-18910612), (-36783873), 3323976460, (-22791701968), (-134445596796), (-75642448), (-36783873), 13513213602, (-112628166476), (-179335313262), 588541968, 3323976460, (-112628166476), 1889480776148, 12990010376, (-22791701968), (-179335313262), (-216231542016), (-134445596796), 1062676486256⟩
theorem p117_literal (a b z : Int) : eval p117 a b z = F 1 1 7 a b z := by
  simp only [eval, p117, F, P, profile]
  grind
def p117t0 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))))))
theorem p117c0 : check (p117) p117t0 = true := by decide +kernel
def p117t1 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf Tree.leaf)) (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))))))))
theorem p117c1 : check (negB p117) p117t1 = true := by decide +kernel
def p117t2 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))))))
theorem p117c2 : check (negA p117) p117t2 = true := by decide +kernel
def p117t3 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))))))))
theorem p117c3 : check (negAB p117) p117t3 = true := by decide +kernel
theorem p117_positive (a b z : Int) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < F 1 1 7 a b z := by
  rw [← p117_literal]
  exact allDirections p117 p117t0 p117t1 p117t2 p117t3 p117c0 p117c1 p117c2 p117c3 a b z hn
#print axioms p117_positive

def p126 : Sextic := ⟨196092, 0, (-129672768), 672619392, 26341147776, (-325797863424), 1259377191936, 0, (-32418192), (-126116136), 10064260032, (-12336474624), (-464015948544), (-56731836), (-63058068), 18288053712, (-68630619264), (-173811054528), 367838730, 4306041456, (-104682990432), 1414190602368, 7165317054, (-22652363568), (-298175618448), (-100773314040), (-141394963392), 415270990008⟩
theorem p126_literal (a b z : Int) : eval p126 a b z = F 1 2 6 a b z := by
  simp only [eval, p126, F, P, profile]
  grind
def p126t0 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) Tree.leaf)) Tree.leaf)))) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf))) (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)))))))))
theorem p126c0 : check (p126) p126t0 = true := by decide +kernel
def p126t1 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))))))))
theorem p126c1 : check (negB p126) p126t1 = true := by decide +kernel
def p126t2 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))))))
theorem p126c2 : check (negA p126) p126t2 = true := by decide +kernel
def p126t3 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))))))))
theorem p126c3 : check (negAB p126) p126t3 = true := by decide +kernel
theorem p126_positive (a b z : Int) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < F 1 2 6 a b z := by
  rw [← p126_literal]
  exact allDirections p126 p126t0 p126t1 p126t2 p126t3 p126c0 p126c1 p126c2 p126c3 a b z hn
#print axioms p126_positive

def p135 : Sextic := ⟨196092, 0, (-162090960), 420387120, 35980853640, (-233127202560), 497354845680, 0, (-40522740), (-236467755), 16372555020, 69926144400, (-515635906140), (-40522740), (-78822585), 17509071510, 22184207100, 31639256550, 210193560, 3890904780, (-56131642800), 614730309300, 3563324190, (-14241918300), (-285345674550), (-40845325920), (-99184213440), 135735145920⟩
theorem p135_literal (a b z : Int) : eval p135 a b z = F 1 3 5 a b z := by
  simp only [eval, p135, F, P, profile]
  grind
def p135t0 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf)) (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)))))) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf)))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf))))))))))
theorem p135c0 : check (p135) p135t0 = true := by decide +kernel
def p135t1 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))))))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf) Tree.leaf))) Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) Tree.leaf))))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf Tree.leaf)))) Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf Tree.leaf)) Tree.leaf))))) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))))) (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf Tree.leaf)) Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))) Tree.leaf)) Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))))))))
theorem p135c1 : check (negB p135) p135t1 = true := by decide +kernel
def p135t2 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) Tree.leaf)) (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) Tree.leaf)) Tree.leaf))))))))))
theorem p135c2 : check (negA p135) p135t2 = true := by decide +kernel
def p135t3 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc Tree.leaf Tree.leaf))))))))))
theorem p135c3 : check (negAB p135) p135t3 = true := by decide +kernel
theorem p135_positive (a b z : Int) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < F 1 3 5 a b z := by
  rw [← p135_literal]
  exact allDirections p135 p135t0 p135t1 p135t2 p135t3 p135c0 p135c1 p135c2 p135c3 a b z hn
#print axioms p135_positive

def p144 : Sextic := ⟨196092, 0, (-172897024), 0, 39465592832, 0, 31163482112, 0, (-43224256), (-336309696), 19732796416, 188662071296, 23372611584, (-27015160), (-84077424), 13764159360, 94331035648, 354287228928, 105096780, 2824389952, (-11444708864), 174708967424, 1529770580, (-5809022080), (-186251229312), (-13503637920), (-52007246016), 34019948600⟩
theorem p144_literal (a b z : Int) : eval p144 a b z = F 1 4 4 a b z := by
  simp only [eval, p144, F, P, profile]
  grind
def p144t0 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab Tree.leaf Tree.leaf) (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf))))))))))
theorem p144c0 : check (p144) p144t0 = true := by decide +kernel
def p144t1 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) Tree.leaf)) (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab Tree.leaf Tree.leaf) (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf))))))))))
theorem p144c1 : check (negB p144) p144t1 = true := by decide +kernel
def p144t2 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf))))))))))
theorem p144c2 : check (negA p144) p144t2 = true := by decide +kernel
def p144t3 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)))))) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf))))))))))
theorem p144c3 : check (negAB p144) p144t3 = true := by decide +kernel
theorem p144_positive (a b z : Int) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < F 1 4 4 a b z := by
  rw [← p144_literal]
  exact allDirections p144 p144t0 p144t1 p144t2 p144t3 p144c0 p144c1 p144c2 p144c3 a b z hn
#print axioms p144_positive

def p225 : Sextic := ⟨196092, 0, (-94553060), 367838730, 13737769290, (-129721066440), 377137108880, 0, (-54030320), (-210193560), 12464564160, 4458828800, (-422749476720), (-94553060), (-210193560), 24912042240, (-855631400), (-282294699300), 367838730, 12464564160, (-855631400), 1035107897600, 13737769290, 4458828800, (-282294699300), (-129721066440), (-422749476720), 377137108880⟩
theorem p225_literal (a b z : Int) : eval p225 a b z = F 2 2 5 a b z := by
  simp only [eval, p225, F, P, profile]
  grind
def p225t0 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))))) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf)) Tree.leaf)))))))))
theorem p225c0 : check (p225) p225t0 = true := by decide +kernel
def p225t1 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))))))))
theorem p225c1 : check (negB p225) p225t1 = true := by decide +kernel
def p225t2 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))))) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))))))
theorem p225c2 : check (negA p225) p225t2 = true := by decide +kernel
def p225t3 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.ac Tree.leaf Tree.leaf))))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.bc Tree.leaf Tree.leaf))))))))))
theorem p225c3 : check (negAB p225) p225t3 = true := by decide +kernel
theorem p225_positive (a b z : Int) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < F 2 2 5 a b z := by
  rw [← p225_literal]
  exact allDirections p225 p225t0 p225t1 p225t2 p225t3 p225c0 p225c1 p225c2 p225c3 a b z hn
#print axioms p225_positive

def p234 : Sextic := ⟨196092, 0, (-113463672), 147135492, 17562667668, (-57677977056), 63548723448, 0, (-64836384), (-378348408), 19036182240, 110005359552, (-290537298720), (-64836384), (-252232272), 23809452768, 144171850752, 226397635488, 168154848, 10581979008, 76098871296, 696914318592, 6326427456, 20362366464, (-163464412032), (-40724732928), (-232552972800), 78987769344⟩
theorem p234_literal (a b z : Int) : eval p234 a b z = F 2 3 4 a b z := by
  simp only [eval, p234, F, P, profile]
  grind
def p234t0 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab Tree.leaf Tree.leaf) (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)))))))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf))))))))))
theorem p234c0 : check (p234) p234t0 = true := by decide +kernel
def p234t1 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))) (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf))) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf Tree.leaf)) Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))) Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))))))))
theorem p234c1 : check (negB p234) p234t1 = true := by decide +kernel
def p234t2 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab Tree.leaf Tree.leaf) (Tree.bc Tree.leaf Tree.leaf)))))))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf) Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf))))))))))
theorem p234c2 : check (negA p234) p234t2 = true := by decide +kernel
def p234t3 : Tree := (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)))))) Tree.leaf)))))))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf))))) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf Tree.leaf))))))))))
theorem p234c3 : check (negAB p234) p234t3 = true := by decide +kernel
theorem p234_positive (a b z : Int) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < F 2 3 4 a b z := by
  rw [← p234_literal]
  exact allDirections p234 p234t0 p234t1 p234t2 p234t3 p234c0 p234c1 p234c2 p234c3 a b z hn
#print axioms p234_positive

def p333 : Sextic := ⟨196092, 0, (-72940932), 0, 7351646670, 0, 486668736, 0, (-72940932), (-425641959), 14703293340, 105812270892, 1460006208, (-72940932), (-425641959), 22054940010, 211624541784, 502495298298, 0, 14703293340, 211624541784, 1002557252916, 7351646670, 105812270892, 502495298298, 0, 1460006208, 486668736⟩
theorem p333_literal (a b z : Int) : eval p333 a b z = F 3 3 3 a b z := by
  simp only [eval, p333, F, P, profile]
  grind
def p333t0 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))))))))
theorem p333c0 : check (p333) p333t0 = true := by decide +kernel
def p333t1 : Tree := (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))) Tree.leaf))))))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf))))))))
theorem p333c1 : check (negB p333) p333t1 = true := by decide +kernel
def p333t2 : Tree := (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))) (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf))))) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)))))) (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf) Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf) Tree.leaf))))))))
theorem p333c2 : check (negA p333) p333t2 = true := by decide +kernel
def p333t3 : Tree := (Tree.ab (Tree.ac (Tree.ab (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc (Tree.ab Tree.leaf Tree.leaf) (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab Tree.leaf (Tree.bc (Tree.ab (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))))) Tree.leaf)) Tree.leaf)))) Tree.leaf)))))))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.ac (Tree.ab Tree.leaf (Tree.ab Tree.leaf (Tree.bc Tree.leaf Tree.leaf))) (Tree.bc (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf) (Tree.ac (Tree.ab Tree.leaf Tree.leaf) (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf Tree.leaf)) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.ac (Tree.ab (Tree.ac (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))))) (Tree.ab (Tree.ac Tree.leaf (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf))) (Tree.bc Tree.leaf (Tree.ac Tree.leaf Tree.leaf)))) Tree.leaf) Tree.leaf) Tree.leaf))) (Tree.ab (Tree.ac Tree.leaf Tree.leaf) Tree.leaf)) Tree.leaf)))))))))
theorem p333c3 : check (negAB p333) p333t3 = true := by decide +kernel
theorem p333_positive (a b z : Int) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < F 3 3 3 a b z := by
  rw [← p333_literal]
  exact allDirections p333 p333t0 p333t1 p333t2 p333t3 p333c0 p333c1 p333c2 p333c3 a b z hn
#print axioms p333_positive

end A1Sextic
