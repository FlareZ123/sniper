import Std.Tactic
namespace ArchdeaconTilt136
theorem score_deletion (m p c sp sc : Int)
    (hp : sp = (m-4)*p) (hc : sc = (m-5)*c) :
    4*sc - (m-5)*sp = (m-5)*(4*c - (m-4)*p) := by
  rw [hp, hc, Int.mul_sub]
  congr 1
  ac_rfl

theorem triple_score (a cf pf c p : Int) :
    a*(cf*c-pf*p) = (a*cf)*c-pf*(a*p) := by
  rw [Int.mul_sub]
  congr 1 <;> ac_rfl

def low (h : Int) (xs : List Int) : Nat :=
  (xs.filter (fun x => x < h)).length

theorem sum_by_low (l h : Int) (xs : List Int)
    (hm : ∀ x ∈ xs, l ≤ x) :
    l * (low h xs : Int) + h * ((xs.length : Int) - (low h xs : Int)) ≤ xs.sum := by
  induction xs with
  | nil => simp [low]
  | cons x xs ih =>
    have hx : l ≤ x := hm x (by simp)
    have htail : ∀ y ∈ xs, l ≤ y := by
      intro y hy
      exact hm y (by simp [hy])
    have hb := ih htail
    by_cases hxh : x < h
    · simp [low, hxh, List.sum_cons, Int.natCast_succ] at hb ⊢
      rw [Int.mul_add]
      have he : (↑xs.length + 1 - (↑(List.filter (fun x => decide (x < h)) xs).length + 1) : Int) =
          ↑xs.length - ↑(List.filter (fun x => decide (x < h)) xs).length := by omega
      rw [he]
      simp only [Int.mul_one]
      omega
    · simp [low, hxh, List.sum_cons, Int.natCast_succ] at hb ⊢
      have he : (↑xs.length + 1 - ↑(List.filter (fun x => decide (x < h)) xs).length : Int) =
          (↑xs.length - ↑(List.filter (fun x => decide (x < h)) xs).length) + 1 := by omega
      rw [he, Int.mul_add, Int.mul_one]
      omega

theorem at_most_one_low (l h : Int) (xs : List Int)
    (hlh : l ≤ h) (hm : ∀ x ∈ xs, l ≤ x) (hk : low h xs ≤ 1) :
    l + h * ((xs.length : Int)-1) ≤ xs.sum := by
  have hb := sum_by_low l h xs hm
  have hcase : low h xs = 0 ∨ low h xs = 1 := by omega
  rcases hcase with h0 | h1
  · rw [h0] at hb
    simp only [Int.natCast_zero, Int.mul_zero, Int.sub_zero, Int.zero_add] at hb
    rw [Int.mul_sub, Int.mul_one]
    omega
  · rw [h1] at hb
    simpa using hb

theorem cuts :
    (1:Int)*(-6) < -4+5*0 ∧
    2*(-31) < -24+6*(-6) ∧
    3*(-96) < -70+7*(-30) ∧
    4*(-286) < -180+8*(-120) ∧
    5*(-614) < -378+9*(-298) ∧
    6*(-1164) < -720+10*(-626) ∧
    7*(-2016) < -1300+11*(-1163) ∧
    8*(-3287) < -2144+12*(-2012) ∧
    9*(-5126) < -3400+13*(-3286) ∧
    10*(-7696) < -5220+14*(-5124) ∧
    11*(-11196) < -7700+15*(-7695) := by decide

theorem floor16 (F : Int) (hdiv : F % 4 = 0) (h : -11196 < F) : -11192 ≤ F := by omega
theorem ratio16 : (49004:Int)*195*4368 = 8*53235*(25*4368-11192) := by decide
theorem improvement : (49004:Int)*1148147 > 1054792*53235 := by decide
end ArchdeaconTilt136
