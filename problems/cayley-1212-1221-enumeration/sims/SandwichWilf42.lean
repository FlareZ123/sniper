import Std

namespace SandwichWilf42

set_option maxHeartbeats 1000000

syntax "nonneg" : tactic
macro_rules
  | `(tactic| nonneg) => `(tactic|
    first | assumption | apply Int.add_nonneg <;> nonneg
          | apply Int.mul_nonneg <;> nonneg
          | apply Int.pow_nonneg <;> nonneg | omega)

def aa (u d : Int) := u*(u+d)
def bb (u d : Int) := 2*d^3-4*d^2*u-16*d*u^2-8*u^3
def cc (u d : Int) := 4*u*(d^3+9*d^2*u+12*d*u^2+4*u^3)
def base (u d z : Int) := aa u d*z^2+bb u d*z+cc u d

theorem sq_nonneg (x : Int) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Int.pow_nonneg hx
  · have hh : 0 ≤ -x := by omega
    have hp : 0 ≤ (-x)^2 := Int.pow_nonneg hh
    grind

theorem disc (u d : Int) :
    4*aa u d*cc u d-bb u d^2 =
      4*d^2*(-d^4+4*d^3*u+16*d^2*u^2+16*d*u^3+4*u^4) := by
  unfold aa bb cc
  grind

theorem square_identity (u d z : Int) :
    4*aa u d*base u d z =
      (2*aa u d*z+bb u d)^2+(4*aa u d*cc u d-bb u d^2) := by
  unfold base
  grind

theorem base_nonneg (u d z : Int) (hu : 1 ≤ u) (hd : 0 ≤ d) (hz : 0 ≤ z) :
    0 ≤ base u d z := by
  have hu0 : 0 ≤ u := by omega
  have huw : 0 < u+d := by omega
  have ha : 0 < aa u d := Int.mul_pos (by omega) huw
  have hc : 0 ≤ cc u d := by
    unfold cc
    nonneg
  by_cases hb : 0 ≤ bb u d
  · unfold base
    have hz2 : 0 ≤ z^2 := sq_nonneg z
    have h1 := Int.mul_nonneg (Int.le_of_lt ha) hz2
    have h2 := Int.mul_nonneg hb hz
    omega
  · have hB : d^3 < 2*d^2*u+8*d*u^2+4*u^3 := by
      have he : bb u d = 2*(d^3-(2*d^2*u+8*d*u^2+4*u^3)) := by unfold bb; grind
      omega
    have hM := Int.mul_le_mul_of_nonneg_left (Int.le_of_lt hB) hd
    have hinner : 0 ≤ -d^4+4*d^3*u+16*d^2*u^2+16*d*u^3+4*u^4 := by
      have he : d*(2*d^2*u+8*d*u^2+4*u^3) - d*d^3 = -d^4+2*d^3*u+8*d^2*u^2+4*d*u^3 := by grind
      have hn : 0 ≤ -d^4+2*d^3*u+8*d^2*u^2+4*d*u^3 := by omega
      have hp : 0 ≤ 2*d^3*u+8*d^2*u^2+12*d*u^3+4*u^4 := by nonneg
      have eq : -d^4+4*d^3*u+16*d^2*u^2+16*d*u^3+4*u^4 = (-d^4+2*d^3*u+8*d^2*u^2+4*d*u^3)+(2*d^3*u+8*d^2*u^2+12*d*u^3+4*u^4) := by grind
      rw [eq]
      exact Int.add_nonneg hn hp
    have hdisc : 0 ≤ 4*aa u d*cc u d-bb u d^2 := by
      rw [disc]
      apply Int.mul_nonneg
      · nonneg
      · exact hinner
    have hs := sq_nonneg (2*aa u d*z+bb u d)
    have he := square_identity u d z
    have hm : 4*aa u d*0 ≤ 4*aa u d*base u d z := by omega
    exact Int.le_of_mul_le_mul_left hm (Int.mul_pos (by decide) ha)

def HH (h : Int) := h*(h+1)
def nn (u d h : Int) := (HH h*(u+d)-2*d*(u+h))*(u+d+h)
def dd (u d h : Int) := (u+h)*(HH h*u+2*d*(u+d+h))
def qq (u d h : Int) := 4*(u+d)*(u+d+h)
def zz (h : Int) := h*(h-1)
def remP (u d h : Int) :=
    zz h*(2*d^2*h+4*d^2+2*d*h+14*d*u+2*d+2*h*u+10*u^2+6*u) +
    h*(16*d^2*u+32*d*u^2+24*d*u+16*u^3+24*u^2+8*u) +
    4*d*u*(5*u-1)+16*u^3

theorem barrier_identity (u d h : Int) :
    (qq u d h+HH h)*nn u d h*dd u (d+1) h -
      qq u d h*nn u (d+1) h*dd u d h =
      HH h*(u+h)*(u+d+h)*(base u d (zz h)+remP u d h) := by
  unfold qq nn dd base remP aa bb cc HH zz
  grind

theorem barrier_positive (u d h : Int) (hu : 1 ≤ u) (hd : 0 ≤ d) (hh : 2 ≤ h) :
    qq u d h*nn u (d+1) h*dd u d h <
      (qq u d h+HH h)*nn u d h*dd u (d+1) h := by
  have hu0 : 0 ≤ u := by omega
  have hh0 : 0 ≤ h := by omega
  have hz : 0 ≤ zz h := by unfold zz; exact Int.mul_nonneg hh0 (by omega)
  have hb := base_nonneg u d (zz h) hu hd hz
  have hr : 0 < remP u d h := by
    unfold remP
    have h1 : 0 ≤ zz h*(2*d^2*h+4*d^2+2*d*h+14*d*u+2*d+2*h*u+10*u^2+6*u) := by nonneg
    have h2 : 0 ≤ h*(16*d^2*u+32*d*u^2+24*d*u+16*u^3+24*u^2+8*u) := by nonneg
    have h3 : 0 ≤ 4*d*u*(5*u-1) := by
      have hp : 0 ≤ 5*u-1 := by omega
      nonneg
    have h4 : 0 < 16*u^3 := by
      apply Int.mul_pos (by decide)
      have hp : 0 < u := by omega
      have he : u^3 = u*u*u := by grind
      rw [he]
      exact Int.mul_pos (Int.mul_pos hp hp) hp
    omega
  have hp : 0 < HH h*(u+h)*(u+d+h)*(base u d (zz h)+remP u d h) := by
    have hH : 0 < HH h := by unfold HH; exact Int.mul_pos (by omega) (by omega)
    have hUH : 0 < u+h := by omega
    have hUDH : 0 < u+d+h := by omega
    have hBR : 0 < base u d (zz h)+remP u d h := by omega
    exact Int.mul_pos (Int.mul_pos (Int.mul_pos hH hUH) hUDH) hBR
  have he := barrier_identity u d h
  omega

-- The coefficient of z^(h+1) of the common-upper branch is
-- 4*((a-1)^2+(b-1)^2+(a-1)*(b-1)).
def adj (x y : Int) := 4*(x^2+y^2+x*y)
theorem adj_strict (x y : Int) (hxy : x < y) :
    adj (x+1) y < adj x (y+1) := by
  have he : adj x (y+1)-adj (x+1) y = 4*(y-x) := by unfold adj; grind
  omega

#print axioms base_nonneg
#print axioms barrier_identity
#print axioms barrier_positive
#print axioms adj_strict
end SandwichWilf42
