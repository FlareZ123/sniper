import Std
namespace GroupedThreeFair107

-- The four count masses (denominator cleared) from prescribed first,
-- second and triple-all-positive moments for three exchangeable signs.
def m0 (t u : Rat) := (1+3*t)/4-u
def m1 (s t u : Rat) := 3*u-3*(s+t)/2
def m2 (s t u : Rat) := 3*(1+2*s+t)/4-3*u
def m3 (u : Rat) := u

theorem mass_total (s t u : Rat) :
    m0 t u + m1 s t u + m2 s t u + m3 u = 1 := by
  unfold m0 m1 m2 m3; grind

theorem first_moment (s t u : Rat) :
    -3*m0 t u - m1 s t u + m2 s t u + 3*m3 u = 3*s := by
  unfold m0 m1 m2 m3; grind

theorem pair_moment (s t u : Rat) :
    3*m0 t u - m1 s t u - m2 s t u + 3*m3 u = 3*t := by
  unfold m0 m1 m2 m3; grind

theorem upper_feasible (s t : Rat) (h1 : -1 <= 3*t)
    (h2 : -1 <= 2*s+t) (h3 : 2*s-1 <= t) (h4 : t <= 1) :
    0 <= 1+2*s+t ∧ 0 <= 1+3*t ∧
    2*(s+t) <= 1+2*s+t ∧ 2*(s+t) <= 1+3*t := by grind

theorem pair_bound (a b : Rat) :
    (1-a*b)^2-(1-a*a)*(1-b*b)=(a-b)^2 := by grind

theorem cap_loss_factor (r : Rat) :
    r^3-3*r^2+r+3 = r*(r-2)^2+(r-3/2)^2+3/4 := by grind

theorem cap_loss_pos (r : Rat) (hr : 0 <= r) :
    0 < r^3-3*r^2+r+3 := by
  rw [cap_loss_factor]
  have sq (x : Rat) : 0 <= x^2 := by
    by_cases h : 0 <= x
    · exact Rat.pow_nonneg h
    · have hp : 0 <= -x := by grind
      have hp2 : 0 <= (-x)^2 := Rat.pow_nonneg hp
      have he : (-x)^2 = x^2 := by grind
      rwa [he] at hp2
  have h1 : 0 <= (r-2)^2 := sq _
  have h2 : 0 <= (r-3/2)^2 := sq _
  have h3 : 0 <= r*(r-2)^2 := Rat.mul_nonneg hr h1
  grind

theorem small_x (x : Rat) (hx : 0 <= x) (h : x <= 1/4) :
    3 <= (3+4*x)*(1-x) := by
  have hp : 0 <= x*(1-4*x) := Rat.mul_nonneg hx (by grind)
  grind

theorem large_x (x : Rat) (hx : 1/4 <= x) (h : x <= 1) :
    18 <= (3+4*x)*(5-2*x) := by
  have hp : 0 <= (4*x-1)*(3-2*x) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem saving (delta : Rat) (h1 : 2/3 <= delta) (h2 : delta <= 1) :
    (1+delta)*(1+3*delta) <= 8*delta := by
  have hp : 0 <= (3*delta-1)*(1-delta) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem budgets : 3*(8+4)+8 = 44 ∧ 44 < 3*16 ∧
    3*(6+4)+8 = 38 ∧ 38 < 3*16 ∧ 16*3=44+4 := by decide

#print axioms mass_total
#print axioms first_moment
#print axioms pair_moment
#print axioms upper_feasible
#print axioms pair_bound
#print axioms cap_loss_factor
#print axioms cap_loss_pos
#print axioms small_x
#print axioms large_x
#print axioms saving
#print axioms budgets
end GroupedThreeFair107
